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
$libs=@("$t/flatlaf.jar")
foreach($lib in 'org/jsoup/jsoup/1.18.3/jsoup-1.18.3','net/java/dev/jna/jna/5.16.0/jna-5.16.0','net/java/dev/jna/jna-platform/5.16.0/jna-platform-5.16.0','org/json/json/20250517/json-20250517'){
    $jar="$t/$(Split-Path $lib -Leaf).jar"
    if(!(Test-Path $jar)){
        curl.exe -fsSL "https://repo.maven.apache.org/maven2/$lib.jar" -o "$jar.tmp"
        Move-Item "$jar.tmp" $jar
    }
    $libs+=$jar
}
$paths=$libs -join ';'
$b=New-Item -ItemType Directory "$t/build-$(New-Guid)"
New-Item -ItemType Directory "$b/input","$b/classes","$b/test"|Out-Null
$j="../shared"
javac --release 21 -encoding UTF-8 -cp $paths -d "$b/classes" "$j/Course.java" "$j/WeekInfo.java" "$j/ClassRules.java" "$j/ScheduleParser.java" "$j/CampusClient.java" "$j/Feedback.java" "$j/Score.java" "$j/ScoreParser.java" "$j/ScoreStats.java" "$j/ScoreTerms.java" "$j/WebResult.java" ../Android/WeekData.java Services.java Planner.java "$j/WeatherPlace.java" DesktopWeb.java DesktopApp.java
Copy-Item icon.png "$b/classes/icon.png"
$cp="$b/classes;$paths;$b/test"
javac -encoding UTF-8 -cp $cp -d "$b/test" DesktopTest.java HualiTest.java ../Android/LocalCipher.java ../Android/WeekTest.java "$j/SchoolTest.java" "$j/FeedbackTest.java" "$j/ScoreTest.java"
java -ea -cp $cp com.hltz.classreminder.WeekTest
java -ea -cp $cp com.hltz.classreminder.ScoreTest
java -ea -cp $cp com.hltz.classreminder.FeedbackTest
java -ea -cp $cp com.hltz.classreminder.SchoolTest
java -ea -cp $cp com.hltz.classreminder.HualiTest
java -ea -cp $cp com.hltz.classreminder.DesktopTest "$b/test"
Write-Host "$b/test"
if($TestOnly){return}
Copy-Item $libs "$b/input"
jar --create --file "$b/input/ClassFlow.jar" --main-class com.hltz.classreminder.DesktopApp -C "$b/classes" .
$png=[IO.File]::ReadAllBytes("$b/classes/icon.png")
$ico=[IO.BinaryWriter]::new([IO.File]::Create("$b/icon.ico"))
try{
    $ico.Write([byte[]](0,0,1,0,1,0,$png[19],$png[23],0,0,1,0,32,0))
    $ico.Write([int]$png.Length)
    $ico.Write([int]22)
    $ico.Write($png)
}finally{$ico.Dispose()}
$version='1.1.14'
jpackage --icon "$b/icon.ico" --type app-image --dest "$b/out" --name 课表通 --app-version $version --input "$b/input" --main-jar ClassFlow.jar --main-class com.hltz.classreminder.DesktopApp --add-modules java.desktop,java.logging,jdk.crypto.ec,jdk.charsets,jdk.unsupported,java.net.http --java-options "-Dfile.encoding=UTF-8"
$dest="$b/out/课表通"
Copy-Item 使用说明.txt $dest
$csc="$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
$work=$b.FullName
$wv="1.0.2903.40"
$pkg="$t/webview2-$wv.zip"
if(!(Test-Path $pkg)){
    curl.exe -fsSL "https://api.nuget.org/v3-flatcontainer/microsoft.web.webview2/$wv/microsoft.web.webview2.$wv.nupkg" -o $pkg
}
$web="$work\out\课表通\web"
New-Item -ItemType Directory $web|Out-Null
[IO.Compression.ZipFile]::ExtractToDirectory((Resolve-Path $pkg).Path,"$work\sdk")
foreach($f in "lib/net462/Microsoft.Web.WebView2.Core.dll","lib/net462/Microsoft.Web.WebView2.WinForms.dll","runtimes/win-x64/native/WebView2Loader.dll","LICENSE.txt","NOTICE.txt"){
    Copy-Item "$work/sdk/$f" $web
}
& $csc /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/out:$web\HualiWeb.exe" "/win32icon:$work\icon.ico" "/resource:..\shared\HualiWeb.js,HualiWeb.js" "/reference:$web\Microsoft.Web.WebView2.Core.dll" "/reference:$web\Microsoft.Web.WebView2.WinForms.dll" /reference:System.Windows.Forms.dll /reference:System.Drawing.dll HualiWeb.cs
[IO.Compression.ZipFile]::CreateFromDirectory($dest,"$b/ClassFlow.zip",[IO.Compression.CompressionLevel]::Optimal,$false)
"[assembly: System.Reflection.AssemblyVersion(""$version.0"")]" | Set-Content "$work\Version.cs" -Encoding UTF8
& $csc /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 "/out:$work\课表通.exe" "/win32icon:$work\icon.ico" "/resource:$work\ClassFlow.zip,ClassFlow.zip" /reference:System.IO.Compression.dll /reference:System.IO.Compression.FileSystem.dll /reference:System.Windows.Forms.dll Launcher.cs "$work\Version.cs"
$release="$PSScriptRoot\releases\v$version"
if((Test-Path -LiteralPath $release) -and (Get-ChildItem -LiteralPath $release -Force)){$release+="-$(Get-Date -Format yyyyMMdd-HHmmss)"}
New-Item -Type Directory -Path $release -Force|Out-Null
Copy-Item -LiteralPath "$work\课表通.exe" -Destination $release
Write-Host "$release\课表通.exe"
} finally { Pop-Location }
