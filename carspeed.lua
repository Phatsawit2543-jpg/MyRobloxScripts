local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local TextButton = Instance.new("TextButton")

ScreenGui.Name = "SpeedHub"
ScreenGui.Parent = game.CoreGui
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
Frame.Size = UDim2.new(0, 200, 100)
Frame.Active = true
Frame.Draggable = true

TextBox.Parent = Frame
TextBox.Size = UDim2.new(0, 180, 0, 30)
TextBox.Position = UDim2.new(0, 10, 0, 15)
TextBox.PlaceholderText = "ใส่ความเร็ว (เช่น 300)"
TextBox.Text = ""

TextButton.Parent = Frame
TextButton.Size = UDim2.new(0, 180, 0, 35)
TextButton.Position = UDim2.new(0, 10, 0, 55)
TextButton.Text = "SET SPEED"
TextButton.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)

TextButton.MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    local seat = player.Character and player.Character:FindFirstChildOfClass("Humanoid") and player.Character:FindFirstChildOfClass("Humanoid").SeatPart
    if seat and seat:IsA("VehicleSeat") then
        seat.MaxSpeed = tonumber(TextBox.Text) or 100
    end
end)
