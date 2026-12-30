# ClassFlow｜課表通

在 Android 手機上查看課表、設定上課提醒，並依學期查詢成績。同步課表並成功查詢一次成績後，即使沒有網路，也能查看上次儲存的資料。

**[下載最新正式版](https://github.com/YuNaiAFK/ClassFlow/releases/latest)** · [歷次更新](https://github.com/YuNaiAFK/ClassFlow/releases) · [回報問題](https://github.com/YuNaiAFK/ClassFlow/issues)

- **適用對象**：華立教務（www.hltz.net）。4.2.1 另提供韓山師範學院與廣州東華職業學院的網頁匯入（實驗功能，尚待校內實測）。
- **系統需求**：Android 7.0 以上。App 介面以簡體中文為主，以下按鈕名稱沿用畫面上的文字。

## 第一次使用

**廣州東華職業學院（10.10.0.122）**：請先連上對應學校的校園網路並確認校方公布的網址。此入口使用未加密的 HTTP，登入資訊可能遭到攔截。選擇「广州东华职业学院」後，匯入方式與韓師相同，尚待校內實測。

**韓山師範學院**：在設定中選擇學校，點「登录韩师教务」，在校方網頁登入。開啟學期課表後點「导入课表」，確認筆數並選擇第一週的星期一。查詢成績時請先顯示所有學期，再點「导入成绩」。匯入只會取代對應類別的本機資料，分頁時只會讀取當頁。暫不支援自動同步或上課提醒。切換學校前請先登出。

> **華立登入前請注意**：教務帳號與密碼會以未加密的方式儲存在 App 私有空間。請使用個人裝置。關閉自動更新課表不會清除帳密。登入成功後，設定頁只顯示登入狀態。點選「退出登录」並確認後，會清除本機帳密、課表與成績快取，並重新顯示空白登入欄位。

1. **安裝**：在[最新正式版](https://github.com/YuNaiAFK/ClassFlow/releases/latest)頁面下方的 **Assets** 下載副檔名為 <code>.apk</code> 的檔案，開啟後依照 Android 提示安裝。
2. **同步華立課表**：到「设置」輸入教務帳號與密碼，點選「保存并同步课表」下載整學期課表。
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

本專案以既有 APK 為基礎，使用 Apktool、Smali 與 Java 建置。請使用 [build.ps1](build.ps1)，而非 Gradle。

<details>
<summary>在 Windows 建置 APK</summary>

1. 安裝 PowerShell 7.4 以上、JDK 21、Android SDK Platform 36 與 Build Tools 36.0.0。
2. 將 JDK 的 <code>bin</code> 目錄加入 <code>PATH</code>，並將 <code>ANDROID_HOME</code> 設為 Android SDK 根目錄。
3. 下載 [Apktool 3.0.3](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3)，將 JAR 檔放在專案的 <code>tools/apktool.jar</code>。
4. 在專案根目錄執行：

~~~powershell
pwsh -File ./build.ps1
~~~

腳本會執行週次合併與成績解析測試，接著建置、簽署並驗證 <code>课表通.apk</code>。首次執行時會在本機建立測試簽章。使用不同簽章的 APK 無法直接覆蓋安裝。

</details>

<details>
<summary>程式碼導覽</summary>

| 模組 | 主要檔案 |
| --- | --- |
| 原有程式與資源 | [apktool/](apktool/) |
| 介面與分頁切換 | [Shell.java](Shell.java)、[Tabs.java](Tabs.java) |
| 課表更新與週次合併 | [WeekRefresh.java](WeekRefresh.java)、[WeekData.java](WeekData.java) |
| 成績解析、篩選與統計 | [ScoreParser.java](ScoreParser.java)、[ScoreFilter.java](ScoreFilter.java)、[ScoreStats.java](ScoreStats.java) |
| 成績快取 | [ScoreSnapshot.java](ScoreSnapshot.java) |
| 版本檢查與下載 | [Releases.java](Releases.java)、[UpdateCheck.java](UpdateCheck.java)、[ApkTransfer.java](ApkTransfer.java) |
| 編譯用型別宣告 | [Api.java](Api.java)，不會封裝進 APK |

</details>
