# ClassFlow｜課表通

在 Android 手機上查看每週課表、設定上課提醒，並查詢成績。此版本對應特定學校的教務系統（www.hltz.net），不支援其他學校的帳號。

**[下載 Android 測試版](https://github.com/YuNaiAFK/ClassFlow/releases/tag/v4.1.5)** · Android 7.0 以上 · 介面以簡體中文為主

## 第一次使用

1. 安裝 APK，開啟「設定」，輸入教務系統帳號與密碼，選擇「保存并同步课表」下載整學期課表。
2. 切換週次，點選課程查看教師、教室與節次。右上角的更新按鈕只會抓取畫面所選的那一週；若選擇全部週次，則更新本週。
3. 如需上課提醒，請允許通知與精確鬧鐘。預設會提前 20 分鐘提醒，也可自行調整。

## 檢查更新

預設會在開啟應用程式時自動檢查更新，只有發現新版才會顯示提示。可在設定頁關閉「打开应用时自动检查更新」。點選「检查更新」，即可查看 GitHub 上的正式版與測試版。若有新版，請先閱讀更新說明，再決定是否下載 APK。下載會直接在應用程式內進行，可取消或重試。確認版本與簽章相符後，點選「安装更新」即可開啟 Android 系統安裝程式。

## 自訂課表

- **自動更新課表**：預設開啟。啟動應用程式或從背景回到課表時更新一次。更新失敗時保留原有課表。
- **字體大小**：可在 10 至 22 sp 之間調整，預設為 14 sp。列高會隨字體與內容調整。
- **外觀**：預設跟隨系統，也可指定淺色或深色。Android 12 以上支援系統動態配色。

## 帳號與隱私

為了自動更新，教務系統帳號與密碼會以未加密的方式儲存在應用程式的私有空間。關閉自動更新不會清除帳密。請勿在共用裝置上登入。回報問題時，請遮住姓名、學號與登入資訊。

## 在 Windows 建置

此專案由既有 APK 修改而來，使用 Apktool、Smali 與 Java 建置，並非 Android Studio 的 Gradle 專案。

1. 安裝 PowerShell 7.4 以上、JDK 21、Android SDK Platform 36 和 Build Tools 36.0.0。將 JDK 的 bin 目錄加入 PATH，並將 ANDROID_HOME 設為 SDK 根目錄。
2. 將 [Apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3) 的 JAR 檔放在 tools/apktool.jar。
3. 在專案根目錄執行：

~~~powershell
pwsh -File ./build.ps1
~~~

腳本會執行週次合併與成績解析測試，產生並驗證「课表通.apk」。首次執行會在本機建立測試簽章。自行建置的 APK 無法直接覆蓋使用不同簽章的版本。

原有程式與資源位於 apktool/。Shell.java 負責介面，WeekRefresh.java 與 WeekData.java 負責更新與合併課表。Api.java 僅提供編譯時所需的型別宣告。
