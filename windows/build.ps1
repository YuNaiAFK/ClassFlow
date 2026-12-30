param([switch]$TestOnly)
$ErrorActionPreference='Stop'
$PSNativeCommandUseErrorActionPreference=$true
Push-Location $PSScriptRoot
try {
$t="tools"
New-Item -ItemType Directory -Force $t |Out-Null
if(!(Test-Path "$t/flatlaf.jar")){
    curl.exe -fsSL https://repo.maven.apache.org/maven2/com/formdev/flatlaf/3.6/flatlaf-3.6.jar -o "$t/flatlaf.jar"
}
$b=New-Item -ItemType Directory "$t/build-$(New-Guid)"
New-Item -ItemType Directory "$b/input","$b/classes","$b/test"|Out-Null
$j="../shared"
javac --release 21 -encoding UTF-8 -cp "$t/flatlaf.jar" -d "$b/classes" "$j/Course.java" "$j/WeekInfo.java" "$j/ScheduleParser.java" "$j/CampusClient.java" "$j/Feedback.java" "$j/Score.java" "$j/ScoreParser.java" "$j/ScoreStats.java" "$j/ScoreTerms.java" Planner.java DesktopApp.java
Copy-Item icon.png "$b/classes/icon.png"
$cp="$b/classes;$t/flatlaf.jar;$b/test"
javac -encoding UTF-8 -cp $cp -d "$b/test" DesktopTest.java HualiTest.java "$j/SchoolTest.java" "$j/FeedbackTest.java" "$j/ScoreTest.java"
java -ea -cp $cp com.hltz.classreminder.ScoreTest
java -ea -cp $cp com.hltz.classreminder.FeedbackTest
java -ea -cp $cp com.hltz.classreminder.SchoolTest
java -ea -cp $cp com.hltz.classreminder.HualiTest
java -ea -cp $cp com.hltz.classreminder.DesktopTest "$b/test"
Write-Host "$b/test"
if($TestOnly){return}
Copy-Item "$t/flatlaf.jar" "$b/input"
jar --create --file "$b/input/ClassFlow.jar" --main-class com.hltz.classreminder.DesktopApp -C "$b/classes" .
$png=[IO.File]::ReadAllBytes("$b/classes/icon.png")
$ico=[IO.BinaryWriter]::new([IO.File]::Create("$b/icon.ico"))
try{
    $ico.Write([byte[]](0,0,1,0,1,0,$png[19],$png[23],0,0,1,0,32,0))
    $ico.Write([int]$png.Length)
    $ico.Write([int]22)
    $ico.Write($png)
}finally{$ico.Dispose()}
$version='1.0.5'
jpackage --icon "$b/icon.ico" --type app-image --dest "$b/out" --name 课表通 --app-version $version --input "$b/input" --main-jar ClassFlow.jar --main-class com.hltz.classreminder.DesktopApp --add-modules java.desktop,java.logging,jdk.crypto.ec,jdk.charsets --java-options "-Dfile.encoding=UTF-8"
$dest="$b/out/课表通"
Copy-Item 使用说明.txt $dest
[IO.Compression.ZipFile]::CreateFromDirectory($dest,"$b/ClassFlow.zip",[IO.Compression.CompressionLevel]::Optimal,$false)
$csc="$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
$work=$b.FullName
"[assembly: System.Reflection.AssemblyVersion(""$version.0"")]" | Set-Content "$work\Version.cs" -Encoding UTF8
& $csc /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/out:$work\课表通.exe" "/win32icon:$work\icon.ico" "/resource:$work\ClassFlow.zip,ClassFlow.zip" /reference:System.IO.Compression.dll /reference:System.IO.Compression.FileSystem.dll /reference:System.Windows.Forms.dll Launcher.cs "$work\Version.cs"
$release="$PSScriptRoot\releases\v$version"
if((Test-Path -LiteralPath $release) -and (Get-ChildItem -LiteralPath $release -Force)){$release+="-$(Get-Date -Format yyyyMMdd-HHmmss)"}
New-Item -Type Directory -Path $release -Force|Out-Null
Copy-Item -LiteralPath "$work\课表通.exe" -Destination $release
Write-Host "$release\课表通.exe"
} finally { Pop-Location }
