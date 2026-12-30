$ErrorActionPreference='Stop'
$PSNativeCommandUseErrorActionPreference=$true
Push-Location $PSScriptRoot
try {
$sdk=Resolve-Path $env:ANDROID_HOME
$b="$sdk/build-tools/36.0.0"
$lib="$sdk/platforms/android-36/android.jar"
$t=Join-Path $env:TEMP ("ClassFlow-"+[guid]::NewGuid())
New-Item -Type Directory -Force "$t/classes","$t/dex"|Out-Null
$j="../shared"
$html="tools/jsoup-1.18.3.jar"
if(!(Test-Path $html)){
    curl.exe -fsSL https://repo.maven.apache.org/maven2/org/jsoup/jsoup/1.18.3/jsoup-1.18.3.jar -o "$t/jsoup.jar"
    Copy-Item "$t/jsoup.jar" $html
}
javac --release 8 -Xlint:-options -encoding UTF-8 -cp $lib -d "$t/api" "$j/Course.java" "$j/WeekInfo.java" "$j/ClassRules.java" "$j/ScheduleParser.java"
New-Item -Type Directory -Force "$t/classes/com/hltz/classreminder"|Out-Null
Move-Item "$t/api/com/hltz/classreminder/ClassRules.class" "$t/classes/com/hltz/classreminder/"
javac --release 8 -Xlint:-options -encoding UTF-8 -cp "$lib;$t/api;$t/classes;$html" -d "$t/classes" Api.java LocalCipher.java PrivateStore.java ClassTimes.java Rain.java "$j/WeatherPlace.java" HualiWeb.java "$j/WebResult.java" "$j/Feedback.java" AccountPanel.java Schools.java "$j/CampusClient.java" SchoolClient.java Shell.java Tabs.java WeekData.java WeekRefresh.java Releases.java UpdateCheck.java ApkTransfer.java DownloadActivity.java UpdateProvider.java "$j/Score.java" "$j/ScoreParser.java" "$j/ScoreTerms.java" ScoreFilter.java "$j/ScoreStats.java" ScoreSnapshot.java
javac --release 8 -Xlint:-options -encoding UTF-8 -cp "$html;$t/api;$t/classes" -d "$t/tests" WeekTest.java "$j/ScoreTest.java" "$j/SchoolTest.java" "$j/FeedbackTest.java"
java -ea -cp "$html;$t/api;$t/classes;$t/tests" com.hltz.classreminder.WeekTest
java -ea -cp "$html;$t/api;$t/classes;$t/tests" com.hltz.classreminder.ScoreTest
java -ea -cp "$html;$t/api;$t/classes;$t/tests" com.hltz.classreminder.SchoolTest
java -ea -cp "$html;$t/api;$t/classes;$t/tests" com.hltz.classreminder.FeedbackTest
foreach($stub in "ScoreActivity","MainActivity","Store","ReminderScheduler","WeatherClient","WeatherScheduler","LoginClient"){
    Move-Item -LiteralPath "$t/classes/com/hltz/classreminder/$stub.class" -Destination "$t/api/com/hltz/classreminder/"
}
jar cf "$t/shell.jar" -C "$t/classes" .
java -cp "$b/lib/d8.jar" com.android.tools.r8.D8 --lib $lib --classpath "$t/api" --min-api 24 --output "$t/dex" "$t/shell.jar" $html
Copy-Item "$t/dex/classes.dex" "$t/classes2.dex" -Force
java -jar "tools/apktool.jar" b -f apktool -o "$t/base.apk"
New-Item -Type Directory "$t/assets"|Out-Null
Copy-Item "$j/HualiWeb.js" "$t/assets/"
jar uf "$t/base.apk" -C $t classes2.dex -C $t assets/HualiWeb.js
& "$b/zipalign.exe" -f -p 4 "$t/base.apk" "$t/align.apk"

$dir="$env:LOCALAPPDATA\KbtDebug"
New-Item -Type Directory -Force $dir|Out-Null
$key="$dir\debug.p12"
if(!(Test-Path $key)){
    $pw=[Convert]::ToBase64String([Security.Cryptography.RandomNumberGenerator]::GetBytes(32))
    ConvertTo-SecureString $pw -AsPlainText -Force | ConvertFrom-SecureString | Set-Content "$dir\debug.dpapi"
    @($pw,$pw,"") | keytool -genkeypair -keystore $key -alias kbt -keyalg RSA -keysize 2048 -validity 9000 -dname "CN=KBT Debug"
}
$secure=Get-Content "$dir\debug.dpapi"|ConvertTo-SecureString
[Net.NetworkCredential]::new('', $secure).Password | java -jar "$b/lib/apksigner.jar" sign --ks $key --ks-pass stdin --out 课表通.apk "$t/align.apk"
java -jar "$b/lib/apksigner.jar" verify --verbose 课表通.apk
& "$b/zipalign.exe" -c 4 课表通.apk
} finally { Pop-Location }
