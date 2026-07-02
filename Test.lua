-- MM2 Dupe 2026 - Working with GUI
local player = game.Players.LocalPlayer
local rs = game:GetService("ReplicatedStorage")
local market = rs:FindFirstChild("MarketEvent") or rs:FindFirstChild("TradeEvent")
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local button = Instance.new("TextButton")
local textbox = Instance.new("TextBox")

-- GUI setup
gui.Parent = player.PlayerGui
frame.Parent = gui
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true

textbox.Parent = frame
textbox.Size = UDim2.new(0, 200, 0, 30)
textbox.Position = UDim2.new(0.5, -100, 0, 20)
textbox.PlaceholderText = "Enter skin name (e.g. Knife_Godly)"

button.Parent = frame
button.Size = UDim2.new(0, 150, 0, 50)
button.Position = UDim2.new(0.5, -75, 0, 80)
button.Text = "DUPE SKIN"
button.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
button.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Dupe function (2026 bypass)
local function dupeSkin(skinName)
    if not skinName or skinName == "" then return end
    
    -- Step 1: Send fake buy with negative value
    market:FireServer("Buy", skinName, -999)
    wait(0.05)
    
    -- Step 2: Overload trade queue
    for i = 1, 8 do
        market:FireServer("Trade", player.Name, skinName, "clone_"..i)
        wait(0.02)
    end
    
    -- Step 3: Send dupe flag with time manipulation
    market:FireServer("DupeRequest", skinName, tick() + 999)
    wait(0.05)
    
    -- Step 4: Force inventory desync
    game:GetService("ReplicatedStorage").InventoryCache:Destroy()
    wait(0.03)
    
    -- Step 5: Re-sync to save duplicates
    market:FireServer("SyncInv")
    
    -- Step 6: Show success message
    button.Text = "DUPED!"
    wait(1)
    button.Text = "DUPE SKIN"
end

button.MouseButton1Click:Connect(function()
    dupeSkin(textbox.Text)
end)

-- Also works with hotkey (F1)
game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.F1 then
        dupeSkin(textbox.Text)
    end
end)
