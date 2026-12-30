# ClassFlow｜課表通

在 Android 手機上查看課表、設定上課提醒，並依學期查詢成績。同步課表並成功查詢一次成績後，即使沒有網路，也能查看上次儲存的資料。

**[下載 Android 正式版](https://github.com/YuNaiAFK/ClassFlow/releases/latest)** · **[下載 Windows x64 單檔版](https://github.com/YuNaiAFK/ClassFlow/releases/tag/windows-v1.1.0)** · [歷次更新](https://github.com/YuNaiAFK/ClassFlow/releases) · [回報問題](https://github.com/YuNaiAFK/ClassFlow/issues)

## 華立教務驗證碼

在 Android 4.2.8 或 Windows 1.1.0 同步課表或查詢成績時，若華立教務要求驗證碼，課表通會開啟內建登入視窗。請使用相同的教務帳號，在校方網頁自行完成驗證與登入，再點選「继续同步」或「继续查询」。取消時會保留本機資料。Windows 需要 Microsoft Edge WebView2 執行階段。

## 韓山師範學院｜智慧韓園

選擇韓山師範學院後，點選「智慧韩园 · 统一身份认证」開啟[校方登入頁面](https://hscas.hstc.edu.cn/cas/login)。可使用微信或智慧韓園 App 掃碼，也能改用帳號或簡訊登入。此入口僅供網頁瀏覽，不會沿用微信小程式的登入狀態，也不會自動同步課表或成績。

## 東北石油大學

Android 在設定中選擇「东北石油大学 · WebVPN」，Windows 則在同步課表或查詢成績時選擇。開啟[校方 WebVPN](https://webvpn.nepu.edu.cn/) 後，請在瀏覽器完成統一身分驗證，再進入教務系統查看。若有掃碼選項，請親自掃碼，勿轉傳登入 QR Code。此入口不會自動同步課表或成績。

## Windows 版

從 1.0.5 起，按兩下單一 EXE 即可啟動，不必另裝 Java。首次執行時，程式會將執行環境解壓縮到 %LOCALAPPDATA%\ClassFlow\runtime-cache。舊版 ZIP 仍須完整解壓縮。到「偏好设置」設定第一週的星期一，再點選課表空白格排課。三校的線上登入與同步仍待實際帳號驗證。電腦與手機各自儲存資料，Windows 1.1.0 可選擇「记住登录」，密碼由 Windows 使用者帳戶加密保護。網頁驗證不會儲存新密碼。

- 首次請先同步整學期。記住登入後，開啟程式或切回視窗時會自動更新所選週次。「全部周次」只更新本週。星期篩選會保留，週末預設先顯示下週。
- 在成績頁雙擊課程查看明細，「导出 CSV」只匯出目前篩選的學期。
- 上課提醒適用於華立及手動排課，可提前 1–120 分鐘。最小化後仍會提醒，關閉視窗即退出。華立校區的降雨提醒預設關閉，資料來自 [Open-Meteo](https://open-meteo.com/)，也可設定個人的和風天氣 API Host 與金鑰。
- 外觀預設跟隨系統。程式只檢查 Windows 正式版，下載並驗證後，請退出舊版再執行新的 EXE。

## 回報問題

在 Android「设置」或 Windows「偏好设置」點選「问题反馈」。請附上學校名稱與課表網站登入前的網址，移除網址參數。GitHub 議題公開可見，請勿提供帳號、密碼或驗證碼，並遮住截圖中的個人資料。

## Android 版

- **適用對象**：華立教務（www.hltz.net）。韓山師範學院與廣州東華職業學院的直接登入功能仍待校內實測。
- **系統需求**：Android 7.0 以上。App 介面以簡體中文為主，以下按鈕名稱沿用畫面上的文字。

## 第一次使用

**韓山師範學院與廣州東華職業學院**：選擇學校後，直接輸入教務帳號與密碼，不必手動匯入。僅支援使用相容登入表單的 HTTPS 教務系統，直接同步暫不支援驗證碼、統一身分驗證或課程提醒。東華請先連上校園網路，使用校方公布的入口 `http://10.10.0.122/jsxsd`；若未跳轉至受信任的 HTTPS 登入頁，App 不會送出密碼。舊版匯入的資料可在登入前離線查看。

> **登入前請注意**：教務帳號與密碼會以未加密的方式儲存在 App 私有空間。請使用個人裝置。關閉自動更新課表不會清除帳密。登入成功後，設定頁只顯示登入狀態。點選「退出登录」並確認後，會清除本機帳密、課表與成績快取，並重新顯示空白登入欄位。

1. **安裝**：在[最新正式版](https://github.com/YuNaiAFK/ClassFlow/releases/latest)頁面下方的 **Assets** 下載副檔名為 <code>.apk</code> 的檔案，開啟後依照 Android 提示安裝。
2. **同步課表**：到「设置」輸入教務帳號與密碼，點選「保存并同步课表」下載整學期課表。
3. **啟用提醒**：如需上課提醒，請允許通知與精確鬧鐘。預設在上課前 20 分鐘提醒，可在設定中調整。
4. **儲存成績供離線查看**：到「成绩」點選「一键查成绩」。這一步需要連網，與課表同步分開進行。

## 查看與更新課表

點選課程可查看教師、教室與節次。點選課表上方的星期按鈕可顯示或隱藏當天的課程，重新開啟 App 後會保留上次的選擇。

| 想做什麼 | 操作方式 |
| --- | --- |
| 更新某一週 | 選擇週次後，點選右上角的更新圖示。若選擇全部週次，則只更新本週。 |
| 重新下載整學期課表 | 到設定頁點選「保存并同步课表」。 |
| 開啟 App 時自動更新課表 | 預設開啟。從背景回到課表時也會更新一次，連線失敗時保留原有課表。 |
| 週末先看下週課表 | 預設開啟。若本學期還有下一週，週六、週日會自動顯示下週課表。可在設定中關閉。 |

**顯示設定**：課表字體預設為 14 sp，可調整至 10–22 sp，列高會隨字體與內容調整。外觀預設跟隨系統，也可指定淺色或深色。Android 12 以上支援系統動態配色。

## 查詢、篩選與匯出成績

預設顯示所有學期。點選「全部学期」改看單一學期後，課程數量、平均績點、總學分與 CSV 匯出範圍都會跟著變更。

- **平均績點**：以學分加權，顯示至小數點後兩位。績點為零的課程仍會納入計算；缺少績點的課程只計入總學分。
- **離線查看**：成績頁會顯示上次成功查詢的時間。離線時仍可篩選、查看統計及匯出 CSV。查詢失敗或未取得有效成績時，會保留上次的資料。
- **切換帳號**：儲存不同的教務帳號後，原帳號的成績快取會清除。回報問題時，請遮住姓名、學號、成績與登入資訊。

## 更新 App

開啟 App 時預設會自動檢查 GitHub，只有發現較新的正式版才會提示。若想自行決定檢查時間，可在設定中關閉「打开应用时自动检查更新」，改用「检查更新」。這個開關不影響課表同步。

點選「立即下载」即可在 App 內下載，也可取消或重試。確認套件名稱、版本與簽章相符後，點選「安装更新」，再由 Android 系統確認安裝。首次使用時，系統可能會要求允許課表通安裝應用程式。

## 開發與建置

兩個平台共用 [shared](shared/) 的教務連線、資料解析與回報範本。請保留此目錄，並從專案根目錄執行下列指令。

- [windows](windows/)：在 Windows x64 安裝 JDK 21 與 PowerShell 7.4 以上，執行 `pwsh -File ./windows/build.ps1`。首次建置會下載 FlatLaf、JNA、JSON-java 和 WebView2 SDK，並共用 Android 的 WeekData 與 WeekTest。使用 Windows 內建的 .NET Framework 編譯單檔啟動程式，產出的單一 EXE 位於 `windows/releases/`。
- [Android](Android/)：以既有 APK 為基礎，使用 Apktool、Smali 與 Java 建置。根目錄的 [build.ps1](build.ps1) 仍可用來建置 Android 版。

<details>
<summary>在 Windows 建置 APK</summary>

1. 安裝 PowerShell 7.4 以上、JDK 21、Android SDK Platform 36 與 Build Tools 36.0.0。
2. 將 JDK 的 <code>bin</code> 目錄加入 <code>PATH</code>，並將 <code>ANDROID_HOME</code> 設為 Android SDK 根目錄。
3. 下載 [Apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3)，將 JAR 檔放在專案的 <code>Android/tools/apktool.jar</code>。
4. 在專案根目錄執行：

~~~powershell
pwsh -File ./Android/build.ps1
~~~

腳本會執行週次合併與成績解析測試，接著建置、簽署並驗證 <code>Android/课表通.apk</code>。首次執行時會在本機建立測試簽章。使用不同簽章的 APK 無法直接覆蓋安裝。

</details>

<details>
<summary>程式碼導覽</summary>

| 模組 | 主要檔案 |
| --- | --- |
| 原有程式與資源 | [apktool/](Android/apktool/) |
| 介面與分頁切換 | [Shell.java](Android/Shell.java)、[Tabs.java](Android/Tabs.java) |
| 課表更新與週次合併 | [WeekRefresh.java](Android/WeekRefresh.java)、[WeekData.java](Android/WeekData.java) |
| 成績解析、篩選與統計 | [ScoreParser.java](shared/ScoreParser.java)、[ScoreFilter.java](Android/ScoreFilter.java)、[ScoreStats.java](shared/ScoreStats.java) |
| 成績快取 | [ScoreSnapshot.java](Android/ScoreSnapshot.java) |
| 版本檢查與下載 | [Releases.java](Android/Releases.java)、[UpdateCheck.java](Android/UpdateCheck.java)、[ApkTransfer.java](Android/ApkTransfer.java) |
| 編譯用型別宣告 | [Api.java](Android/Api.java)，不會封裝進 APK |

</details>
