# ClassFlow｜課表通

在 Android 和 Windows 上同步整學期課表、查詢各學期成績，並設定上課與降雨提醒。**即使斷網，仍可查看上次同步的課表與成績。** 兩者分開儲存，其中一項更新失敗時，會保留該項的舊資料。

| 平台 | 下載正式版 | 安裝與更新 |
| --- | --- | --- |
| Android 7.0 以上 | [v4.2.26 · APK](https://github.com/YuNaiAFK/ClassFlow/releases/download/v4.2.26/ClassFlow-4.2.26.apk) | 開啟 APK，依提示安裝。更新時請直接覆蓋安裝，不要先解除安裝。 |
| Windows x64 | [v1.1.17 · 單檔 EXE](https://github.com/YuNaiAFK/ClassFlow/releases/download/windows-v1.1.17/ClassFlow-Windows-1.1.17-x64.exe) | 關閉舊版後直接執行，不必另裝 Java。內建網頁需使用 Microsoft Edge WebView2 執行階段。 |

[第一次使用](#第一次使用) · [支援學校](#支援學校) · [課表與提醒](#課表與提醒) · [成績與匯出](#成績與匯出) · [常見問題](#常見問題) · [問題回報](#問題回報) · [歷次更新](https://github.com/YuNaiAFK/ClassFlow/releases) · [開發與建置](#開發與建置)

## 介面預覽

<table>
  <tr>
    <th width="24%">Android · 深色模式</th>
    <th width="76%">Windows · 淺色模式</th>
  </tr>
  <tr>
    <td><a href="docs/screenshots/android-demo.png"><img src="docs/screenshots/android-demo.png" width="100%" alt="Android 深色模式模擬畫面，顯示第四週的課程、教室與上課時間"></a></td>
    <td><a href="docs/screenshots/windows.png"><img src="docs/screenshots/windows.png" width="100%" alt="Windows 淺色模式課表，顯示星期篩選與手動新增的課程"></a></td>
  </tr>
</table>

兩個平台皆使用虛構課表。Android 為依照介面配置繪製的模擬畫面，Windows 為程式截圖。點選圖片可放大查看。

## 第一次使用

手機與電腦各自儲存資料，請在每部裝置上分別登入。下方按鈕名稱沿用程式中的簡體中文。

| 步驟 | Android | Windows |
| --- | --- | --- |
| 1. 選擇學校 | 到「设置」點選學校名稱。 | 點選「同步课表」，在「学校」選擇學校。 |
| 2. 登入並同步 | 依畫面提示點選「登录并同步课表和成绩」或「保存并同步课表」。 | 按「确定」，依提示完成校方認證。 |
| 3. 確認結果 | 查看課表的學期與週次，再切換至成績頁。 | 在「我的课表」確認週次，再到「成绩查询」查看各學期成績。 |
| 4. 開啟提醒 | 允許通知與精確鬧鐘，再設定提前時間。 | 到「偏好设置」調整提醒時間。最小化後仍會提醒，關閉視窗即結束程式。 |

**找不到學校？** 選擇「自定义教务网址」，依[自訂網址設定](#自訂網址設定)填入學校公布的入口。

**只想手動排課？** Windows 可在「偏好设置」填入第一週的星期一並儲存，再點選課表空白格新增課程。週次可填 `1-16` 或 `1,3,5`。點選手動課程即可修改或刪除。日後同步整學期課表時，開學日期會依校曆調整，手動課程仍會保留。

## 支援學校

| 學校 | 登入方式 | 操作重點 |
| --- | --- | --- |
| 華立教務 | 教務帳號 | 校方要求驗證碼時，請手動同步或查詢，在內建視窗完成驗證。 |
| 韓山師範學院 | [智慧韓園統一認證](https://hscas.hstc.edu.cn/cas/login) | 先在智慧韓園登入。若教務入口拒絕存取，程式會嘗試改走校方 WebVPN。 |
| 廣州東華職業學院 | 校園網路、教務帳號 | 先連上校園網路。入口 `http://10.10.0.122/jsxsd` 必須轉至受信任的 HTTPS 登入頁，程式才會送出密碼。 |
| 合肥職業技術學院 | [校方 WebVPN](https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index) | 先登入 WebVPN，再於同一視窗開啟教務系統。 |
| 東北石油大學 | [教務系統 WebVPN](https://jwgl.webvpn.nepu.edu.cn/) | 依序完成 WebVPN 與教務系統認證；若未自動跳轉，請點選教務入口。 |

韓山師範學院的新登入流程、合肥與東北石油的 WebVPN 流程已通過模擬測試，仍待校方實際帳號驗證。廣州東華的校內連線與 Windows 版華立登入也仍待實測。

### 內建網頁登入

1. 在同一個視窗完成校方要求的認證。WebVPN 與教務系統可能各要求登入一次。若未自動跳轉，請點選「教务」或「进入教务」，或從 WebVPN 首頁開啟教務系統。
2. 辨識到相容頁面後，課表通會依序讀取整學期課表與各學期成績。若校方未提供可核對的學號，請確認是同一帳號再儲存。
3. 後續同步會優先沿用有效的登入狀態。自動更新單週課表時，須能核對網頁上的學號；無法核對時，請手動重新整理。

### 自訂網址設定

第一欄請填入**登入前的 HTTPS 教務網址**，移除網址中的查詢參數與片段（`?` 或 `#` 之後的內容）。

| 學校提供的入口 | 填寫方式 |
| --- | --- |
| 只有教務網址 | 填入教務網址即可。程式會辨識同校 `edu.cn` 網域下常見的 WebVPN 與認證跳轉。 |
| 教務與 WebVPN 各有一個網址 | 第一欄填教務網址，勾選「手动指定 WebVPN 网址」，再填入校方公布的 HTTPS WebVPN 入口。 |
| 只有經 WebVPN 代理的教務連結 | 將代理後的教務網址填入第一欄，不必在兩欄重複填寫。 |

登入後可從「教务网址与 WebVPN」調整入口。請只在校方登入頁輸入帳密。

## 課表與提醒

- **查看課程**：點選課程查看教師、教室與節次。點選課表上方的星期按鈕可切換顯示，重新開啟後會保留上次的選擇。
- **更新單週**：選好週次，再點選右上角的重新整理按鈕。選擇「全部周次」時只更新本週。若新學期開始或校曆變更，請重新同步整學期。
- **自動更新**：預設開啟，啟動程式或切回前景時會嘗試更新。週末若還有下一週，預設先顯示下週。這兩項功能可分別關閉。
- **調整外觀**：預設跟隨系統，也可指定淺色或深色。Android 12 以上支援動態配色。課表字級預設為 14，可調整至 10–22，列高會隨之調整。
- **作息時間**：在「设置」或「偏好设置」選擇「设置作息时间」，依課程起始節次輸入 08:30 或 08:30-10:00。自訂時間優先於校方時間，留空即可還原。前 12 節缺少校方時間時採用預設值；第 13–30 節未取得時間時，請先填入時間才會提醒。
- **時間衝突**：自訂節次不可與前後節次重疊或順序顛倒，前一節結束時可立即開始下一節。
- **上課提醒**：所有學校的課程預設提前 20 分鐘通知。Windows 的手動課程也支援提醒，可提前 1–120 分鐘。
- **降雨提醒**：兩個平台皆支援所有學校。天氣位置預設跟隨學校，也可在設定中手動選擇城市，跨校區時請確認位置。上課時段降雨機率達 50% 時，程式會提前一小時提醒帶傘。預報來自 [Open-Meteo](https://open-meteo.com/)，也可設定個人的和風天氣 API Host 與金鑰。

## 成績與匯出

預設顯示所有學期。從「全部学期」切換至單一學期後，課程數、平均績點、總學分與 CSV 匯出範圍會一起更新。離線時也能篩選及匯出。Windows 可按兩下成績列查看明細。

平均績點以學分加權，四捨五入至小數點後兩位。**零績點會納入平均，缺少績點則只計入總學分。** 例如，兩門各 3 學分的課，績點分別為 4 和 0，平均為 2.00；若第二門尚無績點，平均為 4.00。兩種情況的總學分都是 6。

## 常見問題

### 韓山師範學院顯示 Forbidden，怎麼辦？

請選擇「韩山师范学院 · 智慧韩园」或「韩山师范学院」，從智慧韓園登入。若教務入口顯示 Forbidden 或回傳 HTTP 403、412，程式會嘗試切換至 WebVPN。若仍遭拒絕，請確認校方的校外存取規定，並用一般瀏覽器測試相同入口。這類錯誤本身無法判定密碼是否正確。

### 已登入，為什麼只看到課表或部分成績？

課表通會自動辨識強智與乘方教務系統。乘方採用網頁表格解析，目前僅以模擬資料驗證。若頁面未自動匯入，請在內建視窗依序開啟：

- **學期課表**：選擇完整的學期課表，確認頁面有學期、第一週日期或目前週次，以及課程名稱、星期、節次與週次。
- **成績查詢**：選擇全部學期，若有分頁，請選擇顯示全部資料。程式只能讀取校方提供且能辨識的成績。

若畫面提供「保存已读取项」，可先儲存已讀取的資料，另一項仍保留舊資料。

### 華立要求驗證碼，怎麼繼續？

使用相同的教務帳號在內建視窗完成驗證。整學期同步會接著讀取各學期已公布的成績。若未自動同步，可點選「继续同步」或「继续查询」。取消時會保留原有資料。

### 同步失敗，還能查看舊資料嗎？

可以。連線失敗或發現無法解析的課程區塊時，會保留上次成功儲存的課表。若學校只顯示上課週次，未提供校曆或學期總週數，程式只能推算到已知的最後一週。請先查看同步或查詢時間，確認學期與週次。若仍需離線查看，請勿登出或清除教務資料。

### 如何移除登入資訊？

Android 使用 Android Keystore 保護本機資料，Windows 使用目前帳戶的資料保護服務加密資料檔。內建網頁登入不會儲存新密碼，但會保留登入狀態與頁面明確標示的學號，供後續同步時核對。

關閉自動更新不等於登出。更換帳號或使用共用裝置後，請先登出。若仍需離線查看同步資料，請勿清除教務資料。

- **Android**：登入後設定頁會隱藏帳密。確認「退出登录」會清除本機帳密、課表與成績快取，停止原帳號的提醒，並保留外觀與顯示設定。
- **Windows**：「仅忘记密码」會保留課表和成績；「退出登录」或「清除教务数据」會移除教務帳號與同步資料，但保留手動課程。資料檔存放於 `%LOCALAPPDATA%\ClassFlow`。首次執行時解壓縮的程式環境則位於該目錄的 `runtime-cache`。

### 本機資料無法解鎖怎麼辦？

從 Android 4.2.17、Windows 1.1.9 起，首次開啟會將舊版資料轉為加密格式。升級後請勿用舊版開啟同一份資料。

先解鎖 Android 裝置或切回原來的 Windows 帳戶，再選「重试」。確認檔案權限與剩餘空間後仍無法讀取時，Android 可在設定中選「恢复本地数据」→「重新开始」；Windows 可選「保留原文件并新建」。兩者都會保留舊檔，需重新登入同步；新金鑰無法解密舊資料，手動新增的課程也不會自動還原。

### 如何更新程式？

兩個平台預設啟動時只檢查各自的 GitHub 正式版，有新版才提示。也可關閉自動檢查，改在設定中點選「检查更新」。這不影響課表同步。

- **Android**：點選「立即下载」，可取消或重試。套件名稱、版本與簽章通過檢查後，點選「安装更新」並依系統提示確認。首次使用可能需要允許課表通安裝應用程式。
- **Windows**：選擇儲存位置，等待下載與驗證完成。結束舊版後，按兩下新的 EXE 即可使用。若下載的是 1.0.5 以前的 ZIP，仍須完整解壓縮。

## 問題回報

在 Android「设置」或 Windows「偏好设置」中開啟「问题反馈」。請依需要選擇以下方式：

- **傳送錯誤紀錄**：選取最近一次失敗的紀錄，預覽後複製或開啟郵件草稿。紀錄只含平台、版本、操作及錯誤分類。若出現 `E14`，請保留完整代碼、發生階段與狀態碼，例如「E14-HTTP 教务直连 · HTTP 412」。
- **回報學校相容性問題**：點選「写邮件」或寄信至 [Shiroko9008@dhqz.edu.eu.org](mailto:Shiroko9008@dhqz.edu.eu.org)。請附上學校名稱、登入前的公開入口網址、平台與版本、操作步驟，以及一般瀏覽器能否開啟同一入口。

錯誤紀錄不含校名、網址、帳密、Cookie、網頁內容或原始例外訊息。最近 10 筆只保留在記憶體，登出或結束程式後即清除。列表時間不會附在回報內容中。

> [!IMPORTANT]
> 郵件需由你確認後送出，收件人會看到你的電子郵件地址。請移除網址參數，遮住截圖中的姓名、學號和成績。不要附上密碼、驗證碼、登入 QR Code 或含登入憑證的連結。

[查看已回報的問題](https://github.com/YuNaiAFK/ClassFlow/issues)

## 開發與建置

修改登入或同步流程後，可先在專案根目錄使用 Node.js 執行模擬測試，不需校方帳號：

```powershell
node shared/TableTest.js
node shared/WebVpnTest.js
```

兩個平台共用 [shared](shared/) 的教務連線、資料解析與回報範本。請保留此目錄，並從專案根目錄執行下列指令。

- [windows](windows/)：在 Windows x64 安裝 JDK 21 與 PowerShell 7.4 以上，執行 `pwsh -File ./windows/build.ps1`。只執行測試可加上 `-TestOnly`。首次完整建置會下載 FlatLaf、jsoup、JNA、JSON-java 和 WebView2 SDK，並共用 Android 的 WeekData 與 WeekTest。使用 Windows 內建的 .NET Framework 編譯單檔啟動程式，產出的單一 EXE 位於 `windows/releases/`。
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

首次建置會下載 jsoup。腳本會執行週次合併、成績解析、學校路由與錯誤回報測試，接著建置、簽署並驗證 <code>Android/课表通.apk</code>。首次執行時會在本機建立測試簽章。使用不同簽章的 APK 無法直接覆蓋安裝。

</details>

<details>
<summary>程式碼導覽</summary>

| 模組 | 主要檔案 |
| --- | --- |
| Windows 介面與本機資料 | [DesktopApp.java](windows/DesktopApp.java)、[Planner.java](windows/Planner.java) |
| Windows 提醒、天氣與更新 | [Services.java](windows/Services.java) |
| 教務連線與課表解析 | [CampusClient.java](shared/CampusClient.java)、[ScheduleParser.java](shared/ScheduleParser.java) |
| 內建網頁、統一認證與 WebVPN | [Android](Android/HualiWeb.java)、[Windows](windows/HualiWeb.cs)、[共用網頁處理](shared/HualiWeb.js) |
| Android 原有程式與資源 | [apktool/](Android/apktool/) |
| 介面與分頁切換 | [Shell.java](Android/Shell.java)、[Tabs.java](Android/Tabs.java) |
| 課表更新與週次合併 | [WeekRefresh.java](Android/WeekRefresh.java)、[WeekData.java](Android/WeekData.java) |
| 成績解析、篩選與統計 | [ScoreParser.java](shared/ScoreParser.java)、[ScoreFilter.java](Android/ScoreFilter.java)、[ScoreStats.java](shared/ScoreStats.java) |
| 成績快取 | [ScoreSnapshot.java](Android/ScoreSnapshot.java) |
| 版本檢查與下載 | [Releases.java](Android/Releases.java)、[UpdateCheck.java](Android/UpdateCheck.java)、[ApkTransfer.java](Android/ApkTransfer.java) |
| 編譯用型別宣告 | [Api.java](Android/Api.java)，不會封裝進 APK |

</details>
