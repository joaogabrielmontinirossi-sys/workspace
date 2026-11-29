// Pepsi Doidão Workspace para Windows: abre o Workspace numa janela de aplicativo (Edge ou Chrome), sem barra de endereço.
// Diferente dos outros apps, o Workspace não é servido daqui: ele precisa do endereço do site
// (joaogabrielmontinirossi-sys.github.io), porque os apps abertos nas abas e a conexão Google
// só se entendem quando estão todos no mesmo endereço. Depois da primeira abertura, o site funciona sem internet.
using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Windows.Forms;
using Microsoft.Win32;

[assembly: AssemblyTitle("Pepsi Doidão Workspace")]
[assembly: AssemblyProduct("Pepsi Doidão Workspace")]
[assembly: AssemblyVersion("1.0.0.0")]

static class Program
{
    const string Url = "https://joaogabrielmontinirossi-sys.github.io/workspace/";

    static string DataDir { get { return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Pepsi Doidao Workspace"); } }

    [STAThread]
    static int Main(string[] args)
    {
        // Workspace.exe #kanban abre direto num app (mesmo formato do endereço do site)
        string url = Url + (args.Length > 0 && args[0].StartsWith("#") ? args[0] : "");
        string browser = FindBrowser();
        if (browser == null)
        {
            try { Process.Start(url); }
            catch { MessageBox.Show("Não achei o Edge nem o Chrome. Abra no navegador:\n" + Url, "Pepsi Doidão Workspace"); return 1; }
            return 0;
        }
        string profile = Path.Combine(DataDir, "profile");
        Directory.CreateDirectory(profile);
        ProcessStartInfo psi = new ProcessStartInfo(browser,
            "--app=" + url + " --user-data-dir=\"" + profile + "\" --no-first-run --no-default-browser-check --disable-background-mode --window-size=1360,900");
        psi.UseShellExecute = false;
        Process.Start(psi);
        return 0;
    }

    static string FindBrowser()
    {
        foreach (string exe in new string[] { "msedge.exe", "chrome.exe" })
        {
            foreach (RegistryKey root in new RegistryKey[] { Registry.LocalMachine, Registry.CurrentUser })
            {
                try
                {
                    using (RegistryKey k = root.OpenSubKey(@"SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\" + exe))
                    {
                        string p = k == null ? null : k.GetValue(null) as string;
                        if (p != null && File.Exists(p)) return p;
                    }
                }
                catch { }
            }
        }
        string pf86 = Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86);
        string pf = Environment.GetEnvironmentVariable("ProgramW6432") ?? pf86;
        foreach (string p in new string[] {
            Path.Combine(pf86, @"Microsoft\Edge\Application\msedge.exe"), Path.Combine(pf, @"Microsoft\Edge\Application\msedge.exe"),
            Path.Combine(pf, @"Google\Chrome\Application\chrome.exe"), Path.Combine(pf86, @"Google\Chrome\Application\chrome.exe") })
        {
            if (File.Exists(p)) return p;
        }
        return null;
    }
}
