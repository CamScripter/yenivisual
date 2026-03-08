-- Instances
local G2L = {};

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

-- ScreenGui
G2L["1"] = Instance.new("ScreenGui", Players.LocalPlayer:WaitForChild("PlayerGui"));
G2L["1"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
G2L["1"].ResetOnSpawn = false
G2L["1"].DisplayOrder = 999999 -- her zaman üstte
G2L["1"].IgnoreGuiInset = true -- üst bar etkilenmez

-- MainFrame
G2L["2"] = Instance.new("Frame", G2L["1"]);
G2L["2"].BorderSizePixel = 0;
G2L["2"].BackgroundColor3 = Color3.fromRGB(25, 25, 25);
G2L["2"].Size = UDim2.new(0, 240, 0, 220); -- küçültüldü
G2L["2"].AnchorPoint = Vector2.new(0.5,0.5);
G2L["2"].Position = UDim2.new(0.5, 0, 0.5, 0);
G2L["2"].Name = "MainFrame";

local scale = Instance.new("UIScale")
scale.Scale = 1
scale.Parent = G2L["2"]

-- Corner
G2L["3"] = Instance.new("UICorner", G2L["2"]);
G2L["3"].CornerRadius = UDim.new(0, 12);

-- Title
G2L["4"] = Instance.new("TextLabel", G2L["2"]);
G2L["4"].Size = UDim2.new(1, 0, 0, 40);
G2L["4"].BackgroundTransparency = 1;
G2L["4"].Text = "Trade Scam";
G2L["4"].TextScaled = true;
G2L["4"].TextWrapped = true;
G2L["4"].FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json");
G2L["4"].TextColor3 = Color3.fromRGB(255,255,255);

-- Line
G2L["5"] = Instance.new("Frame", G2L["2"]);
G2L["5"].Size = UDim2.new(1, 0, 0, 1);
G2L["5"].Position = UDim2.new(0, 0, 0, 45);
G2L["5"].BorderSizePixel = 0;
G2L["5"].BackgroundColor3 = Color3.fromRGB(255,255,255);

G2L["6"] = Instance.new("UIGradient", G2L["5"]);
G2L["6"].Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0,0,0)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,0))
};

-- Version
G2L["7"] = Instance.new("TextLabel", G2L["2"]);
G2L["7"].Size = UDim2.new(1, 0, 0, 15);
G2L["7"].Position = UDim2.new(0, 0, 0, 50);
G2L["7"].BackgroundTransparency = 1;
G2L["7"].Text = "v1.0";
G2L["7"].TextScaled = true;
G2L["7"].TextColor3 = Color3.fromRGB(200,200,200);
G2L["7"].FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json");

-- Button Creator
local function createButton(name,text,color,posY)
	local btn = Instance.new("TextButton", G2L["2"])
	btn.Name = name
	btn.Size = UDim2.new(0.85, 0, 0, 40)
	btn.Position = UDim2.new(0.075, 0, 0, posY)
	btn.BackgroundColor3 = color
	btn.Text = text
	btn.TextScaled = true
	btn.TextWrapped = true
	btn.TextColor3 = Color3.new(1,1,1)
	btn.BorderSizePixel = 0
	btn.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")

	local corner = Instance.new("UICorner", btn)
	corner.CornerRadius = UDim.new(0,12)

	local stroke = Instance.new("UIStroke", btn)
	stroke.Thickness = 2
	stroke.Transparency = 0.3

	return btn
end

G2L["8"] = createButton("ForceAccept","Force Accept",Color3.fromRGB(0,209,255),75)
G2L["b"] = createButton("FreezeTrade","Freeze Trade",Color3.fromRGB(255,71,74),120)
G2L["e"] = createButton("ForceGive","Force Give All Godlys",Color3.fromRGB(136,50,255),165)

-- States
local freezeTrade = false
local autoAccept = false
local autoGiveGodlys = false

-- Freeze Trade Toggle
G2L["b"].MouseButton1Click:Connect(function()
    freezeTrade = not freezeTrade
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Trade Scam";
        Text = freezeTrade and "Freeze Trade Enabled" or "Freeze Trade Disabled";
        Duration = 4;
    })
    -- Freeze trade logic buraya eklenebilir
end)

-- Force Accept Toggle
G2L["8"].MouseButton1Click:Connect(function()
    autoAccept = not autoAccept
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Trade Scam";
        Text = autoAccept and "Force Accept Enabled" or "Force Accept Disabled";
        Duration = 4;
    })
    -- Auto accept logic buraya eklenebilir
end)

-- Force Give All Godlys Toggle
G2L["e"].MouseButton1Click:Connect(function()
    autoGiveGodlys = not autoGiveGodlys
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Trade Scam";
        Text = autoGiveGodlys and "Godlys Adding" or "Godlys Stopped";
        Duration = 4;
    })
    -- Auto give godlys logic buraya eklenebilir
end)

-- DRAG SYSTEM (PC + MOBILE)
local dragging = false
local dragStart
local startPos

local function update(input)
	local delta = input.Position - dragStart
	G2L["2"].Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

G2L["2"].InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = G2L["2"].Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		update(input)
	end
end)

return G2L["1"], require;
