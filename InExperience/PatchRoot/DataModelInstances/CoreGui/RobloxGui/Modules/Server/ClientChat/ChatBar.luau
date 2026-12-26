-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.1ms ]]

local Module = {}
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players.PlayerAdded:wait()
	LocalPlayer = Players.LocalPlayer
end
local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local CurveUtilModule = require(Parent:WaitForChild("CurveUtil"))
local WhisperModule = require(ClientChatModules:WaitForChild("CommandModules"):WaitForChild("Whisper"))
local _ = require(Parent:WaitForChild("MessageSender"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {
		Get = function(_, _, p1)
			return p1
		end
	}
end
local Module1 = {}
Module1.__index = Module1

function Module1.CreateGuiObjects(p1, ChatBarParentFrame)
	-- upvalues: ChatSettingsModule (copy)
	p1.ChatBarParentFrame = ChatBarParentFrame
	local Frame = Instance.new("Frame")
	Frame.Selectable = false
	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundTransparency = 0.6
	Frame.BorderSizePixel = 0
	Frame.BackgroundColor3 = ChatSettingsModule.ChatBarBackGroundColor
	Frame.Parent = ChatBarParentFrame
	local BoxFrame = Instance.new("Frame")
	BoxFrame.Selectable = false
	BoxFrame.Name = "BoxFrame"
	BoxFrame.BackgroundTransparency = 0.6
	BoxFrame.BorderSizePixel = 0
	BoxFrame.BackgroundColor3 = ChatSettingsModule.ChatBarBoxColor
	BoxFrame.Size = UDim2.new(1, -14, 1, -14)
	BoxFrame.Position = UDim2.new(0, 7, 0, 7)
	BoxFrame.Parent = Frame
	local Frame1 = Instance.new("Frame")
	Frame1.BackgroundTransparency = 1
	Frame1.Size = UDim2.new(1, -10, 1, -10)
	Frame1.Position = UDim2.new(0, 5, 0, 5)
	Frame1.Parent = BoxFrame
	local ChatBar = Instance.new("TextBox")
	ChatBar.Selectable = ChatSettingsModule.GamepadNavigationEnabled
	ChatBar.Name = "ChatBar"
	ChatBar.BackgroundTransparency = 1
	ChatBar.Size = UDim2.new(1, 0, 1, 0)
	ChatBar.Position = UDim2.new(0, 0, 0, 0)
	ChatBar.TextSize = ChatSettingsModule.ChatBarTextSize
	ChatBar.Font = ChatSettingsModule.ChatBarFont
	ChatBar.TextColor3 = ChatSettingsModule.ChatBarTextColor
	ChatBar.TextTransparency = 0.4
	ChatBar.TextStrokeTransparency = 1
	ChatBar.ClearTextOnFocus = false
	ChatBar.TextXAlignment = Enum.TextXAlignment.Left
	ChatBar.TextYAlignment = Enum.TextYAlignment.Top
	ChatBar.TextWrapped = true
	ChatBar.Text = ""
	ChatBar.Parent = Frame1
	local MessageMode = Instance.new("TextButton")
	MessageMode.Selectable = false
	MessageMode.Name = "MessageMode"
	MessageMode.BackgroundTransparency = 1
	MessageMode.Position = UDim2.new(0, 0, 0, 0)
	MessageMode.TextSize = ChatSettingsModule.ChatBarTextSize
	MessageMode.Font = ChatSettingsModule.ChatBarFont
	MessageMode.TextXAlignment = Enum.TextXAlignment.Left
	MessageMode.TextWrapped = true
	MessageMode.Text = ""
	MessageMode.Size = UDim2.new(0, 0, 0, 0)
	MessageMode.TextYAlignment = Enum.TextYAlignment.Center
	MessageMode.TextColor3 = p1:GetDefaultChannelNameColor()
	MessageMode.Visible = true
	MessageMode.Parent = Frame1
	local Label = Instance.new("TextLabel")
	Label.Selectable = false
	Label.TextWrapped = true
	Label.BackgroundTransparency = 1
	Label.Size = ChatBar.Size
	Label.Position = ChatBar.Position
	Label.TextSize = ChatBar.TextSize
	Label.Font = ChatBar.Font
	Label.TextColor3 = ChatBar.TextColor3
	Label.TextTransparency = ChatBar.TextTransparency
	Label.TextStrokeTransparency = ChatBar.TextStrokeTransparency
	Label.TextXAlignment = ChatBar.TextXAlignment
	Label.TextYAlignment = ChatBar.TextYAlignment
	Label.Text = "..."
	Label.Parent = Frame1
	p1.GuiObject = Frame
	p1.TextBox = ChatBar
	p1.TextLabel = Label
	p1.GuiObjects.BaseFrame = Frame
	p1.GuiObjects.TextBoxFrame = BoxFrame
	p1.GuiObjects.TextBox = ChatBar
	p1.GuiObjects.TextLabel = Label
	p1.GuiObjects.MessageModeTextButton = MessageMode
	p1:AnimGuiObjects()
	p1:SetUpTextBoxEvents(ChatBar, Label, MessageMode)
	
	if p1.UserHasChatOff then
		p1:DoLockChatBar()
	end
	p1.eGuiObjectsChanged:Fire()
end

function Module1.DoLockChatBar(p1)
	-- upvalues: LocalPlayer (ref), ChatLocalizationModule (ref)
	if p1.TextLabel then
		if LocalPlayer.UserId > 0 then
			p1.TextLabel.Text = ChatLocalizationModule:Get("GameChat_ChatMessageValidator_SettingsError", "To chat in game, turn on chat in your Privacy Settings.")
		else
			p1.TextLabel.Text = ChatLocalizationModule:Get("GameChat_SwallowGuestChat_Message", "Sign up to chat in game.")
		end
		p1:CalculateSize()
	end
	if p1.TextBox then
		p1.TextBox.Active = false
		p1.TextBox.Focused:connect(function()
			-- upvalues: p1 (copy)
			p1.TextBox:ReleaseFocus()
		end)
	end
end

function Module1.SetUpTextBoxEvents(TextBox, TextBox1, Label, Button)
	-- upvalues: UserInputService (copy), ChatSettingsModule (copy)
	for i, TextBoxConnection in pairs(TextBox.TextBoxConnections) do
		TextBoxConnection:disconnect()
		TextBox.TextBoxConnections[i] = nil
	end
	TextBox.TextBoxConnections.UserInputBegan = UserInputService.InputBegan:connect(function(Input, _)
		-- upvalues: TextBox (copy), TextBox1 (copy), ChatSettingsModule (upval)
		if Input.KeyCode == Enum.KeyCode.Backspace and TextBox:IsFocused() and TextBox1.Text == "" then
			TextBox:SetChannelTarget(ChatSettingsModule.GeneralChannelName)
		end
	end)
	TextBox.TextBoxConnections.TextBoxChanged = TextBox1.Changed:connect(function(p1)
		-- upvalues: TextBox (copy), TextBox1 (copy), ChatSettingsModule (upval)
		if p1 == "AbsoluteSize" then
			TextBox:CalculateSize()
			
			return
		end
		if p1 ~= "Text" then return end
		TextBox:CalculateSize()
		
		if ChatSettingsModule.MaximumMessageLength < utf8.len(utf8.nfcnormalize(TextBox1.Text)) then
			TextBox1.Text = TextBox.PreviousText
		else
			TextBox.PreviousText = TextBox1.Text
		end
		if TextBox.InCustomState then
			TextBox.CustomState:TextUpdated()
		else
			local ProcessInProgressChatMessageResult = TextBox.CommandProcessor:ProcessInProgressChatMessage(TextBox1.Text, TextBox.ChatWindow, TextBox)
			
			if ProcessInProgressChatMessageResult then
				TextBox.InCustomState = true
				TextBox.CustomState = ProcessInProgressChatMessageResult
			end
		end
	end)
	
	local function UpdateOnFocusStatusChanged(p1)
		-- upvalues: TextBox1 (copy), Label (copy)
		if p1 or TextBox1.Text ~= "" then
			Label.Visible = false
		else
			Label.Visible = true
		end
	end
	
	TextBox.TextBoxConnections.MessageModeClick = Button.MouseButton1Click:connect(function()
		-- upvalues: Button (copy), TextBox (copy), ChatSettingsModule (upval)
		if Button.Text ~= "" then
			TextBox:SetChannelTarget(ChatSettingsModule.GeneralChannelName)
		end
	end)
	TextBox.TextBoxConnections.TextBoxFocused = TextBox1.Focused:connect(function()
		-- upvalues: TextBox (copy), Label (copy)
		if not TextBox.UserHasChatOff then
			TextBox:CalculateSize()
			Label.Visible = false
		end
	end)
	TextBox.TextBoxConnections.TextBoxFocusLost = TextBox1.FocusLost:connect(function(_, CauseInput)
		-- upvalues: TextBox (copy), TextBox1 (copy), Label (copy)
		TextBox:CalculateSize()
		
		if CauseInput and CauseInput.KeyCode == Enum.KeyCode.Escape then
			TextBox1.Text = ""
		end
		if TextBox1.Text == "" then
			Label.Visible = true
		else
			Label.Visible = false
		end
	end)
end

function Module1.GetTextBox(p1)
	return p1.TextBox
end

function Module1.GetMessageModeTextButton(p1)
	return p1.GuiObjects.MessageModeTextButton
end

function Module1.GetMessageModeTextLabel(p1)
	return p1:GetMessageModeTextButton()
end

function Module1.IsFocused(p1)
	if p1.UserHasChatOff then
		return false
	else
		return p1:GetTextBox():IsFocused()
	end
end

function Module1.GetVisible(p1)
	return p1.GuiObject.Visible
end

function Module1.CaptureFocus(p1)
	if not p1.UserHasChatOff then
		p1:GetTextBox():CaptureFocus()
	end
end

function Module1.ReleaseFocus(p1, Submitted)
	p1:GetTextBox():ReleaseFocus(Submitted)
end

function Module1.ResetText(p1)
	p1:GetTextBox().Text = ""
end

function Module1.SetText(p1, Text)
	p1:GetTextBox().Text = Text
end

function Module1.GetEnabled(p1)
	return p1.GuiObject.Visible
end

function Module1.SetEnabled(p1, Visible)
	if p1.UserHasChatOff then
		p1.GuiObject.Visible = true
	else
		p1.GuiObject.Visible = Visible
	end
end

function Module1.SetTextLabelText(p1, Text)
	if not p1.UserHasChatOff then
		p1.TextLabel.Text = Text
	end
end

function Module1.SetTextBoxText(p1, Text)
	p1.TextBox.Text = Text
end

function Module1.GetTextBoxText(p1)
	return p1.TextBox.Text
end

function Module1.ResetSize(p1)
	p1.TargetYSize = 0
	p1:TweenToTargetYSize()
end

local function measureSize(Frame)
	-- upvalues: TextService (copy)
	return TextService:GetTextSize(Frame.Text, Frame.TextSize, Frame.Font, Vector2.new(Frame.AbsoluteSize.X, 10000))
end

function Module1.CalculateSize(TextBox)
	-- upvalues: TextService (copy)
	if TextBox.CalculatingSizeLock then return end
	TextBox.CalculatingSizeLock = true
	local TextSize = nil
	local Y = nil
	
	if TextBox:IsFocused() or TextBox.TextBox.Text ~= "" then
		TextSize = TextBox.TextBox.TextSize
		local TextBox1 = TextBox.TextBox
		Y = TextService:GetTextSize(TextBox1.Text, TextBox1.TextSize, TextBox1.Font, Vector2.new(TextBox1.AbsoluteSize.X, 10000)).Y
	else
		TextSize = TextBox.TextLabel.TextSize
		local TextLabel = TextBox.TextLabel
		Y = TextService:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(TextLabel.AbsoluteSize.X, 10000)).Y
	end
	local YDelta = Y - TextSize
	
	if TextBox.TargetYSize ~= YDelta then
		TextBox.TargetYSize = YDelta
		TextBox:TweenToTargetYSize()
	end
	TextBox.CalculatingSizeLock = false
end

function Module1.TweenToTargetYSize(p1)
	local _UDim2 = UDim2.new(1, 0, 1, p1.TargetYSize)
	local Size = p1.GuiObject.Size
	local Y = p1.GuiObject.AbsoluteSize.Y
	p1.GuiObject.Size = _UDim2
	local Y1 = p1.GuiObject.AbsoluteSize.Y
	p1.GuiObject.Size = Size
	local Smallest = math.min(1, math.abs(Y1 - Y) * (1 / p1.TweenPixelsPerSecond))
	
	if not pcall(function()
		-- upvalues: p1 (copy), _UDim2 (copy), Smallest (copy)
		p1.GuiObject:TweenSize(_UDim2, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, Smallest, true)
	end) then
		p1.GuiObject.Size = _UDim2
	end
end

function Module1.SetTextSize(p1, TextSize)
	if not p1:IsInCustomState() then
		if p1.TextBox then
			p1.TextBox.TextSize = TextSize
		end
		if p1.TextLabel then
			p1.TextLabel.TextSize = TextSize
		end
	end
end

function Module1:GetDefaultChannelNameColor()
	-- upvalues: ChatSettingsModule (copy)
	if ChatSettingsModule.DefaultChannelNameColor then
		return ChatSettingsModule.DefaultChannelNameColor
	else
		return Color3.fromRGB(35, 76, 142)
	end
end

function Module1.SetChannelTarget(p1, GeneralChannelName)
	-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
	local MessageModeTextButton = p1.GuiObjects.MessageModeTextButton
	local TextBox = p1.TextBox
	local TextLabel = p1.TextLabel
	p1.TargetChannel = GeneralChannelName
	
	if not p1:IsInCustomState() then
		if GeneralChannelName == ChatSettingsModule.GeneralChannelName then
			MessageModeTextButton.Text = ""
			MessageModeTextButton.Size = UDim2.new(0, 0, 0, 0)
			TextBox.Size = UDim2.new(1, 0, 1, 0)
			TextBox.Position = UDim2.new(0, 0, 0, 0)
			TextLabel.Size = UDim2.new(1, 0, 1, 0)
			TextLabel.Position = UDim2.new(0, 0, 0, 0)
		else
			MessageModeTextButton.Size = UDim2.new(0, 1000, 1, 0)
			MessageModeTextButton.Text = string.format("[%s] ", if ChatLocalizationModule.tryLocalize then ChatLocalizationModule:tryLocalize(GeneralChannelName) else GeneralChannelName)
			local ChannelNameColor = p1:GetChannelNameColor(GeneralChannelName)
			
			if ChannelNameColor then
				MessageModeTextButton.TextColor3 = ChannelNameColor
			else
				MessageModeTextButton.TextColor3 = p1:GetDefaultChannelNameColor()
			end
			local X = MessageModeTextButton.TextBounds.X
			MessageModeTextButton.Size = UDim2.new(0, X, 1, 0)
			TextBox.Size = UDim2.new(1, -X, 1, 0)
			TextBox.Position = UDim2.new(0, X, 0, 0)
			TextLabel.Size = UDim2.new(1, -X, 1, 0)
			TextLabel.Position = UDim2.new(0, X, 0, 0)
		end
	end
end

function Module1.IsInCustomState(p1)
	return p1.InCustomState
end

function Module1.ResetCustomState(p1)
	-- upvalues: ChatLocalizationModule (ref)
	if p1.InCustomState then
		p1.CustomState:Destroy()
		p1.CustomState = nil
		p1.InCustomState = false
		p1.ChatBarParentFrame:ClearAllChildren()
		p1:CreateGuiObjects(p1.ChatBarParentFrame)
		p1:SetTextLabelText(ChatLocalizationModule:Get("GameChat_ChatMain_ChatBarText", "To chat click here or press \"/\" key"))
	end
end

function Module1.EnterWhisperState(TextBox, Player)
	-- upvalues: WhisperModule (copy), ChatSettingsModule (copy)
	TextBox:ResetCustomState()
	
	if WhisperModule.CustomStateCreator then
		TextBox.CustomState = WhisperModule.CustomStateCreator(Player, TextBox.ChatWindow, TextBox, ChatSettingsModule)
		TextBox.InCustomState = true
	else
		TextBox:SetText("/w " .. (if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name))
	end
	TextBox:CaptureFocus()
end

function Module1.GetCustomMessage(p1)
	if p1.InCustomState then
		return p1.CustomState:GetMessage()
	else
		return nil
	end
end

function Module1.CustomStateProcessCompletedMessage(p1, _)
	if p1.InCustomState then
		return p1.CustomState:ProcessCompletedMessage()
	else
		return false
	end
end

function Module1.FadeOutBackground(p1, p2)
	-- upvalues: CurveUtilModule (copy)
	p1.AnimParams.Background_TargetTransparency = 1
	p1.AnimParams.Background_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p2)
	p1:FadeOutText(p2)
