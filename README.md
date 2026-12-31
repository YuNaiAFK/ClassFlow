# ClassFlow｜課表通

在 Android 和 Windows 上查看每週課表、接收上課提醒，或按學期查詢成績。**課表與成績分開儲存**，各自成功同步一次後，即使斷網或教務系統暫時無法使用，也能查看上次的資料。

| 平台 | 下載正式版 | 安裝方式 |
| --- | --- | --- |
| Android 7.0 以上 | [v4.2.26 · APK](https://github.com/YuNaiAFK/ClassFlow/releases/download/v4.2.26/ClassFlow-4.2.26.apk) | 開啟 APK，依系統提示安裝。 |
| Windows x64 | [v1.1.17 · 單檔 EXE](https://github.com/YuNaiAFK/ClassFlow/releases/download/windows-v1.1.17/ClassFlow-Windows-1.1.17-x64.exe) | 按兩下即可執行，不必解壓縮或另裝 Java。 |

[介面預覽](#介面預覽) · [支援學校](#支援學校) · [第一次使用](#第一次使用) · [常見問題](#常見問題) · [歷次更新](https://github.com/YuNaiAFK/ClassFlow/releases) · [回報問題](https://github.com/YuNaiAFK/ClassFlow/issues) · [開發與建置](#開發與建置)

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

## 支援學校

| 學校 | 課表與成績 | 登入方式與限制 |
| --- | --- | --- |
| 華立教務 | 可直接同步 | 使用教務帳號。若校方要求驗證碼，請手動發起同步或查詢，在內建視窗完成驗證。 |
| 韓山師範學院 | 智慧韓園統一認證 | 教務入口拒絕存取時，嘗試改走校方 WebVPN。 |
| 廣州東華職業學院 | 可嘗試直接同步 | 先連上校園網路。校方入口 `http://10.10.0.122/jsxsd` 必須轉至受信任的 HTTPS 登入頁，程式才會送出密碼。 |
| 合肥職業技術學院 | 內建網頁（測試中） | 選擇「合肥职业技术学院 · WebVPN」，在[校方入口](https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index)完成認證。 |
| 東北石油大學 | 內建網頁（測試中） | 選擇「东北石油大学 · WebVPN」，開啟[教務系統 WebVPN 入口](https://jwgl.webvpn.nepu.edu.cn/)，自行完成認證後進入教務系統。 |

**WebVPN（Android 4.2.12、Windows 1.1.4）**：從課表或成績頁開始同步，先登入 WebVPN，再在同一視窗完成教務系統登入，程式會依序讀取整學期課表與成績，不必為查詢成績重新登入。若只有一項成功，另一項會保留原有資料。在內建視窗登入後，若未自動跳轉，請點選校方教務系統。程式會嘗試讀取相容的教務頁面，目前僅以模擬資料測試，兩校均待實測。程式會保留網頁工作階段，並在本機儲存頁面明確標示的學號。僅在登入仍有效且學號一致時自動更新所選週次；若無法核對，請手動確認。更換帳號前請先登出。

韓師與東華的直接登入僅支援相容的 HTTPS 教務表單，尚不支援驗證碼、統一身分驗證。兩校仍待校內實測，Windows 版的華立登入與同步也待實際帳號驗證。

**使用智慧韓園**：選擇韓山師範學院，在內建網頁完成[校方統一認證](https://hscas.hstc.edu.cn/cas/login)。若未自動跳轉，請點選「教务」或「进入教务」。若改走 WebVPN，請依校方提示完成驗證並開啟教務系統。辨識到支援的頁面後，課表通會自動讀取整學期課表並查詢各學期成績。

## 教務系統自動辨識

Android 4.2.14、Windows 1.1.6 起，程式會依登入頁標示、網址和表格欄位辨識強智或乘方，不必手動指定系統。乘方目前採用網頁表格解析，僅通過模擬測試。

- 登入後若未自動讀取，請在內建視窗依序開啟完整的學期課表與成績查詢結果。WebVPN 可先讀取一項再開啟另一項，或點選「保存已读取项」。
- 課表須提供學期、第一週日期或當前週次，以及課程名稱、星期、節次與週次。無法判斷校曆時，不會用猜測的日期覆蓋課表。
- 成績僅讀取頁面中可辨識的資料列。若有分頁，請先選擇顯示全部資料。尚未驗證各校的客製頁面。

## 第一次使用

在「自定义教务网址」輸入登入前的 HTTPS 教務網址，不含查詢參數或片段。程式會辨識同校 edu.cn 網域下常見的 WebVPN 與校方認證入口。若需先進入 VPN，請勾選「手动指定 WebVPN 网址」，再填入校方公布的 HTTPS 入口。登入後也能從設定的「教务网址与 WebVPN」調整入口。

首次使用雙網址時，在同一視窗完成 WebVPN 和教務系統認證。若校方未自動跳轉，請點選入口中的教務系統，或使用「教务」／「进入教务」。若學校只提供 VPN 代理連結，請將代理後的教務網址填入第一欄。系統會嘗試同步相容的課表與各學期成績。後續同步優先使用仍有效的登入狀態；若校方要求重新驗證，請依畫面指示操作。程式不會代填或儲存自訂網站的密碼。共用裝置使用完畢請登出。

以下按鈕名稱沿用簡體中文介面。手機與電腦各自儲存資料，請在每部裝置上分別操作。

> [!IMPORTANT]
> 從 Android 4.2.17、Windows 1.1.9 起，首次開啟會將舊版資料轉為加密格式。Android 使用 Android Keystore 保護教務帳密、課程與成績；Windows 使用目前帳戶的資料保護服務加密本機資料檔。升級後請勿用舊版開啟同一份資料。透過內建網頁登入不會儲存新密碼。

| 步驟 | Android | Windows |
| --- | --- | --- |
| 1. 同步整學期 | 點選「登录并同步课表和成绩」，輸入教務網址並在校方網頁登入。 | 點選「同步课表」，在「自定义教务网址」輸入網址，按「确定」後登入。 |
| 2. 儲存成績 | 在「成绩」點選「一键查成绩」。 | 在「成绩查询」點選「查询成绩」。 |
| 3. 設定提醒 | 允許通知與精確鬧鐘，再設定提前時間。 | 到「偏好设置」調整提醒時間。最小化後仍會提醒，關閉視窗即結束程式。 |

**Windows 也能手動排課**：在「偏好设置」填入第一週的星期一並儲存，再點選課表空白格。週次可填 `1-16` 或 `1,3,5`。點選手動新增的課程可修改或刪除。同步整學期會依校曆調整開學日期，並保留手動課程。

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

### 華立要求驗證碼，怎麼繼續？

使用相同的教務帳號在內建視窗完成驗證。Android 4.2.21、Windows 1.1.12 起，整學期同步會接著讀取各學期已公布的成績。若網頁未提供可供核對的學號，請確認是同一帳號再儲存。若未自動同步，可點選「继续同步」或「继续查询」。取消時會保留原有資料。Windows 必須有 Microsoft Edge WebView2 執行階段。

### 同步失敗，還能查看舊資料嗎？

可以。連線失敗或發現無法解析的課程區塊時，會保留上次成功儲存的課表。若學校只顯示上課週次，未提供校曆或學期總週數，程式只能推算到已知的最後一週。請先查看同步或查詢時間，確認學期與週次。若仍需離線查看，請勿登出或清除教務資料。

### 如何移除登入資訊？

關閉自動更新課表不會刪除帳密。

- **Android**：登入後設定頁會隱藏帳密。確認「退出登录」會清除本機帳密、課表與成績快取，停止原帳號的提醒，並保留外觀與顯示設定。
- **Windows**：「仅忘记密码」會保留課表和成績；「退出登录」或「清除教务数据」會移除教務帳號與同步資料，但保留手動課程。資料檔存放於 `%LOCALAPPDATA%\ClassFlow`。首次執行時解壓縮的程式環境則位於該目錄的 `runtime-cache`。

### 本機資料無法解鎖怎麼辦？

先解鎖 Android 裝置或切回原來的 Windows 帳戶，再選「重试」。確認檔案權限與剩餘空間後仍無法讀取時，Android 可在設定中選「恢复本地数据」→「重新开始」；Windows 可選「保留原文件并新建」。兩者都會保留舊檔，需重新登入同步；新金鑰無法解密舊資料，手動新增的課程也不會自動還原。

### 如何更新程式？

兩個平台預設啟動時只檢查各自的 GitHub 正式版，有新版才提示。也可關閉自動檢查，改在設定中點選「检查更新」。這不影響課表同步。

- **Android**：點選「立即下载」，可取消或重試。套件名稱、版本與簽章通過檢查後，點選「安装更新」並依系統提示確認。首次使用可能需要允許課表通安裝應用程式。
- **Windows**：選擇儲存位置，等待下載與驗證完成。結束舊版後，按兩下新的 EXE 即可使用。若下載的是 1.0.5 以前的 ZIP，仍須完整解壓縮。

### 如何回報問題？

登入或同步失敗時，可在「问题反馈」選擇錯誤紀錄，預覽後可複製或開啟電子郵件草稿。紀錄僅包含平台、版本、操作類型與錯誤代碼及分類。E14 另標明出錯階段（元件啟動、WebVPN、統一認證、教務頁面或直接連線）與原因，例如 DNS 解析失敗、憑證錯誤或 HTTP 403。紀錄不含校名、網址、帳密、Cookie、網頁內容或原始例外訊息。列表中的時間只在本機顯示，不會附在回報內容中。最近 10 筆只保留在記憶體中，登出或結束程式後即清除。若要提供更多背景，請改用一般回報：

在 Android「设置」或 Windows「偏好设置」點選「问题反馈」，選擇「写邮件」，或直接寄信至 [Shiroko9008@dhqz.edu.eu.org](mailto:Shiroko9008@dhqz.edu.eu.org)。請提供**學校名稱、課表網站登入前的網址**、平台與版本、操作步驟及錯誤訊息。

郵件需由你確認後送出，收件人會看到你的電子郵件地址。請移除網址參數，遮住截圖中的姓名、學號、成績與登入資訊，勿附上密碼、驗證碼或登入 QR Code。

## 開發與建置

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

首次建置會下載 jsoup。腳本會執行週次合併與成績解析測試，接著建置、簽署並驗證 <code>Android/课表通.apk</code>。首次執行時會在本機建立測試簽章。使用不同簽章的 APK 無法直接覆蓋安裝。

</details>

<details>
<summary>程式碼導覽</summary>

| 模組 | 主要檔案 |
| --- | --- |
| Windows 介面與本機資料 | [DesktopApp.java](windows/DesktopApp.java)、[Planner.java](windows/Planner.java) |
| Windows 提醒、天氣與更新 | [Services.java](windows/Services.java) |
| 教務連線與課表解析 | [CampusClient.java](shared/CampusClient.java)、[ScheduleParser.java](shared/ScheduleParser.java) |
| 華立內建登入 | [Android](Android/HualiWeb.java)、[Windows](windows/HualiWeb.cs)、[共用網頁處理](shared/HualiWeb.js) |
| Android 原有程式與資源 | [apktool/](Android/apktool/) |
| 介面與分頁切換 | [Shell.java](Android/Shell.java)、[Tabs.java](Android/Tabs.java) |
| 課表更新與週次合併 | [WeekRefresh.java](Android/WeekRefresh.java)、[WeekData.java](Android/WeekData.java) |
| 成績解析、篩選與統計 | [ScoreParser.java](shared/ScoreParser.java)、[ScoreFilter.java](Android/ScoreFilter.java)、[ScoreStats.java](shared/ScoreStats.java) |
| 成績快取 | [ScoreSnapshot.java](Android/ScoreSnapshot.java) |
| 版本檢查與下載 | [Releases.java](Android/Releases.java)、[UpdateCheck.java](Android/UpdateCheck.java)、[ApkTransfer.java](Android/ApkTransfer.java) |
| 編譯用型別宣告 | [Api.java](Android/Api.java)，不會封裝進 APK |

</details>
