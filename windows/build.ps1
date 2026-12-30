param([switch]$TestOnly)
$ErrorActionPreference='Stop'
$PSNativeCommandUseErrorActionPreference=$true
Set-Location "$PSScriptRoot/.."
$t="tools/desktop"
New-Item -ItemType Directory -Force $t |Out-Null
if(!(Test-Path "$t/flatlaf.jar")){
    curl.exe -fsSL https://repo.maven.apache.org/maven2/com/formdev/flatlaf/3.6/flatlaf-3.6.jar -o "$t/flatlaf.jar"
}
$b=New-Item -ItemType Directory "$t/build-$(New-Guid)"
New-Item -ItemType Directory "$b/input","$b/classes","$b/test"|Out-Null
$j="jadx/sources/com/hltz/classreminder"
javac --release 21 -encoding UTF-8 -cp "$t/flatlaf.jar" -d "$b/classes" "$j/Course.java" "$j/WeekInfo.java" "$j/ScheduleParser.java" CampusClient.java Feedback.java Score.java ScoreParser.java ScoreStats.java ScoreTerms.java windows/Planner.java windows/DesktopApp.java
Copy-Item apktool/res/mipmap-xxhdpi/ic_launcher.png "$b/classes/icon.png"
$cp="$b/classes;$t/flatlaf.jar;$b/test"
javac -encoding UTF-8 -cp $cp -d "$b/test" windows/DesktopTest.java SchoolTest.java
java -ea -cp $cp com.hltz.classreminder.SchoolTest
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
jpackage --icon "$b/icon.ico" --type app-image --dest "$b/out" --name 课表通 --app-version 1.0.1 --input "$b/input" --main-jar ClassFlow.jar --main-class com.hltz.classreminder.DesktopApp --add-modules java.desktop,java.logging,jdk.crypto.ec,jdk.charsets --java-options "-Dfile.encoding=UTF-8"
$dest="$b/out/课表通"
Copy-Item windows/使用说明.txt $dest
[IO.Compression.ZipFile]::CreateFromDirectory($dest,"$b/ClassFlow-Windows-x64.zip",[IO.Compression.CompressionLevel]::Optimal,$true)
Write-Host "$dest"
