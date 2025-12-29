# GarageService - Vapor Web Service

一個用 Vapor 和 Swift 構建的輕量級後端服務，提供測速資料和版本檢查功能。

## 功能特性

- 版本檢查與強制更新
- 測速站點資料取得

---

## 專案結構

```
GarageService/
├── Package.swift
├── README.md
│
└── Sources/
    └── App/
        ├── entrypoint.swift              # 應用程式進入點
        ├── configure.swift               # Vapor 配置 (middleware, services)
        ├── routes.swift                  # 路由總註冊
        │
        ├── Controllers/                  # API 控制器
        │   ├── VersionController.swift   # 版本檢查相關 API
        │   └── SpeedTestController.swift # 測速相關 API
        │
        ├── Models/                       # 資料模型
        │   ├── Requests/                 # 請求模型
        │   │   └── VersionCheckRequest.swift
        │   │
        │   └── Responses/                # 回應模型
        │       ├── APIResponse.swift     # 通用 API 回應包裝
        │       ├── VersionCheckResponse.swift
        │       └── SpeedTestResponse.swift
        │
        └── Common/                       # 共用工具
            ├── APIError.swift            # 錯誤碼定義
            └── Constants.swift           # 常數配置
```

### 目錄說明

| 目錄 | 說明 |
|------|------|
| `Controllers/` | 處理 HTTP 請求的控制器，負責接收請求、呼叫業務邏輯、回傳結果 |
| `Models/Requests/` | API 請求的 DTO (Data Transfer Object) |
| `Models/Responses/` | API 回應的 DTO |
| `Common/` | 共用的錯誤定義、常數、工具函式 |

---

## 開發環境

- Swift 5.9+
- Vapor 4.x
- macOS / Linux

---

## API 文件

### Base URL

```
https://your-domain.com/api/v1
```

---

### 1. 檢查版本 (強制更新)

檢查 App 當前版本是否需要強制更新。

**Endpoint**

```
POST /version/check
```

**Request Headers**

| 名稱 | 類型 | 必填 | 說明 |
|------|------|------|------|
| Content-Type | String | 是 | `application/json` |

**Request Body**

```json
{
  "version": "1.0.0",
  "platform": "ios"
}
```

| 參數 | 類型 | 必填 | 說明 |
|------|------|------|------|
| version | String | 是 | App 當前版本號 (語意化版本) |
| platform | String | 是 | 平台類型：`ios` 或 `android` |

**Response**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "forceUpdate": true,
    "latestVersion": "2.0.0",
    "updateUrl": "https://apps.apple.com/app/id123456",
    "releaseNotes": "重要安全更新，請立即更新"
  }
}
```

| 欄位 | 類型 | 說明 |
|------|------|------|
| forceUpdate | Boolean | 是否需要強制更新 |
| latestVersion | String | 最新版本號 |
| updateUrl | String | 更新連結 (App Store / Google Play) |
| releaseNotes | String | 更新說明 (選填) |

**Response Codes**

| code | 說明 |
|------|------|
| 0 | 成功 |
| 1001 | 參數錯誤 |
| 5000 | 伺服器錯誤 |

---

### 2. 取得測速資料

取得可用的測速站點列表與下載 URL。

**Endpoint**

```
GET /speedtest/servers
```

**Request Headers**

| 名稱 | 類型 | 必填 | 說明 |
|------|------|------|------|
| Content-Type | String | 是 | `application/json` |

**Response**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "speedCameras": [
      {
          "id": "S000989-50",
          "lim": 50,
          "lat": 25.001425,
          "lon": 121.53909,
          "dir": "往南",
          "disc": "臺北市文山區羅斯福路5段240號(往南)"
      }
    ]
  }
}
```

| 欄位 | 類型 | 說明 |
|------|------|------|
| speedCameras | Array | 測速站點列表 |
| speedCameras[].id | String | 站點唯一識別碼 |
| speedCameras[].lim | Int | 速限 |
| speedCameras[].lat | Double | 站點地理位置 |
| speedCameras[].lon | Double | 站點地理位置 |
| speedCameras[].dir | String | 方向 |
| speedCameras[].disc | String | 描述說明 |

**Response Codes**

| code | 說明 |
|------|------|
| 0 | 成功 |
| 5000 | 伺服器錯誤 |

---

## 通用錯誤回應格式

```json
{
  "code": 1001,
  "message": "Invalid parameters",
}
```

---

## 執行

### 開發環境運行

```bash
# 編譯專案
swift build

# 運行服務
swift run
```

服務啟動後運行於 `http://localhost:8080`

### 其他常用指令

```bash
# 編譯 Release 版本
swift build -c release

# 清除編譯快取
swift package clean

```

### 測試 API

```bash
# 測試版本檢查
curl -X POST http://localhost:8080/api/v1/version/check \
  -H "Content-Type: application/json" \
  -d '{"version": "1.0.0", "platform": "ios"}'

# 測試測速資料
curl http://localhost:8080/api/v1/speedtest/servers
```
