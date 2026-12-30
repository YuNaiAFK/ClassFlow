using System;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Reflection;
using System.Windows.Forms;

[assembly: AssemblyTitle("课表通")]
[assembly: AssemblyProduct("ClassFlow")]
[assembly: AssemblyDescription("课表通 Windows 桌面版")]

internal static class Launcher {
    const string Executable = "课表通.exe";

    // Only publish a complete runtime. Different builds never overwrite one another.
    static string Prepare() {
        Assembly app = Assembly.GetExecutingAssembly();
        string root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                                   "ClassFlow", "runtime-cache");
        string folder = Path.Combine(root, app.ManifestModule.ModuleVersionId.ToString("N"));
        string exe = Path.Combine(folder, Executable);
        if (File.Exists(exe) && File.Exists(Path.Combine(folder, "web", "HualiWeb.exe")) && File.Exists(Path.Combine(folder, "app", "ClassFlow.jar"))
                && File.Exists(Path.Combine(folder, "runtime", "lib", "modules")))
            return exe;
        Directory.CreateDirectory(root);
        string staging = Path.Combine(root, Guid.NewGuid().ToString("N") + ".tmp");
        try {
            using (Stream payload = app.GetManifestResourceStream("ClassFlow.zip"))
            using (ZipArchive zip = new ZipArchive(payload, ZipArchiveMode.Read)) {
                zip.ExtractToDirectory(staging);
            }
            if (!File.Exists(Path.Combine(staging, Executable)))
                throw new InvalidDataException("程序包不完整，请重新下载。");
            if (Directory.Exists(folder))
                Directory.Move(folder, staging + ".old");
            Directory.Move(staging, folder);
            return exe;
        } finally {
            if (Directory.Exists(staging)) Directory.Delete(staging, true);
        }
    }

    [STAThread]
    static void Main() {
        try {
            string exe;
            using (var mutex = new System.Threading.Mutex(false, "Local\\ClassFlowSetup-" + typeof(Launcher).Module.ModuleVersionId)) {
                try { mutex.WaitOne(); } catch (System.Threading.AbandonedMutexException) {}
                try { exe = Prepare(); } finally { mutex.ReleaseMutex(); }
            }
            using (Process child = Process.Start(new ProcessStartInfo(exe) {
                UseShellExecute = false, WorkingDirectory = Path.GetDirectoryName(exe)
            })) {
                if (child.WaitForExit(5000) && child.ExitCode != 0)
                    throw new InvalidOperationException("运行环境启动失败，请重新下载完整版 EXE。");
            }
        } catch (Exception e) {
            MessageBox.Show("课表通启动失败：" + e.Message, "课表通", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
