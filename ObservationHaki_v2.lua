-- ╔══════════════════════════════════════════════╗
-- ║   OBSERVATION HAKI  |  Blox Fruits Fix      ║
-- ╚══════════════════════════════════════════════╝

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LP  = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()

_G.ObsActive = true

-- ══════════════════════════════════════════════
--   BẬT OBSERVATION HAKI – Blox Fruits Method
-- ══════════════════════════════════════════════

local function ActivateObs()
    Char = LP.Character or LP.CharacterAdded:Wait()

    -- Method 1: BoolValue "Ken" trên character (cách phổ biến nhất BF)
    pcall(function()
        local Ken = Char:FindFirstChild("Ken")
            or Char:FindFirstChild("KenHaki")
            or Char:FindFirstChild("Observation")
        if Ken and Ken:IsA("BoolValue") then
            Ken.Value = true
        end
    end)

    -- Method 2: Remote UpdateObservation (BF chính thức)
    pcall(function()
        ReplicatedStorage.Remotes.UpdateObservation:FireServer()
    end)

    -- Method 3: Duyệt tất cả remote trong Remotes folder
    pcall(function()
        for _, v in ipairs(ReplicatedStorage.Remotes:GetDescendants()) do
            if v:IsA("RemoteEvent") then
                local n = v.Name:lower()
                if n:find("observation") or n:find("ken") then
                    v:FireServer()
                end
            end
        end
    end)

    -- Method 4: Net module cách gọi BF
    pcall(function()
        local Net = require(ReplicatedStorage.Modules.Net)
        Net["RE/UpdateObservation"]:FireServer()
    end)

    -- Method 5: Set Attribute trực tiếp trên Character
    pcall(function()
        Char:SetAttribute("Ken", true)
        Char:SetAttribute("KenHaki", true)
        Char:SetAttribute("Observation", true)
    end)
end

-- ══════════════════════════════════════════════
--   XÓA HIỆU ỨNG HAKI (Remove FX)
-- ══════════════════════════════════════════════

local function RemoveObs()
    _G.ObsActive = false
    Char = LP.Character
    if not Char then return end

    -- Tắt BoolValue
    pcall(function()
        for _, v in ipairs(Char:GetDescendants()) do
            if (v.Name:lower():find("ken") or v.Name:lower():find("observation"))
                and v:IsA("BoolValue")
            then
                v.Value = false
            end
        end
    end)

    -- Tắt Attribute
    pcall(function()
        Char:SetAttribute("Ken", false)
        Char:SetAttribute("KenHaki", false)
        Char:SetAttribute("Observation", false)
    end)

    -- Xóa hiệu ứng visual: Highlight, Aura, Particles
    for _, obj in ipairs(Char:GetDescendants()) do
        local n = obj.Name:lower()
        if n:find("ken") or n:find("haki") or n:find("observation") or n:find("aura") then
            pcall(function()
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("PointLight")
                    or obj:IsA("Highlight") or obj:IsA("SelectionBox") or obj:IsA("BillboardGui")
                then
                    obj.Enabled = false
                    obj:Destroy()
                end
            end)
        end
    end

    -- Fire remote tắt
    pcall(function()
        ReplicatedStorage.Remotes.UpdateObservation:FireServer(false)
    end)

    print("[Observation] 🗑️ Đã xóa hiệu ứng!")
end

-- ══════════════════════════════════════════════
--   LOOP GIỮ HAKI BẬT (mỗi 0.1s)
-- ══════════════════════════════════════════════

task.spawn(function()
    while true do
        task.wait(0.1)
        if _G.ObsActive then
            ActivateObs()
        end
    end
end)

-- Auto bật lại sau respawn
LP.CharacterAdded:Connect(function(c)
    Char = c
    task.wait(2)
    if _G.ObsActive then
        ActivateObs()
    end
end)

-- ══════════════════════════════════════════════
--   CHẠY NGAY KHI LOAD
-- ══════════════════════════════════════════════

ActivateObs()

-- ══════════════════════════════════════════════
--   API GỌI THỦ CÔNG
--   _G.ObsOn()   → bật lại
--   _G.ObsOff()  → xóa hiệu ứng + tắt
-- ══════════════════════════════════════════════

_G.ObsOn  = function() _G.ObsActive = true;  ActivateObs() end
_G.ObsOff = function() RemoveObs() end

print("✅ Observation Haki loaded!")
print("   _G.ObsOn()  → Bật")
print("   _G.ObsOff() → Xóa hiệu ứng")