end

function Module1.FadeInBackground(p1, p2)
	-- upvalues: CurveUtilModule (copy)
	p1.AnimParams.Background_TargetTransparency = 0.6
	p1.AnimParams.Background_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p2)
	p1:FadeInText(p2)
end

function Module1.FadeOutText(p1, p2)
	-- upvalues: CurveUtilModule (copy)
	p1.AnimParams.Text_TargetTransparency = 1
	p1.AnimParams.Text_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p2)
end

function Module1.FadeInText(p1, p2)
	-- upvalues: CurveUtilModule (copy)
	p1.AnimParams.Text_TargetTransparency = 0.4
	p1.AnimParams.Text_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p2)
end

function Module1.AnimGuiObjects(p1)
	p1.GuiObject.BackgroundTransparency = p1.AnimParams.Background_CurrentTransparency
	p1.GuiObjects.TextBoxFrame.BackgroundTransparency = p1.AnimParams.Background_CurrentTransparency
	p1.GuiObjects.TextLabel.TextTransparency = p1.AnimParams.Text_CurrentTransparency
	p1.GuiObjects.TextBox.TextTransparency = p1.AnimParams.Text_CurrentTransparency
	p1.GuiObjects.MessageModeTextButton.TextTransparency = p1.AnimParams.Text_CurrentTransparency
