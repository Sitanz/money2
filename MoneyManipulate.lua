local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. ADVANCED SNIFFER UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "FinalMoneyBypassV39"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 320, 0, 180)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 60)
status.Text = "STEP 1: SELL 1 REAL FISH\n(TO CAPTURE REMOTE ID)"
status.TextColor3 = Color3.new(1, 1, 0)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 13

local btnHack = Instance.new("TextButton", main)
btnHack.Size = UDim2.new(0, 280, 0, 50)
btnHack.Position = UDim2.new(0, 20, 0, 80)
btnHack.Text = "INJECT CAPTURED REMOTE"
btnHack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
btnHack.TextColor3 = Color3.new(1, 1, 1)
btnHack.Visible = false -- Hanya muncul setelah remote tertangkap

-- 2. THE SNIFFER ENGINE
local capturedRemote = nil
local capturedArgs = nil

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    -- Mendeteksi sinyal jual atau tambah uang saat kamu melakukan transaksi asli
    if method == "FireServer" and (self.Name:lower():match("sell") or self.Name:lower():match("reward") or self.Name:lower():match("create")) then
        capturedRemote = self
        capturedArgs = args
        
        status.Text = "REMOTE CAPTURED: " .. self.Name
        status.TextColor3 = Color3.new(0, 1, 0)
        btnHack.Visible = true
        btnHack.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    end
    return oldNamecall(self, ...)
end)

-- 3. PAYLOAD INJECTION
btnHack.MouseButton1Click:Connect(function()
    if capturedRemote then
        status.Text = "INJECTING MILLIONS..."
        
        -- Kita kirim remote asli yang tertangkap, tapi kita manipulasi argumen harganya
        -- Hacker Logic: Mencari posisi angka di dalam argumen dan menggantinya dengan 999.999.999
        for i, v in ipairs(capturedArgs) do
            if type(v) == "number" or tonumber(v) then
                capturedArgs[i] = 999999999 -- Ubah jadi saldo sultan
            end
        end
        
        -- Kirim 10x paket secara instan
        for i = 1, 10 do
            capturedRemote:FireServer(unpack(capturedArgs))
        end
        
        status.Text = "INJECTION SENT! TRY SHOPPING."
    end
end)