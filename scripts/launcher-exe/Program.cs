using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;
using System.Windows.Forms;

namespace LarpCityLauncher
{
    internal static class Program
    {
        private const string LauncherFileName = "LarpCity Launcher.ps1";
        private const string UpdateSourceFileName = "update-source.txt";
        private const string LeemeFileName = "LEEME-LAUNCHER.txt";
        private const string ResourcePrefix = "LarpCityLauncher.";

        [STAThread]
        private static int Main(string[] args)
        {
            try
            {
                Application.EnableVisualStyles();
                Application.SetCompatibleTextRenderingDefault(false);
                Run(args);
                return 0;
            }
            catch (Exception ex)
            {
                try
                {
                    MessageBox.Show(
                        "No se pudo abrir el launcher de LarpCity.\n\n" + ex.Message,
                        "LarpCity Launcher",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Error);
                }
                catch { }
                return 1;
            }
        }

        private static void Run(string[] args)
        {
            string exeDir = Path.GetDirectoryName(Path.GetFullPath(Assembly.GetExecutingAssembly().Location));
            string sibling = Path.Combine(exeDir, LauncherFileName);
            string launcherPath;
            string workDir;

            if (File.Exists(sibling))
            {
                // Paquete completo junto al .exe: se usa tal cual y el
                // autoactualizador sigue trabajando en esa misma carpeta.
                launcherPath = sibling;
                workDir = exeDir;
                EnsureFileIfMissing(Path.Combine(exeDir, UpdateSourceFileName), ReadResource("UpdateSource"));
            }
            else
            {
                // Descarga suelta del .exe: se guarda una copia administrada en
                // LocalAppData para que las actualizaciones del launcher persistan.
                string home = ResolveHomeDir();
                string appDir = Path.Combine(home, "app");
                Directory.CreateDirectory(appDir);
                launcherPath = PrepareManagedCopy(home, appDir);
                workDir = appDir;
                PrepareGameRoot(exeDir, appDir);
            }

            StartLauncher(launcherPath, workDir, args);
        }

        private static string ResolveHomeDir()
        {
            string custom = Environment.GetEnvironmentVariable("LARPCITY_LAUNCHER_HOME");
            if (!String.IsNullOrWhiteSpace(custom))
            {
                string trimmed = custom.Trim().Trim('"');
                if (trimmed.Length > 0)
                {
                    return Path.GetFullPath(Environment.ExpandEnvironmentVariables(trimmed));
                }
            }
            return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "LarpCityLauncher");
        }

        private static string PrepareManagedCopy(string home, string appDir)
        {
            byte[] launcherBytes = ReadResource("LauncherPs1");
            byte[] updateSourceBytes = ReadResource("UpdateSource");
            byte[] leemeBytes = ReadResource("Leeme");

            string target = Path.Combine(appDir, LauncherFileName);
            string leemePath = Path.Combine(appDir, LeemeFileName);
            string updateSourcePath = Path.Combine(appDir, UpdateSourceFileName);

            Version embeddedVersion = ParseLauncherVersion(launcherBytes);
            bool exists = File.Exists(target);
            Version installedVersion = null;
            if (exists)
            {
                try { installedVersion = ParseLauncherVersion(File.ReadAllBytes(target)); }
                catch { installedVersion = null; }
            }

            // Nunca se pisa una copia mas nueva descargada por el autoactualizador.
            if (!exists || installedVersion == null || installedVersion < embeddedVersion)
            {
                if (exists)
                {
                    try
                    {
                        string backupDir = Path.Combine(home, "backups", "wrapper-" + DateTime.Now.ToString("yyyyMMdd-HHmmss"));
                        Directory.CreateDirectory(backupDir);
                        File.Copy(target, Path.Combine(backupDir, LauncherFileName), true);
                        if (File.Exists(leemePath)) { File.Copy(leemePath, Path.Combine(backupDir, LeemeFileName), true); }
                    }
                    catch { }
                }
                WriteAtomic(target, launcherBytes);
                WriteAtomic(leemePath, leemeBytes);
                EnsureFileIfMissing(updateSourcePath, updateSourceBytes);
            }
            else
            {
                EnsureFileIfMissing(updateSourcePath, updateSourceBytes);
                EnsureFileIfMissing(leemePath, leemeBytes);
            }

            return target;
        }

