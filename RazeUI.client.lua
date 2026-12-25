-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
local player = game:GetService("Players").LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "RazeRedeemer"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function make(class, parent, props)
	local obj = Instance.new(class)
	for key, value in pairs(props) do obj[key] = value end
	obj.Parent = parent
	return obj
end
local function round(obj, radius)
	make("UICorner", obj, {CornerRadius = UDim.new(0, radius)})
end
local function stroke(obj, color)
	make("UIStroke", obj, {Color = color, Thickness = 1})
end
local white, dim = Color3.fromRGB(250,250,250), Color3.fromRGB(155,155,155)
local panel = make("Frame", gui, {Size = UDim2.fromOffset(400,580), Position = UDim2.new(0,20,0.5,-290), BackgroundColor3 = Color3.fromRGB(7,7,7), BorderSizePixel = 0})
round(panel, 8)
local scale = make("UIScale", panel, {Scale = 1})
local function resize()
	local camera = workspace.CurrentCamera
	if camera then scale.Scale = math.min(1, (camera.ViewportSize.X - 30)/400, (camera.ViewportSize.Y - 30)/580) end
end
resize()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end
local function label(parent, text, x, y, w, h, size, color, font)
	return make("TextLabel", parent, {BackgroundTransparency=1, Position=UDim2.fromOffset(x,y), Size=UDim2.fromOffset(w,h), Text=text, TextSize=size, TextColor3=color or white, Font=font or Enum.Font.GothamBold, TextXAlignment=Enum.TextXAlignment.Left})
end
local function button(parent, text, x,y,w,h, light)
	local b=make("TextButton", parent, {Position=UDim2.fromOffset(x,y), Size=UDim2.fromOffset(w,h), BackgroundColor3=light and white or Color3.fromRGB(20,20,20), TextColor3=light and Color3.new(0,0,0) or white, Text=text, TextSize=14, Font=Enum.Font.GothamBold, AutoButtonColor=true, BorderSizePixel=0})
	round(b, 9)
	if not light then stroke(b, Color3.fromRGB(55,55,55)) end
	return b
end
local title = label(panel,"Raze Redeemer",10,5,135,28,14)
local drag = make("UIDragDetector", title, {ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset})
local startPosition
drag.DragStart:Connect(function() startPosition = panel.Position end)
drag.DragContinue:Connect(function()
	local delta = drag.DragUDim2
	panel.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X.Offset, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y.Offset)
end)
button(panel,"Helper",147,4,62,30,false)
button(panel,"Test",212,4,43,30,false)
button(panel,"Live Feed",258,4,72,30,false)
button(panel,"⚙",334,4,30,30,false)
local minimize=button(panel,"−",368,4,30,30,false)
local body=make("Frame",panel,{Position=UDim2.fromOffset(0,38),Size=UDim2.fromOffset(400,542),BackgroundTransparency=1})
local ring=make("Frame",body,{Position=UDim2.fromOffset(84,4),Size=UDim2.fromOffset(232,232),BackgroundColor3=Color3.fromRGB(14,14,14),BorderSizePixel=0})
round(ring,116); stroke(ring,Color3.fromRGB(60,60,60))
for i=0,47 do
	local angle=math.rad(i*7.5)
	make("Frame",ring,{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(116+100*math.sin(angle),116-100*math.cos(angle)),Size=UDim2.fromOffset(2,15),Rotation=i*7.5,BackgroundColor3=white,BorderSizePixel=0})
end
local circle=make("Frame",ring,{Position=UDim2.fromOffset(32,32),Size=UDim2.fromOffset(168,168),BackgroundColor3=white,BorderSizePixel=0})
round(circle,84); stroke(circle,Color3.fromRGB(150,150,150))
local question=label(circle,"?",0,25,168,75,58,Color3.new(0,0,0)); question.TextXAlignment=Enum.TextXAlignment.Center
local riddle=label(circle,"RIDDLE",0,100,168,30,20,Color3.new(0,0,0)); riddle.TextXAlignment=Enum.TextXAlignment.Center
local input=make("TextBox",body,{Position=UDim2.fromOffset(10,251),Size=UDim2.fromOffset(380,46),BackgroundColor3=Color3.fromRGB(12,12,12),BorderSizePixel=0,PlaceholderText="Write a code",PlaceholderColor3=Color3.fromRGB(110,110,110),Text="",TextColor3=white,TextSize=17,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false})
round(input,12); stroke(input,Color3.fromRGB(90,90,90)); make("UIPadding",input,{PaddingLeft=UDim.new(0,15),PaddingRight=UDim.new(0,75)})
local clear=button(body,"Clear",318,258,64,31,false)
local redeem=button(body,"Redeem",11,305,378,40,true)
local status=label(body,"A riddle is coming",11,358,370,28,18)
local row=make("Frame",body,{Position=UDim2.fromOffset(10,396),Size=UDim2.fromOffset(380,50),BackgroundColor3=Color3.fromRGB(22,22,22),BorderSizePixel=0}); round(row,10); stroke(row,Color3.fromRGB(45,45,45))
local clue=label(row,"the riddle is",17,0,250,50,14,white,Enum.Font.GothamMedium)
local answer=button(row,"Answer",287,9,83,32,true)
local listen=make("Frame",body,{Position=UDim2.fromOffset(10,458),Size=UDim2.fromOffset(380,51),BackgroundColor3=Color3.fromRGB(22,22,22),BorderSizePixel=0}); round(listen,10); stroke(listen,Color3.fromRGB(45,45,45))
label(listen,"Auto Listen",17,4,200,24,14)
label(listen,"NEW CODE:",17,25,200,18,12,dim,Enum.Font.GothamMedium)
local toggle=button(listen,"",316,12,47,27,true)
local knob=make("Frame",toggle,{Position=UDim2.fromOffset(24,3),Size=UDim2.fromOffset(21,21),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0}); round(knob,11)
local footer=label(body,"discord.gg/razehub",0,522,400,18,14,dim); footer.TextXAlignment=Enum.TextXAlignment.Center
clear.Activated:Connect(function() input.Text="" end)
redeem.Activated:Connect(function() status.Text = input.Text == "" and "Enter a code first" or "Redeem is not connected" end)
answer.Activated:Connect(function() clue.Text="No riddle available" end)
local enabled=true
toggle.Activated:Connect(function() enabled=not enabled; knob.Position=UDim2.fromOffset(enabled and 24 or 2,3); toggle.BackgroundColor3=enabled and white or Color3.fromRGB(85,85,85) end)
minimize.Activated:Connect(function() body.Visible=not body.Visible; panel.Size=UDim2.fromOffset(400,body.Visible and 580 or 38); minimize.Text=body.Visible and "−" or "+" end)
