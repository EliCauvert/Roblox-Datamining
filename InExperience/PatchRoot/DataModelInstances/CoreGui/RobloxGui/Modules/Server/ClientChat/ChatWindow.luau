-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.3ms ]]

local Module = {}
local Players = game:GetService("Players")
local _ = game:GetService("Chat")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local Parent = script.Parent
local ChatChannelModule = require(Parent:WaitForChild("ChatChannel"))
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local CurveUtilModule = require(Parent:WaitForChild("CurveUtil"))
local Module1 = {}
Module1.__index = Module1

function getClassicChatEnabled()
	-- upvalues: ChatSettingsModule (copy), Players (copy)
	return if ChatSettingsModule.ClassicChatEnabled == nil then Players.ClassicChat else ChatSettingsModule.ClassicChatEnabled
end

function getBubbleChatEnabled()
	-- upvalues: ChatSettingsModule (copy), Players (copy)
	return if ChatSettingsModule.BubbleChatEnabled == nil then Players.BubbleChat else ChatSettingsModule.BubbleChatEnabled
end

function bubbleChatOnly()
	return not getClassicChatEnabled() and getBubbleChatEnabled()
end

function mergeProps(List, p1)
	if not List or not p1 then return end
	for i, Value in pairs(List) do
		if p1[i] ~= nil then
			p1[i] = Value
		end
	end
end

