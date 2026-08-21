-- =========================================================================
-- SOLIX HUB - NO ERROR VERSION v4.9.1
-- KYZEELUCATION EDITION
-- API: http://rizzpanel-botpanel.myserverr.web.id:2000
-- =========================================================================

repeat wait() until game:IsLoaded()

-- ─── PROTECTED ENVIRONMENT ────────────────────────────
if LPH_OBFUSCATED == nil then
    LPH_NO_VIRTUALIZE = function(...) return (...) end
    LPH_ENCSTR = function(...) return (...) end
    LRM_SANITIZE = function(...) return ... end
end

local cloneref = cloneref or function(o) return o end

-- ─── SERVICES ──────────────────────────────────────────
local TweenService = cloneref(game:GetService("TweenService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local Players = cloneref(game:GetService("Players"))
local TextService = cloneref(game:GetService("TextService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Lighting = cloneref(game:GetService("Lighting"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local Workspace = cloneref(game:GetService("Workspace"))
local CoreGui = cloneref(game:GetService("CoreGui"))

local LocalPlayer = cloneref(Players.LocalPlayer)

-- ─── EXECUTOR DETECTION ────────────────────────────────
local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled

local function getExecutor()
    local ok, result = pcall(function()
        return identifyexecutor and identifyexecutor() or "Unknown"
    end)
    return ok and result or "Unknown"
end

local Executor = getExecutor()

if Executor == "Wave" then
    getgenv().gethui = function()
        return CoreGui
    end
end

-- ─── FOLDER CONFIG ─────────────────────────────────────
local Folder_Configs = {
    Directory = "solixhub",
    Assets = "solixhub/Assets",
    Configs = "solixhub/Configs",
    Datas = "solixhub/Datas",
    Images = "solixhub/Images",
    Themes = "solixhub/Themes"
}

for _, Folder in pairs(Folder_Configs) do
    local success, err = pcall(function()
        if not isfolder(Folder) then
            makefolder(Folder)
        end
    end)
    if not success then
        warn("[Solix Hub] Failed to create folder:", Folder, err)
    end
end

-- ─── API CONFIG ────────────────────────────────────────
local API_BASE = "http://rizzpanel-botpanel.myserverr.web.id:2000"
local API_KEY = "solix-hub-2026"

local Config = {
    File = "solixhub/savedkey.txt",
    Workink = "https://rekonise.com/linkvertise-2bbnc",
    Rinku = "https://rekonise.com/rinku-z0di3",
    Discord = "https://discord.gg/solixhub",
    Shop = "https://solixhub.com/free",
    API = API_BASE,
    API_KEY = API_KEY
}

-- ─── GAME LIST ──────────────────────────────────────────
local GameList = {
    ["9584852943"] = { id = "61e0f394c005902cda5643069ac59226", keyless = false, name = "+1 Speed Keyboard Escape" },
    ["7326934954"] = { id = "00e140acb477c5ecde501c1d448df6f9", keyless = true, name = "99 Nights in the Forest" },
    ["10148749921"] = { id = "0d120852a6e2eb65c691e5ce2c628429", keyless = false, name = "Animal Hospital" },
    ["4658598196"] = { id = "d383a1d5c0a779bbfd0a2b74437923d5", keyless = true, name = "Attack on Titan Revolution" },
    ["5130394318"] = { id = "3e7a75a970118d0f0cf629369524dc7d", keyless = false, name = "Bizarre Lineage" },
    ["994732206"] = { id = "e2718ddebf562c5c4080dfce26b09398", keyless = false, name = "Blox Fruits" },
    ["10200395747"] = { id = "535322ccaa7a6ba59febea91b085c89c", keyless = true, name = "Grow a Garden 2" },
    ["3808223175"] = { id = "4fe2dfc202115670b1813277df916ab2", keyless = false, name = "Jujutsu Infinite" },
    ["66654135"] = { id = "1bc67a62ae73efe4babe9f2b6b7e4646", keyless = true, name = "Murder Mystery 2" },
    ["7395930870"] = { id = "d3191d52e71790d40a4d169f5becd325", keyless = true, name = "Sell Lemons" },
    ["1511883870"] = { id = "fefdf5088c44beb34ef52ed6b520507c", keyless = false, name = "Shindo Life" },
    ["7219654364"] = { id = "a5182e78f7af6810e08e05cb72542dbf", keyless = true, name = "Sheriff VS Murderer" },
    ["10475794799"] = { id = "7c9b5f90b8e6b7f89698e773feb9eac2", keyless = true, name = "Dig & Clean" },
    ["7613921865"] = { id = "46d43d3868af285218f28453704b620b", keyless = true, name = "Anime Expeditions" },
    ["10563114921"] = { id = "82f55d768183c258359d9a7c093d5a60", keyless = true, name = "Steal An Egg" }
}

-- ─── ERROR MESSAGES ────────────────────────────────────
local ErrorMessages = {
    KEY_EXPIRED = "⚠️ Key kamu sudah habis. Beli baru di Shop!",
    KEY_BANNED = "❌ Key ini dibanned. Join Discord untuk bantuan.",
    KEY_HWID_LOCKED = "🔒 Key sudah dipakai di PC lain. Reset HWID di Discord.",
    KEY_INCORRECT = "❌ Key salah. Cek lagi dan coba ulang.",
    KEY_INVALID = "❌ Key tidak valid.",
    SCRIPT_ID_INCORRECT = "❌ Script ID salah.",
    SCRIPT_ID_INVALID = "❌ Script tidak ditemukan.",
    INVALID_EXECUTOR = "❌ Executor kamu tidak didukung.",
    SECURITY_ERROR = "⚠️ Ada masalah keamanan. Coba lagi.",
    TIME_ERROR = "⏰ Setel waktu PC kamu dan coba lagi.",
    UNKNOWN_ERROR = "❌ Terjadi error. Join Discord untuk bantuan.",
    NETWORK_ERROR = "🌐 Gagal terhubung ke server. Cek koneksi internet.",
}

-- ─── GAME CONFIG ───────────────────────────────────────
local GameId = tostring(game.GameId)
local GameConfig = GameList[GameId]

if not GameConfig then
    StarterGui:SetCore("SendNotification", {
        Title = "Solix Hub",
        Text = "❌ Game ini tidak didukung!",
        Icon = "rbxassetid://137698471325689",
        Duration = 5
    })
    return
end

local ScriptId = GameConfig.id
local IsKeyless = GameConfig.keyless

-- ─── SAFE API CALL ────────────────────────────────────
local function safeHttpGet(url)
    local success, result = pcall(function()
        return game:HttpGet(url)
    end)
    if success then
        return result
    else
        warn("[Solix Hub] HTTP GET failed:", url, result)
        return nil
    end
end

local function safeHttpPost(url, data)
    local success, result = pcall(function()
        return game:HttpPost(url, data)
    end)
    if success then
        return result
    else
        warn("[Solix Hub] HTTP POST failed:", url, result)
        return nil
    end
end

-- ─── API FUNCTIONS ────────────────────────────────────
local function apiGet(endpoint)
    local url = API_BASE .. endpoint
    return safeHttpGet(url)
end

local function apiPost(endpoint, data)
    local url = API_BASE .. endpoint
    return safeHttpPost(url, data)
end

-- ─── VALIDATE KEY VIA API ─────────────────────────────
local function validateKeyAPI(key)
    local url = API_BASE .. "/api/key/validate"
    local data = "key=" .. key
    local response = safeHttpPost(url, data)
    if not response then
        return { valid = false, reason = "NETWORK_ERROR", message = "Gagal terhubung ke server" }
    end
    
    local success, result = pcall(function()
        return HttpService:JSONDecode(response)
    end)
    
    if not success then
        return { valid = false, reason = "INVALID_RESPONSE", message = "Respons server tidak valid" }
    end
    
    return result
end

-- ─── USE KEY VIA API ───────────────────────────────────
local function useKeyAPI(key)
    local url = API_BASE .. "/api/key/use"
    local data = "key=" .. key .. "&userId=" .. tostring(LocalPlayer.UserId)
    local response = safeHttpPost(url, data)
    if not response then
        return { success = false, message = "Gagal terhubung ke server" }
    end
    
    local success, result = pcall(function()
        return HttpService:JSONDecode(response)
    end)
    
    if not success then
        return { success = false, message = "Respons server tidak valid" }
    end
    
    return result
end

-- ─── GET TODAY KEY ────────────────────────────────────
local function getTodayKeyAPI()
    local response = apiGet("/api/key/today")
    if not response then
        return nil
    end
    
    local success, result = pcall(function()
        return HttpService:JSONDecode(response)
    end)
    
    if not success then
        return nil
    end
    
    return result
end

-- ─── DELETE FILE SAFE ─────────────────────────────────
local function DeleteFile(Input)
    local success, err = pcall(function()
        if isfile(Input) then
            delfile(Input)
        end
    end)
    if not success then
        warn("[Solix Hub] Failed to delete file:", err)
    end
end

-- ─── CHECK LOW UNC ────────────────────────────────────
local LowUnc = not (hookfunction and hookmetamethod)

-- ─── LOAD SCRIPT ──────────────────────────────────────
local function LoadMainScript()
    local loaderUrl = "https://api.luarmor.net/files/v4/loaders/" .. ScriptId .. ".lua"
    local scriptContent = safeHttpGet(loaderUrl)
    
    if not scriptContent then
        warn("[Solix Hub] Failed to load script from Luarmor")
        StarterGui:SetCore("SendNotification", {
            Title = "Solix Hub",
            Text = "❌ Gagal memuat script. Coba lagi nanti.",
            Icon = "rbxassetid://137698471325689",
            Duration = 5
        })
        return false
    end
    
    local success, result = pcall(function()
        return loadstring(scriptContent)()
    end)
    
    if not success then
        warn("[Solix Hub] Failed to execute script:", result)
        StarterGui:SetCore("SendNotification", {
            Title = "Solix Hub",
            Text = "❌ Error: " .. tostring(result):sub(1, 50),
            Icon = "rbxassetid://137698471325689",
            Duration = 5
        })
        return false
    end
    
    return true
end

-- ─── IF KEYLESS ────────────────────────────────────────
if IsKeyless then
    print("[Solix Hub] Keyless game detected. Loading script...")
    LoadMainScript()
    return
end

-- ─── UI SYSTEM ─────────────────────────────────────────
local function CreateUI()
    -- Check if UI already exists
    if CoreGui:FindFirstChild("SolixHub_UI") then
        CoreGui.SolixHub_UI:Destroy()
    end
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SolixHub_UI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    ScreenGui.DisplayOrder = 999
    
    local success, err = pcall(function()
        ScreenGui.Parent = CoreGui
    end)
    
    if not success then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    
    -- ─── MAIN FRAME ──────────────────────────────────
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Size = UDim2.new(0, 420, 0, 360)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.BackgroundColor3 = Color3.fromRGB(14, 13, 18)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.ClipsDescendants = true
    MainFrame.Parent = ScreenGui
    
    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 12)
    MainCorner.Parent = MainFrame
    
    -- ─── BORDER ─────────────────────────────────────
    local Border = Instance.new("UIStroke")
    Border.Thickness = 1.5
    Border.Color = Color3.fromRGB(42, 40, 52)
    Border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Border.Parent = MainFrame
    
    -- ─── RAINBOW EFFECT ────────────────────────────
    local RainbowTimer = 0
    game:GetService("RunService").RenderStepped:Connect(function()
        RainbowTimer = RainbowTimer + 0.02
        local hue = (RainbowTimer * 0.15) % 1
        Border.Color = Color3.fromHSV(hue, 0.8, 1)
    end)
    
    -- ─── TITLE ──────────────────────────────────────
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, -30, 0, 24)
    TitleLabel.Position = UDim2.new(0, 15, 0, 10)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "★ SOLIX HUB ★"
    TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 255)
    TitleLabel.TextSize = 16
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Parent = MainFrame
    
    -- ─── SUBTITLE ───────────────────────────────────
    local SubTitle = Instance.new("TextLabel")
    SubTitle.Size = UDim2.new(1, -30, 0, 16)
    SubTitle.Position = UDim2.new(0, 15, 0, 36)
    SubTitle.BackgroundTransparency = 1
    SubTitle.Text = "🔑 Masukkan Key untuk melanjutkan"
    SubTitle.TextColor3 = Color3.fromRGB(148, 144, 162)
    SubTitle.TextSize = 11
    SubTitle.Font = Enum.Font.GothamMedium
    SubTitle.TextXAlignment = Enum.TextXAlignment.Left
    SubTitle.Parent = MainFrame
    
    -- ─── INPUT BOX ──────────────────────────────────
    local InputBox = Instance.new("TextBox")
    InputBox.Size = UDim2.new(1, -30, 0, 38)
    InputBox.Position = UDim2.new(0, 15, 0, 56)
    InputBox.BackgroundColor3 = Color3.fromRGB(22, 21, 28)
    InputBox.TextColor3 = Color3.fromRGB(245, 245, 255)
    InputBox.PlaceholderColor3 = Color3.fromRGB(148, 144, 162)
    InputBox.PlaceholderText = "Paste Key disini..."
    InputBox.Text = ""
    InputBox.TextSize = 13
    InputBox.Font = Enum.Font.GothamMedium
    InputBox.ClearTextOnFocus = false
    InputBox.Parent = MainFrame
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 8)
    InputCorner.Parent = InputBox
    
    local InputStroke = Instance.new("UIStroke")
    InputStroke.Color = Color3.fromRGB(42, 40, 52)
    InputStroke.Thickness = 1
    InputStroke.Parent = InputBox
    
    -- ─── BUTTONS ────────────────────────────────────
    local ButtonsRow = Instance.new("Frame")
    ButtonsRow.Size = UDim2.new(1, -30, 0, 38)
    ButtonsRow.Position = UDim2.new(0, 15, 0, 100)
    ButtonsRow.BackgroundTransparency = 1
    ButtonsRow.Parent = MainFrame
    
    -- Get Key Button
    local GetKeyBtn = Instance.new("TextButton")
    GetKeyBtn.Size = UDim2.new(0.5, -5, 1, 0)
    GetKeyBtn.Position = UDim2.new(0, 0, 0, 0)
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(215, 40, 114)
    GetKeyBtn.Text = "🔗 AMBIL KEY"
    GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    GetKeyBtn.TextSize = 12
    GetKeyBtn.Font = Enum.Font.GothamBold
    GetKeyBtn.AutoButtonColor = false
    GetKeyBtn.Parent = ButtonsRow
    
    local GetKeyCorner = Instance.new("UICorner")
    GetKeyCorner.CornerRadius = UDim.new(0, 8)
    GetKeyCorner.Parent = GetKeyBtn
    
    -- Check Key Button
    local CheckKeyBtn = Instance.new("TextButton")
    CheckKeyBtn.Size = UDim2.new(0.5, -5, 1, 0)
    CheckKeyBtn.Position = UDim2.new(0.5, 5, 0, 0)
    CheckKeyBtn.BackgroundColor3 = Color3.fromRGB(32, 30, 40)
    CheckKeyBtn.Text = "✔ CEK KEY"
    CheckKeyBtn.TextColor3 = Color3.fromRGB(245, 245, 255)
    CheckKeyBtn.TextSize = 12
    CheckKeyBtn.Font = Enum.Font.GothamBold
    CheckKeyBtn.AutoButtonColor = false
    CheckKeyBtn.Parent = ButtonsRow
    
    local CheckCorner = Instance.new("UICorner")
    CheckCorner.CornerRadius = UDim.new(0, 8)
    CheckCorner.Parent = CheckKeyBtn
    
    -- ─── STATUS BANNER ─────────────────────────────
    local StatusBanner = Instance.new("Frame")
    StatusBanner.Size = UDim2.new(1, -30, 0, 28)
    StatusBanner.Position = UDim2.new(0, 15, 0, 144)
    StatusBanner.BackgroundColor3 = Color3.fromRGB(16, 12, 28)
    StatusBanner.Parent = MainFrame
    
    local StatusCorner = Instance.new("UICorner")
    StatusCorner.CornerRadius = UDim.new(0, 6)
    StatusCorner.Parent = StatusBanner
    
    local StatusMsg = Instance.new("TextLabel")
    StatusMsg.Size = UDim2.new(1, -12, 1, 0)
    StatusMsg.Position = UDim2.new(0, 6, 0, 0)
    StatusMsg.BackgroundTransparency = 1
    StatusMsg.Text = "⚡ Masukkan Key untuk verifikasi"
    StatusMsg.TextColor3 = Color3.fromRGB(180, 175, 205)
    StatusMsg.TextSize = 10
    StatusMsg.Font = Enum.Font.GothamMedium
    StatusMsg.TextWrapped = true
    StatusMsg.Parent = StatusBanner
    
    -- ─── INFO CARD ──────────────────────────────────
    local InfoCard = Instance.new("Frame")
    InfoCard.Size = UDim2.new(1, -30, 0, 140)
    InfoCard.Position = UDim2.new(0, 15, 0, 178)
    InfoCard.BackgroundColor3 = Color3.fromRGB(17, 13, 29)
    InfoCard.Parent = MainFrame
    
    local InfoCorner = Instance.new("UICorner")
    InfoCorner.CornerRadius = UDim.new(0, 8)
    InfoCorner.Parent = InfoCard
    
    local InfoStroke = Instance.new("UIStroke")
    InfoStroke.Color = Color3.fromRGB(55, 40, 45)
    InfoStroke.Thickness = 1
    InfoStroke.Parent = InfoCard
    
    local InfoLabel = Instance.new("TextLabel")
    InfoLabel.Size = UDim2.new(1, -16, 1, -10)
    InfoLabel.Position = UDim2.new(0, 8, 0, 5)
    InfoLabel.BackgroundTransparency = 1
    InfoLabel.TextColor3 = Color3.fromRGB(242, 160, 120)
    InfoLabel.TextSize = 10
    InfoLabel.Font = Enum.Font.Gotham
    InfoLabel.TextWrapped = true
    InfoLabel.TextYAlignment = Enum.TextYAlignment.Top
    InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
    InfoLabel.Text = [[📌 PENGUMUMAN:
• Script ini menggunakan sistem Key untuk keamanan.
• Key otomatis ganti setiap hari jam 00:00 WIB.
• Cara dapat Key: Klik "AMBIL KEY" lalu copy key dari link.
• Key hanya berlaku di hari yang sama.
• Jika Key error, ambil key baru!

Terima kasih sudah menggunakan Solix Hub! ❤️]]
    InfoLabel.Parent = InfoCard
    
    -- ─── FUNCTIONS ──────────────────────────────────
    local function SetStatus(text, color, bgColor)
        StatusMsg.Text = text
        StatusMsg.TextColor3 = color or Color3.fromRGB(180, 175, 205)
        StatusBanner.BackgroundColor3 = bgColor or Color3.fromRGB(16, 12, 28)
    end
    
    local function PlayBounce(btn)
        local origSize = btn.Size
        local origPos = btn.Position
        local shrinkSize = UDim2.new(origSize.X.Scale, origSize.X.Offset - 4, origSize.Y.Scale, origSize.Y.Offset - 4)
        local shrinkPos = UDim2.new(origPos.X.Scale, origPos.X.Offset + 2, origPos.Y.Scale, origPos.Y.Offset + 2)
        
        local t1 = TweenService:Create(btn, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = shrinkSize,
            Position = shrinkPos
        })
        local t2 = TweenService:Create(btn, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = origSize,
            Position = origPos
        })
        
        t1:Play()
        t1.Completed:Connect(function() t2:Play() end)
    end
    
    local function CopyToClipboard(text)
        local success, err = pcall(function()
            if setclipboard then
                setclipboard(text)
            elseif toclipboard then
                toclipboard(text)
            else
                return false
            end
        end)
        return success
    end
    
    -- ─── EVENT: GET KEY ────────────────────────────
    GetKeyBtn.MouseButton1Click:Connect(function()
        PlayBounce(GetKeyBtn)
        CopyToClipboard(Config.Workink)
        
        SetStatus("📋 Link sudah disalin! Buka browser untuk ambil key.", 
            Color3.fromRGB(0, 240, 255),
            Color3.fromRGB(0, 50, 60)
        )
        
        GetKeyBtn.Text = "✔ SUDAH DISALIN"
        task.delay(2, function()
            if GetKeyBtn and GetKeyBtn.Parent then
                GetKeyBtn.Text = "🔗 AMBIL KEY"
            end
        end)
    end)
    
    -- ─── EVENT: CHECK KEY ──────────────────────────
    local isChecking = false
    
    CheckKeyBtn.MouseButton1Click:Connect(function()
        if isChecking then return end
        isChecking = true
        
        PlayBounce(CheckKeyBtn)
        CheckKeyBtn.Text = "⏳ Memeriksa..."
        SetStatus("⏳ Sedang memeriksa key...", 
            Color3.fromRGB(240, 240, 255),
            Color3.fromRGB(26, 20, 45)
        )
        
        task.wait(0.3)
        
        local enteredKey = string.gsub(InputBox.Text, "%s+", "")
        
        if enteredKey == "" then
            SetStatus("❌ Masukkan