end

function Module1.InitializeAnimParams(p1)
	p1.AnimParams.Text_TargetTransparency = 0.4
	p1.AnimParams.Text_CurrentTransparency = 0.4
	p1.AnimParams.Text_NormalizedExptValue = 1
	p1.AnimParams.Background_TargetTransparency = 0.6
	p1.AnimParams.Background_CurrentTransparency = 0.6
	p1.AnimParams.Background_NormalizedExptValue = 1
end

function Module1.Update(p1, p2)
	-- upvalues: CurveUtilModule (copy)
	p1.AnimParams.Text_CurrentTransparency = CurveUtilModule:Expt(p1.AnimParams.Text_CurrentTransparency, p1.AnimParams.Text_TargetTransparency, p1.AnimParams.Text_NormalizedExptValue, p2)
	p1.AnimParams.Background_CurrentTransparency = CurveUtilModule:Expt(p1.AnimParams.Background_CurrentTransparency, p1.AnimParams.Background_TargetTransparency, p1.AnimParams.Background_NormalizedExptValue, p2)
	p1:AnimGuiObjects()
end

function Module1.SetChannelNameColor(p1, p2, TextColor3)
	p1.ChannelNameColors[p2] = TextColor3
	
	if p1.GuiObjects.MessageModeTextButton.Text == p2 then
		p1.GuiObjects.MessageModeTextButton.TextColor3 = TextColor3
	end