        private static void PrepareGameRoot(string exeDir, string appDir)
        {
            try
            {
                if (!HasLarpGame(exeDir)) { return; }

                string marker = Path.Combine(appDir, "game-root.txt");
                string saved = null;
                if (File.Exists(marker))
                {
                    try
                    {
                        string[] lines = File.ReadAllLines(marker);
                        if (lines.Length > 0) { saved = lines[0].Trim().Trim('"'); }
                    }
                    catch { }
                }

                // Si el usuario ya eligio otra instalacion valida, se respeta.
                if (!String.IsNullOrEmpty(saved) && HasLarpGame(saved)) { return; }

                WriteAtomic(marker, new UTF8Encoding(false).GetBytes(exeDir + Environment.NewLine));
            }
            catch
            {
                // El launcher pedira la carpeta si hace falta; no se bloquea el arranque.
            }
        }

        private static bool HasLarpGame(string root)
        {
            if (String.IsNullOrEmpty(root)) { return false; }
            try
            {
                return File.Exists(Path.Combine(root, "Larp", "bin", "launch.ps1"));
            }
            catch { return false; }
        }

        private static Version ParseLauncherVersion(byte[] launcherBytes)
        {
            string text;
            using (MemoryStream stream = new MemoryStream(launcherBytes))
            using (StreamReader reader = new StreamReader(stream, Encoding.UTF8, true))
            {
                text = reader.ReadToEnd();
            }

            Match match = Regex.Match(text, @"\$script:LauncherVersion\s*=\s*'([0-9]+(?:\.[0-9]+)*)'");
            if (!match.Success)
            {
                throw new InvalidOperationException("El launcher no declara su version.");
            }

            Version version = new Version(match.Groups[1].Value);
            return new Version(
                version.Major,
                version.Minor,
                Math.Max(version.Build, 0),
                Math.Max(version.Revision, 0));
        }

        private static byte[] ReadResource(string name)
        {
            using (Stream stream = Assembly.GetExecutingAssembly().GetManifestResourceStream(ResourcePrefix + name))
            {
                if (stream == null)
                {
                    throw new InvalidOperationException("Falta el recurso interno " + name + ".");
                }
                using (MemoryStream memory = new MemoryStream())
                {
                    stream.CopyTo(memory);
                    return memory.ToArray();
                }
            }
        }

        private static void EnsureFileIfMissing(string path, byte[] bytes)
        {
            if (!File.Exists(path)) { WriteAtomic(path, bytes); }
        }

        private static void WriteAtomic(string path, byte[] bytes)
        {
            string tmp = path + ".tmp-" + Guid.NewGuid().ToString("N");
            try
            {
                File.WriteAllBytes(tmp, bytes);
                if (File.Exists(path))
                {
                    try
                    {
                        File.Replace(tmp, path, null);
                    }
                    catch
                    {
                        File.Copy(tmp, path, true);
                        File.Delete(tmp);
                    }
                }
                else
                {
                    File.Move(tmp, path);
                }
            }
            finally
            {
                try { if (File.Exists(tmp)) { File.Delete(tmp); } } catch { }
            }
        }

        private static void StartLauncher(string launcherPath, string workDir, string[] args)
        {
            string windows = Environment.GetFolderPath(Environment.SpecialFolder.Windows);
            string powershell = Path.Combine(windows, @"System32\WindowsPowerShell\v1.0\powershell.exe");
            if (!File.Exists(powershell)) { powershell = "powershell.exe"; }

            StringBuilder arguments = new StringBuilder();
            arguments.Append("-NoProfile -STA -ExecutionPolicy Bypass -File ");
            arguments.Append(QuoteArgument(launcherPath));
            if (args != null)
            {
                foreach (string arg in args)
                {
                    arguments.Append(' ');
                    arguments.Append(QuoteArgument(arg));
                }
            }

            ProcessStartInfo info = new ProcessStartInfo();
            info.FileName = powershell;
            info.Arguments = arguments.ToString();
            info.WorkingDirectory = workDir;
            info.UseShellExecute = false;
            info.CreateNoWindow = true;
            Process.Start(info);
        }

        private static string QuoteArgument(string arg)
        {
            if (arg == null) { arg = String.Empty; }
            if (arg.Length > 0 && arg.IndexOfAny(new char[] { ' ', '\t', '\n', '\v', '"' }) < 0)
            {
                return arg;
            }

            StringBuilder result = new StringBuilder();
            result.Append('"');
            int backslashes = 0;
            foreach (char c in arg)
            {
                if (c == '\\')
                {
                    backslashes++;
                }
                else if (c == '"')
                {
                    result.Append('\\', backslashes * 2 + 1);
                    result.Append('"');
                    backslashes = 0;
                }
                else
                {
                    if (backslashes > 0)
                    {
                        result.Append('\\', backslashes);
                        backslashes = 0;
                    }
                    result.Append(c);
                }
            }
            if (backslashes > 0) { result.Append('\\', backslashes * 2); }
            result.Append('"');
            return result.ToString();
        }
    }
}
