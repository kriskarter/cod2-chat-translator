using System;
using System.Diagnostics;
using System.IO;
using System.Security.Cryptography;
using System.Windows.Forms;

internal static class LegacyZipBridge
{
    [STAThread]
    private static int Main()
    {
        string directory = AppDomain.CurrentDomain.BaseDirectory;
        string package = Path.Combine(directory, "CoD2ChatTranslator_Bridge_Setup.exe");
        string application = Path.Combine(directory, "CoD2ChatTranslatorQt.exe");
        try
        {
            if (File.Exists(package))
            {
                using (FileStream payload = File.Open(package, FileMode.Open, FileAccess.Read, FileShare.Read))
                using (SHA256 sha = SHA256.Create())
                {
                    string digest = BitConverter.ToString(sha.ComputeHash(payload)).Replace("-", "");
                    if (!String.Equals(digest, BridgePayload.Sha256, StringComparison.OrdinalIgnoreCase))
                        throw new InvalidDataException("Invalid installer SHA-256.");

                    string installPath = directory.TrimEnd(Path.DirectorySeparatorChar);
                    if (installPath.Length <= 2)
                        throw new InvalidOperationException("Select an installation folder below the drive root.");
                    string arguments = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /BRIDGE /DIR=\"" + installPath + "\"";
                    using (Process setup = Process.Start(new ProcessStartInfo(package, arguments) {
                        WorkingDirectory = directory, UseShellExecute = false
                    }))
                    {
                        setup.WaitForExit();
                        if (setup.ExitCode != 0)
                            throw new InvalidOperationException("Installer exit code: " + setup.ExitCode);
                    }
                }
                try { File.Delete(package); }
                catch (IOException) { /* Uninstall also removes the upgrade payload. */ }
                catch (UnauthorizedAccessException) { /* Uninstall also removes the upgrade payload. */ }
            }
            Process.Start(new ProcessStartInfo(application) { WorkingDirectory = directory, UseShellExecute = false });
            return 0;
        }
        catch (Exception error)
        {
            MessageBox.Show(
                "Setup could not finish. Reopen CoD2 Chat Translator to retry, or run the official installer in the same folder.\n\n" + error.Message,
                "CoD2 Chat Translator", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }
}