end

function Module1.GetChannelNameColor(p1, TargetChannel)
	return p1.ChannelNameColors[TargetChannel]
end

function Module.new(CommandProcessor, ChatWindow)
	-- upvalues: Module1 (copy), ChatSettingsModule (copy), Chat (copy), LocalPlayer (ref), RunService (copy)
	local Meta = setmetatable({}, Module1)
	Meta.GuiObject = nil
	Meta.ChatBarParentFrame = nil
	Meta.TextBox = nil
	Meta.TextLabel = nil
	Meta.GuiObjects = {}
	Meta.eGuiObjectsChanged = Instance.new("BindableEvent")
	Meta.GuiObjectsChanged = Meta.eGuiObjectsChanged.Event
	Meta.TextBoxConnections = {}
	Meta.PreviousText = ""
	Meta.InCustomState = false
	Meta.CustomState = nil
	Meta.TargetChannel = nil
	Meta.CommandProcessor = CommandProcessor
	Meta.ChatWindow = ChatWindow
	Meta.TweenPixelsPerSecond = 500
	Meta.TargetYSize = 0
	Meta.AnimParams = {}
	Meta.CalculatingSizeLock = false
	Meta.ChannelNameColors = {}
	Meta.UserHasChatOff = false
	Meta:InitializeAnimParams()
	ChatSettingsModule.SettingsChanged:connect(function(p1, TextSize)
		-- upvalues: Meta (copy)
		if p1 == "ChatBarTextSize" then
			Meta:SetTextSize(TextSize)
		end
	end)
	coroutine.wrap(function()
		-- upvalues: Chat (upval), LocalPlayer (upval), RunService (upval), Meta (copy)
		local Success, Result = pcall(function()
			-- upvalues: Chat (upval), LocalPlayer (upval)
			return Chat:CanUserChatAsync(LocalPlayer.UserId)
		end)
		
		if Success then
			Success = RunService:IsStudio() or Result
		end
		if Success == false then
			Meta.UserHasChatOff = true
			Meta:DoLockChatBar()
		end
	end)()
	
	return Meta
end

return Module