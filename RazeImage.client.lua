-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
-- Upload your picture to Roblox and replace the ID below with its image asset ID.
local IMAGE_ID = "rbxassetid://YOUR_IMAGE_ASSET_ID"

local player = game:GetService("Players").LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "RazeImage"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local image = Instance.new("ImageLabel")
image.Name = "Overlay"
image.BackgroundTransparency = 1
image.AnchorPoint = Vector2.new(1, 0)
image.Position = UDim2.new(1, -20, 0, 20)
image.Size = UDim2.fromOffset(200, 290)
image.Image = IMAGE_ID
image.ScaleType = Enum.ScaleType.Fit
image.Parent = gui