function Module1.CreateGuiObjects(p2, Parent)
	-- upvalues: Chat (copy), ChatSettingsModule (copy), PlayerGui (copy)
	local InvokeChatResult = nil
	pcall(function()
		-- upvalues: InvokeChatResult (ref), Chat (upval)
		InvokeChatResult = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnCreatingChatWindow, nil)
	end)
	mergeProps(InvokeChatResult, ChatSettingsModule)
	local Frame = Instance.new("Frame")
	Frame.BackgroundTransparency = 1
	Frame.Active = ChatSettingsModule.WindowDraggable
	Frame.Parent = Parent
	Frame.AutoLocalize = false
	local ChatBarParentFrame = Instance.new("Frame")
	ChatBarParentFrame.Selectable = false
	ChatBarParentFrame.Name = "ChatBarParentFrame"
	ChatBarParentFrame.BackgroundTransparency = 1
	ChatBarParentFrame.Parent = Frame
	local ChannelsBarParentFrame = Instance.new("Frame")
	ChannelsBarParentFrame.Selectable = false
	ChannelsBarParentFrame.Name = "ChannelsBarParentFrame"
	ChannelsBarParentFrame.BackgroundTransparency = 1
	ChannelsBarParentFrame.Position = UDim2.new(0, 0, 0, 0)
	ChannelsBarParentFrame.Parent = Frame
	local ChatChannelParentFrame = Instance.new("Frame")
	ChatChannelParentFrame.Selectable = false
	ChatChannelParentFrame.Name = "ChatChannelParentFrame"
	ChatChannelParentFrame.BackgroundTransparency = 1
	ChatChannelParentFrame.BackgroundColor3 = ChatSettingsModule.BackGroundColor
	ChatChannelParentFrame.BackgroundTransparency = 0.6
	ChatChannelParentFrame.BorderSizePixel = 0
	ChatChannelParentFrame.Parent = Frame
	local ImageButton = Instance.new("ImageButton")
	ImageButton.Selectable = false
	ImageButton.Image = ""
	ImageButton.BackgroundTransparency = 0.6
	ImageButton.BorderSizePixel = 0
	ImageButton.Visible = false
	ImageButton.BackgroundColor3 = ChatSettingsModule.BackGroundColor
	ImageButton.Active = true
	
	if bubbleChatOnly() then
		ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 0, 0)
	else
		ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 1, -ImageButton.AbsoluteSize.Y)
	end
	ImageButton.Parent = Frame
	local Image = Instance.new("ImageLabel")
	Image.Selectable = false
	Image.Size = UDim2.new(0.8, 0, 0.8, 0)
	Image.Position = UDim2.new(0.2, 0, 0.2, 0)
	Image.BackgroundTransparency = 1
	Image.Image = "rbxassetid://261880743"
	Image.Parent = ImageButton
	
	local function GetScreenGuiParent()
		-- upvalues: Frame (copy)
		local Parent = Frame
		while Parent and not Parent:IsA("ScreenGui") do
			Parent = Parent.Parent
		end
		return Parent
	end
	
	local A = 3
	local Frame1 = Frame
	while Frame1 and not Frame1:IsA("ScreenGui") do
		Frame1 = Frame1.Parent
	end
	if Frame1.AbsoluteSize.X <= 640 then
		A = 1
	elseif Frame1.AbsoluteSize.X <= 1024 then
		A = 2
	end
	local Flag = false
	
	local function doCheckSizeBounds()
		-- upvalues: Flag (ref), Frame (copy), PlayerGui (upval), ChatSettingsModule (upval), ChannelsBarParentFrame (copy), ChatBarParentFrame (copy)
		if Flag then return end
		Flag = true
		
		if not Frame:IsDescendantOf(PlayerGui) then return end
		local Frame1 = Frame
		while Frame1 and not Frame1:IsA("ScreenGui") do
			Frame1 = Frame1.Parent
		end
		local MinimumWindowSize = ChatSettingsModule.MinimumWindowSize
		local MaximumWindowSize = ChatSettingsModule.MaximumWindowSize
		local NewScale = MinimumWindowSize.X.Scale * Frame1.AbsoluteSize.X + MinimumWindowSize.X.Offset
		local Largest = math.max(MinimumWindowSize.Y.Scale * Frame1.AbsoluteSize.Y + MinimumWindowSize.Y.Offset, ChannelsBarParentFrame.AbsoluteSize.Y + ChatBarParentFrame.AbsoluteSize.Y)
		local NewScale1 = MaximumWindowSize.X.Scale * Frame1.AbsoluteSize.X + MaximumWindowSize.X.Offset
		local NewScale2 = MaximumWindowSize.Y.Scale * Frame1.AbsoluteSize.Y + MaximumWindowSize.Y.Offset
		local X = Frame.AbsoluteSize.X
		local Y: number = Frame.AbsoluteSize.Y
		
		if X < NewScale then
			Frame.Size += UDim2.new(0, NewScale - X, 0, 0)
		elseif NewScale1 < X then
			Frame.Size += UDim2.new(0, NewScale1 - X, 0, 0)
		end
		if Y < Largest then
			Frame.Size += UDim2.new(0, 0, 0, Largest - Y)
		elseif NewScale2 < Y then
			Frame.Size += UDim2.new(0, 0, 0, NewScale2 - Y)
		end
		Frame.Size = UDim2.new(Frame.AbsoluteSize.X / Frame1.AbsoluteSize.X, 0, Frame.AbsoluteSize.Y / Frame1.AbsoluteSize.Y, 0)
		Flag = false
	end
	
	Frame.Changed:connect(function(Property)
		-- upvalues: doCheckSizeBounds (copy)
		if Property == "AbsoluteSize" then
			doCheckSizeBounds()
		end
	end)
	ImageButton.DragBegin:connect(function(_)
		-- upvalues: Frame (copy)
		Frame.Draggable = false
	end)
	
	local function UpdatePositionFromDrag(AbsolutePosition)
		-- upvalues: ChatSettingsModule (upval), Frame (copy), ImageButton (copy)
		if ChatSettingsModule.WindowDraggable == false and ChatSettingsModule.WindowResizable == false then return end
		local NewAbsolutePosition = AbsolutePosition - Frame.AbsolutePosition + ImageButton.AbsoluteSize
		Frame.Size = UDim2.new(0, NewAbsolutePosition.X, 0, NewAbsolutePosition.Y)
		
		if bubbleChatOnly() then
			ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 0, 0)
		else
			ImageButton.Position = UDim2.new(1, -ImageButton.AbsoluteSize.X, 1, -ImageButton.AbsoluteSize.Y)
		end
	end
	
	ImageButton.DragStopped:connect(function(_, _)
		-- upvalues: Frame (copy), ChatSettingsModule (upval)
		Frame.Draggable = ChatSettingsModule.WindowDraggable
	end)
	local Flag1 = false
	ImageButton.Changed:connect(function(Property)
		-- upvalues: Frame (copy), Flag1 (ref), UpdatePositionFromDrag (copy), ImageButton (copy)
		if Property == "AbsolutePosition" and not Frame.Draggable then
			if Flag1 then return end
			Flag1 = true
			UpdatePositionFromDrag(ImageButton.AbsolutePosition)
			Flag1 = false
		end
	end)
	
	local function CalculateChannelsBarPixelSize(p3): number --[[ Line: 236 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: A (ref), ChatSettingsModule (upval)
		return math.max(32, (if A == 1 then p3 or ChatSettingsModule.ChatChannelsTabTextSizePhone else p3 or ChatSettingsModule.ChatChannelsTabTextSize) + 8) + 2
	end
	
	local function CalculateChatBarPixelSize(p3): number --[[ Line: 249 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: A (ref), ChatSettingsModule (upval)
		return (if A == 1 then p3 or ChatSettingsModule.ChatBarTextSizePhone else p3 or ChatSettingsModule.ChatBarTextSize) + 14 + 10
	end
	
	if bubbleChatOnly() then
		ChatBarParentFrame.Position = UDim2.new(0, 0, 0, 0)
		ChannelsBarParentFrame.Visible = false
		ChannelsBarParentFrame.Active = false
		ChatChannelParentFrame.Visible = false
		ChatChannelParentFrame.Active = false
		local Frame2 = Frame
		while Frame2 and not Frame2:IsA("ScreenGui") do
			Frame2 = Frame2.Parent
		end
		local Scale = nil
		local Offset = nil
		if A == 1 then
			Scale = ChatSettingsModule.DefaultWindowSizePhone.X.Scale
			Offset = ChatSettingsModule.DefaultWindowSizePhone.X.Offset
		elseif A == 2 then
			Scale = ChatSettingsModule.DefaultWindowSizeTablet.X.Scale
			Offset = ChatSettingsModule.DefaultWindowSizeTablet.X.Offset
		else
			Scale = ChatSettingsModule.DefaultWindowSizeDesktop.X.Scale
			Offset = ChatSettingsModule.DefaultWindowSizeDesktop.X.Offset
		end
		local v1 = nil
		Frame.Size = UDim2.new(Scale, Offset, 0, CalculateChatBarPixelSize(v1))
		Frame.Position = ChatSettingsModule.DefaultWindowPosition
	else
		local Frame3 = Frame
		while Frame3 and not Frame3:IsA("ScreenGui") do
			Frame3 = Frame3.Parent
		end
		if A == 1 then
			Frame.Size = ChatSettingsModule.DefaultWindowSizePhone
		elseif A == 2 then
			Frame.Size = ChatSettingsModule.DefaultWindowSizeTablet
		else
			Frame.Size = ChatSettingsModule.DefaultWindowSizeDesktop
		end
		Frame.Position = ChatSettingsModule.DefaultWindowPosition
	end
	if A == 1 then
		ChatSettingsModule.ChatWindowTextSize = ChatSettingsModule.ChatWindowTextSizePhone
		ChatSettingsModule.ChatChannelsTabTextSize = ChatSettingsModule.ChatChannelsTabTextSizePhone
		ChatSettingsModule.ChatBarTextSize = ChatSettingsModule.ChatBarTextSizePhone
	end
	local function UpdateDraggable(Active) --[[ Line: 318 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Frame (copy)
		Frame.Active = Active
		Frame.Draggable = Active
	end
	
	local function UpdateResizable(WindowResizable)
		-- upvalues: ImageButton (copy), ChatBarParentFrame (copy)
		ImageButton.Visible = WindowResizable
		ImageButton.Draggable = WindowResizable
		local Offset = ChatBarParentFrame.Size.Y.Offset
		
		if WindowResizable then
			ChatBarParentFrame.Size = UDim2.new(1, -Offset - 2, 0, Offset)
			
			if not bubbleChatOnly() then
				ChatBarParentFrame.Position = UDim2.new(0, 0, 1, -Offset)
			end
		else
			ChatBarParentFrame.Size = UDim2.new(1, 0, 0, Offset)
			
			if not bubbleChatOnly() then
				ChatBarParentFrame.Position = UDim2.new(0, 0, 1, -Offset)
			end
		end
	end
	
	local function UpdateChatChannelParentFrameSize()
		-- upvalues: A (ref), ChatSettingsModule (upval), ChatChannelParentFrame (copy), CalculateChannelsBarPixelSize (copy), CalculateChatBarPixelSize (copy)
		local v2 = nil
		local ChannelsBarPixelSize: number = CalculateChannelsBarPixelSize(v2)
		local v3 = nil
		local ChatBarPixelSize: number = CalculateChatBarPixelSize(v3)
		
		if ChatSettingsModule.ShowChannelsBar then
			ChatChannelParentFrame.Size = UDim2.new(1, 0, 1, -(ChannelsBarPixelSize + ChatBarPixelSize + 2 + 2))
			ChatChannelParentFrame.Position = UDim2.new(0, 0, 0, ChannelsBarPixelSize + 2)
		else
			ChatChannelParentFrame.Size = UDim2.new(1, 0, 1, -(ChatBarPixelSize + 2 + 2))
			ChatChannelParentFrame.Position = UDim2.new(0, 0, 0, 2)
		end
	end
	
	local function UpdateChatChannelsTabTextSize(Active) --[[ Line: 357 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: A (ref), ChatSettingsModule (upval), ChannelsBarParentFrame (copy), UpdateChatChannelParentFrameSize (copy), CalculateChannelsBarPixelSize (copy)
		ChannelsBarParentFrame.Size = UDim2.new(1, 0, 0, CalculateChannelsBarPixelSize(Active))
		UpdateChatChannelParentFrameSize()
	end
	
	local function UpdateChatBarTextSize(Active)
		-- upvalues: A (ref), ChatSettingsModule (upval), ChatBarParentFrame (copy), ImageButton (copy), UpdateChatChannelParentFrameSize (copy), UpdateResizable (copy), CalculateChatBarPixelSize (copy)
		local ChatBarPixelSize: number = CalculateChatBarPixelSize(Active)
		ChatBarParentFrame.Size = UDim2.new(1, 0, 0, ChatBarPixelSize)
		
		if not bubbleChatOnly() then
			ChatBarParentFrame.Position = UDim2.new(0, 0, 1, -ChatBarPixelSize)
		end
		ImageButton.Size = UDim2.new(0, ChatBarPixelSize, 0, ChatBarPixelSize)
		ImageButton.Position = UDim2.new(1, -ChatBarPixelSize, 1, -ChatBarPixelSize)
		UpdateChatChannelParentFrameSize()
		UpdateResizable(ChatSettingsModule.WindowResizable)
	end
	
	local function UpdateShowChannelsBar(Visible) --[[ Line: 379 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ChannelsBarParentFrame (copy), UpdateChatChannelParentFrameSize (copy)
		ChannelsBarParentFrame.Visible = Visible
		UpdateChatChannelParentFrameSize()
	end
	
	local ChatChannelsTabTextSize = ChatSettingsModule.ChatChannelsTabTextSize
	UpdateChatChannelsTabTextSize(ChatChannelsTabTextSize)
	UpdateChatBarTextSize(ChatSettingsModule.ChatBarTextSize)
	UpdateDraggable(ChatSettingsModule.WindowDraggable)
	UpdateResizable(ChatSettingsModule.WindowResizable)
	UpdateShowChannelsBar(ChatSettingsModule.ShowChannelsBar)
	ChatSettingsModule.SettingsChanged:connect(function(p3, Active)
		-- upvalues: Frame (copy), UpdateResizable (copy), A (ref), ChatSettingsModule (upval), ChannelsBarParentFrame (copy), UpdateChatChannelParentFrameSize (copy), UpdateChatBarTextSize (copy), UpdateDraggable (copy), UpdateShowChannelsBar (copy), CalculateChannelsBarPixelSize (copy), UpdateChatChannelsTabTextSize (copy)
		if p3 == "WindowDraggable" then
			UpdateDraggable(Active)
			
			return
		end
		if p3 == "WindowResizable" then
			UpdateResizable(Active)
			
			return
		end
		if p3 == "ChatChannelsTabTextSize" then
			UpdateChatChannelsTabTextSize(Active)
			
			return
		end
		if p3 == "ChatBarTextSize" then
			UpdateChatBarTextSize(Active)
			
			return
		end
		if p3 == "ShowChannelsBar" then
			UpdateShowChannelsBar(Active)
		end
	end)
	p2.GuiObject = Frame
	p2.GuiObjects.BaseFrame = Frame
	p2.GuiObjects.ChatBarParentFrame = ChatBarParentFrame
	p2.GuiObjects.ChannelsBarParentFrame = ChannelsBarParentFrame
	p2.GuiObjects.ChatChannelParentFrame = ChatChannelParentFrame
	p2.GuiObjects.ChatResizerFrame = ImageButton
	p2.GuiObjects.ResizeIcon = Image
	p2:AnimGuiObjects()
end

function Module1.GetChatBar(p3)
	return p3.ChatBar
end

function Module1.RegisterChatBar(p3, ChatBar)
	p3.ChatBar = ChatBar
	p3.ChatBar:CreateGuiObjects(p3.GuiObjects.ChatBarParentFrame)
end

function Module1.RegisterChannelsBar(p3, ChannelsBar)
	p3.ChannelsBar = ChannelsBar
	p3.ChannelsBar:CreateGuiObjects(p3.GuiObjects.ChannelsBarParentFrame)
end

function Module1.RegisterMessageLogDisplay(p3, MessageLogDisplay)
	p3.MessageLogDisplay = MessageLogDisplay
	p3.MessageLogDisplay.GuiObject.Parent = p3.GuiObjects.ChatChannelParentFrame
end

function Module1.AddChannel(p3, Text: string)
	-- upvalues: ChatChannelModule (copy)
	if p3:GetChannel(Text) then
		error("Channel '" .. Text .. "' already exists!")
		
		return
	end
	local NewChatChannel = ChatChannelModule.new(Text, p3.MessageLogDisplay)
	p3.Channels[Text:lower()] = NewChatChannel
	NewChatChannel:SetActive(false)
	local AddChannelTabResult = p3.ChannelsBar:AddChannelTab(Text)
	AddChannelTabResult.NameTag.MouseButton1Click:connect(function()
		-- upvalues: p3 (copy), Text (copy)
		p3:SwitchCurrentChannel(Text)
	end)
	NewChatChannel:RegisterChannelTab(AddChannelTabResult)
	
	return NewChatChannel
end

function Module1.GetFirstChannel(p3)
	for _, Channel in pairs(p3.Channels) do
		return Channel
	end
	return nil
end

function Module1.RemoveChannel(p4, Text: string)
	-- upvalues: ChatSettingsModule (copy)
	if not p4:GetChannel(Text) then
		error("Channel '" .. Text .. "' does not exist!")
	end
	local Lowered = Text:lower()
	local Flag = false
	
	if p4.Channels[Lowered] == p4:GetCurrentChannel() then
		Flag = true
		p4:SwitchCurrentChannel(nil)
	end
	p4.Channels[Lowered]:Destroy()
	p4.Channels[Lowered] = nil
	p4.ChannelsBar:RemoveChannelTab(Text)
	
	if Flag then
		local HasChannel = p4:GetChannel(ChatSettingsModule.GeneralChannelName) ~= nil
		local IsLoweredMatch = Lowered == ChatSettingsModule.GeneralChannelName:lower()
		local Name = nil
		
		if HasChannel and not IsLoweredMatch then
			Name = ChatSettingsModule.GeneralChannelName
		else
			local FirstChannel = p4:GetFirstChannel()
			Name = FirstChannel and FirstChannel.Name or nil
		end
		p4:SwitchCurrentChannel(Name)
	end
	if not ChatSettingsModule.ShowChannelsBar and p4.ChatBar.TargetChannel == Text then
		p4.ChatBar:SetChannelTarget(ChatSettingsModule.GeneralChannelName)
	end
end

function Module1.GetChannel(p4, GeneralChannelName: string)
	return GeneralChannelName and p4.Channels[GeneralChannelName:lower()] or nil
end

function Module1.GetTargetMessageChannel(p4)
	-- upvalues: ChatSettingsModule (copy)
	if ChatSettingsModule.ShowChannelsBar then
		local CurrentChannel = p4:GetCurrentChannel()
		
		return CurrentChannel and CurrentChannel.Name
	else
		return p4.ChatBar.TargetChannel
	end
end

function Module1.GetCurrentChannel(p4)
	return p4.CurrentChannel
end

function Module1.SwitchCurrentChannel(p4, Name)
	-- upvalues: ChatSettingsModule (copy)
	if not ChatSettingsModule.ShowChannelsBar then
		local Channel = p4:GetChannel(Name)
		
		if Channel then
			p4.ChatBar:SetChannelTarget(Channel.Name)
		end
		Name = ChatSettingsModule.GeneralChannelName
	end
	local CurrentChannel = p4:GetCurrentChannel()
	local Channel1 = p4:GetChannel(Name)
	
	if Channel1 == nil then
		error(string.format("Channel '%s' does not exist.", Name))
	end
	if Channel1 ~= CurrentChannel then
		if CurrentChannel then
			CurrentChannel:SetActive(false)
			p4.ChannelsBar:GetChannelTab(CurrentChannel.Name):SetActive(false)
		end
		if Channel1 then
			Channel1:SetActive(true)
			p4.ChannelsBar:GetChannelTab(Channel1.Name):SetActive(true)
		end
		p4.CurrentChannel = Channel1
	end
end

function Module1.UpdateFrameVisibility(p4)
	p4.GuiObject.Visible = p4.Visible and p4.CoreGuiEnabled
end

function Module1.GetVisible(p4)
	return p4.Visible
end

function Module1.SetVisible(p4, Visible)
	p4.Visible = Visible
	p4:UpdateFrameVisibility()
end

function Module1.GetCoreGuiEnabled(p4)
	return p4.CoreGuiEnabled
end

function Module1.SetCoreGuiEnabled(p4, CoreGuiEnabled)
	p4.CoreGuiEnabled = CoreGuiEnabled
	p4:UpdateFrameVisibility()
end

function Module1.EnableResizable(p4)
	p4.GuiObjects.ChatResizerFrame.Active = true
end

function Module1.DisableResizable(p4)
	p4.GuiObjects.ChatResizerFrame.Active = false
end

function Module1.FadeOutBackground(p4, p5)
	-- upvalues: CurveUtilModule (copy)
	p4.ChannelsBar:FadeOutBackground(p5)
	p4.MessageLogDisplay:FadeOutBackground(p5)
	p4.ChatBar:FadeOutBackground(p5)
	p4.AnimParams.Background_TargetTransparency = 1
	p4.AnimParams.Background_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p5)
end

function Module1.FadeInBackground(p4, p5)
	-- upvalues: CurveUtilModule (copy)
	p4.ChannelsBar:FadeInBackground(p5)
	p4.MessageLogDisplay:FadeInBackground(p5)
	p4.ChatBar:FadeInBackground(p5)
	p4.AnimParams.Background_TargetTransparency = 0.6
	p4.AnimParams.Background_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(p5)
end

function Module1.FadeOutText(p4, p5)
	p4.MessageLogDisplay:FadeOutText(p5)
	p4.ChannelsBar:FadeOutText(p5)
end

function Module1.FadeInText(p4, p5)
	p4.MessageLogDisplay:FadeInText(p5)
	p4.ChannelsBar:FadeInText(p5)
end

function Module1.AnimGuiObjects(p4)
	p4.GuiObjects.ChatChannelParentFrame.BackgroundTransparency = p4.AnimParams.Background_CurrentTransparency
	p4.GuiObjects.ChatResizerFrame.BackgroundTransparency = p4.AnimParams.Background_CurrentTransparency
	p4.GuiObjects.ResizeIcon.ImageTransparency = p4.AnimParams.Background_CurrentTransparency
end

function Module1.InitializeAnimParams(p4)
	-- upvalues: CurveUtilModule (copy)
	p4.AnimParams.Background_TargetTransparency = 0.6
	p4.AnimParams.Background_CurrentTransparency = 0.6
	p4.AnimParams.Background_NormalizedExptValue = CurveUtilModule:NormalizedDefaultExptValueInSeconds(0)
end

function Module1.Update(p4, p5)
	-- upvalues: CurveUtilModule (copy)
	p4.ChatBar:Update(p5)
	p4.ChannelsBar:Update(p5)
	p4.MessageLogDisplay:Update(p5)
	p4.AnimParams.Background_CurrentTransparency = CurveUtilModule:Expt(p4.AnimParams.Background_CurrentTransparency, p4.AnimParams.Background_TargetTransparency, p4.AnimParams.Background_NormalizedExptValue, p5)
	p4:AnimGuiObjects()
end

function Module.new()
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	Meta.GuiObject = nil
	Meta.GuiObjects = {}
	Meta.ChatBar = nil
	Meta.ChannelsBar = nil
	Meta.MessageLogDisplay = nil
	Meta.Channels = {}
	Meta.CurrentChannel = nil
	Meta.Visible = true
	Meta.CoreGuiEnabled = true
	Meta.AnimParams = {}
	Meta:InitializeAnimParams()
	
	return Meta
end

return Module