-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.6ms ]]

local Config = {
	Visible = nil,
	IsCoreGuiEnabled = nil,
	TopbarEnabled = nil,
	VisibilityStateChanged = nil
}
local Enabled = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserHandleFriendJoinNotifierOnClient")
end)

if Success then
	Enabled = Result
end
local Result1_1 = false
local Success1, Result1 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
Result1_1 = Success1 and Result1
local Success2, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserAddBetterConsoleCheckForLegacyChat")
end)
local Result2_1 = Success2 and Result2
local _ = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Chat = game:GetService("Chat")
local StarterGui = game:GetService("StarterGui")
local _ = game:GetService("ContextActionService")
local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local DefaultChatSystemChatEvents1 = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatConstantsModule = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local UtilModule = require(ClientChatModules:WaitForChild("MessageCreatorModules"):WaitForChild("Util"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {
		Get = function(_, _, Formatted)
			return Formatted
		end
	}
end
local ChatTranslationEnabled = nil

if Result1_1 then
	ChatTranslationEnabled = script:FindFirstChild("ChatTranslationEnabled")
	
	if ChatTranslationEnabled == nil then
		local Connection = nil
		Connection = script.ChildAdded:Connect(function(Child)
			-- upvalues: ChatTranslationEnabled (ref), Connection (ref)
			if Child.Name == "ChatTranslationEnabled" then
				ChatTranslationEnabled = Child
				Connection:Disconnect()
			end
		end)
	end
end
local Count = 10
local Config1 = {
	OnNewMessage = "RemoteEvent",
	OnMessageDoneFiltering = "RemoteEvent",
	OnNewSystemMessage = "RemoteEvent",
	OnChannelJoined = "RemoteEvent",
	OnChannelLeft = "RemoteEvent",
	OnMuted = "RemoteEvent",
	OnUnmuted = "RemoteEvent",
	OnMainChannelSet = "RemoteEvent",
	SayMessageRequest = "RemoteEvent",
	GetInitDataRequest = "RemoteFunction"
}
local T = {}
local BindableEvent = Instance.new("BindableEvent")

function TryRemoveChildWithVerifyingIsCorrectType(Object)
	-- upvalues: Config1 (copy), T (copy), Count (ref)
	if Config1[Object.Name] and Object:IsA(Config1[Object.Name]) then
		Config1[Object.Name] = nil
		T[Object.Name] = Object
		Count -= 1
	end
end

for _, Child in pairs(DefaultChatSystemChatEvents1:GetChildren()) do
	TryRemoveChildWithVerifyingIsCorrectType(Child)
end
if Count > 0 then
	local ChildAddedConnection = DefaultChatSystemChatEvents1.ChildAdded:connect(function(Child)
		-- upvalues: Count (ref), BindableEvent (copy)
		TryRemoveChildWithVerifyingIsCorrectType(Child)
		
		if Count < 1 then
			BindableEvent:Fire()
		end
	end)
	BindableEvent.Event:wait()
	ChildAddedConnection:disconnect()
	BindableEvent:Destroy()
end
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players.ChildAdded:wait()
	LocalPlayer = Players.LocalPlayer
end
local IsStudio = true
local ScreenGuiDisplayOrder = if ChatSettingsModule.ScreenGuiDisplayOrder == nil then 6 else ChatSettingsModule.ScreenGuiDisplayOrder
local Chat1 = Instance.new("ScreenGui")
Chat1.Name = "Chat"
Chat1.ResetOnSpawn = false
Chat1.DisplayOrder = ScreenGuiDisplayOrder
Chat1.Parent = LocalPlayer:WaitForChild("PlayerGui")

if Result2_1 and game:GetService("GuiService"):IsTenFootInterface() then
	Chat1.Enabled = false
end
local Flag = false
local Object = script
local ChatWindowModule = require(Object:WaitForChild("ChatWindow"))
local ChatBarModule = require(Object:WaitForChild("ChatBar"))
local ChannelsBarModule = require(Object:WaitForChild("ChannelsBar"))
local _ = require(Object:WaitForChild("MessageLabelCreator"))
local MessageLogDisplayModule = require(Object:WaitForChild("MessageLogDisplay"))
local _ = require(Object:WaitForChild("ChatChannel"))
local CommandProcessorModule = require(Object:WaitForChild("CommandProcessor"))
local NewChatWindow = ChatWindowModule.new()
local NewChannelsBar = ChannelsBarModule.new()
local NewMessageLogDisplay = MessageLogDisplayModule.new()
local NewCommandProcessor = CommandProcessorModule.new()
local NewChatBar = ChatBarModule.new(NewCommandProcessor, NewChatWindow)
NewChatWindow:CreateGuiObjects(Chat1)
NewChatWindow:RegisterChatBar(NewChatBar)
NewChatWindow:RegisterChannelsBar(NewChannelsBar)
NewChatWindow:RegisterMessageLogDisplay(NewMessageLogDisplay)
UtilModule:RegisterChatWindow(NewChatWindow)
local MessageSenderModule = require(Object:WaitForChild("MessageSender"))
MessageSenderModule:RegisterSayMessageFunction(T.SayMessageRequest)

if UserInputService.TouchEnabled then
	NewChatBar:SetTextLabelText(ChatLocalizationModule:Get("GameChat_ChatMain_ChatBarTextTouch", "Tap here to chat"))
else
	NewChatBar:SetTextLabelText(ChatLocalizationModule:Get("GameChat_ChatMain_ChatBarText", "To chat click here or press \"/\" key"))
end
spawn(function()
	-- upvalues: Object (copy), ChatSettingsModule (copy), NewChatWindow (copy)
	local CurveUtilModule = require(Object:WaitForChild("CurveUtil"))
	local v1 = 1 / (ChatSettingsModule.ChatAnimationFPS or 20)
	local CurrentTime = tick()
	while true do
		local CurrentTime1 = tick()
		local DeltaTimeToTimescaleResult = CurveUtilModule:DeltaTimeToTimescale(CurrentTime1 - CurrentTime)
		if DeltaTimeToTimescaleResult ~= 0 then
			NewChatWindow:Update(DeltaTimeToTimescaleResult)
		end
		CurrentTime = CurrentTime1
		wait(v1)
	end
end)

function CheckIfPointIsInSquare(Vector, Vector1, Vector3): boolean
	return Vector1.X <= Vector.X and (Vector.X <= Vector3.X and Vector1.Y <= Vector.Y) and Vector.Y <= Vector3.Y
end

local Flag1 = false
local Flag2 = false
local CurrentTime = 0
local CurrentTime1 = 0
local BindableEvent1 = Instance.new("BindableEvent")
local BindableEvent2 = Instance.new("BindableEvent")
local BindableEvent3 = Instance.new("BindableEvent")

function DoBackgroundFadeIn(p1)
	-- upvalues: CurrentTime1 (ref), Flag1 (ref), BindableEvent1 (copy), NewChatWindow (copy), ChatSettingsModule (copy), NewMessageLogDisplay (copy), MessageLogDisplayModule (copy)
	CurrentTime1 = tick()
	Flag1 = false
	BindableEvent1:Fire()
	NewChatWindow:FadeInBackground(p1 or ChatSettingsModule.ChatDefaultFadeDuration)
	
	if NewChatWindow:GetCurrentChannel() then
		local Scroller = NewMessageLogDisplay.Scroller
		Scroller.ScrollingEnabled = true
		Scroller.ScrollBarThickness = MessageLogDisplayModule.ScrollBarThickness
	end
end

function DoBackgroundFadeOut(p1)
	-- upvalues: CurrentTime1 (ref), Flag1 (ref), BindableEvent1 (copy), NewChatWindow (copy), ChatSettingsModule (copy), NewMessageLogDisplay (copy)
	CurrentTime1 = tick()
	Flag1 = true
	BindableEvent1:Fire()
	NewChatWindow:FadeOutBackground(p1 or ChatSettingsModule.ChatDefaultFadeDuration)
	
	if NewChatWindow:GetCurrentChannel() then
		local Scroller = NewMessageLogDisplay.Scroller
		Scroller.ScrollingEnabled = false
		Scroller.ScrollBarThickness = 0
	end
end

function DoTextFadeIn(p1)
	-- upvalues: CurrentTime (ref), Flag2 (ref), BindableEvent1 (copy), NewChatWindow (copy), ChatSettingsModule (copy)
	CurrentTime = tick()
	Flag2 = false
	BindableEvent1:Fire()
	NewChatWindow:FadeInText((p1 or ChatSettingsModule.ChatDefaultFadeDuration) * 0)
end

function DoTextFadeOut(p1)
	-- upvalues: CurrentTime (ref), Flag2 (ref), BindableEvent1 (copy), NewChatWindow (copy), ChatSettingsModule (copy)
	CurrentTime = tick()
	Flag2 = true
	BindableEvent1:Fire()
	NewChatWindow:FadeOutText(p1 or ChatSettingsModule.ChatDefaultFadeDuration)
end

function DoFadeInFromNewInformation()
	-- upvalues: ChatSettingsModule (copy)
	DoTextFadeIn()
	
	if ChatSettingsModule.ChatShouldFadeInFromNewInformation then
		DoBackgroundFadeIn()
	end
end

function InstantFadeIn()
	DoBackgroundFadeIn(0)
	DoTextFadeIn(0)
end

function InstantFadeOut()
	DoBackgroundFadeOut(0)
	DoTextFadeOut(0)
end

local v2 = nil

function UpdateFadingForMouseState(p1)
	-- upvalues: v2 (ref), BindableEvent2 (copy), NewChatBar (copy)
	v2 = p1
	BindableEvent2:Fire()
	
	if NewChatBar:IsFocused() then return end
	if p1 then
		DoBackgroundFadeIn()
		DoTextFadeIn()
	else
		DoBackgroundFadeIn()
	end
end

spawn(function()
	-- upvalues: RunService (copy), v2 (ref), NewChatBar (copy), BindableEvent2 (copy), BindableEvent3 (copy), Flag1 (ref), CurrentTime1 (ref), ChatSettingsModule (copy), Flag2 (ref), CurrentTime (ref), BindableEvent1 (copy)
	while true do
		RunService.RenderStepped:wait()
		while v2 or NewChatBar:IsFocused() do
			if v2 then
				BindableEvent2.Event:wait()
			end
			if NewChatBar:IsFocused() then
				BindableEvent3.Event:wait()
			end
		end
		if Flag1 then
			if Flag2 then
				BindableEvent1.Event:wait()
			elseif ChatSettingsModule.ChatWindowTextFadeOutTime < tick() - CurrentTime then
				DoTextFadeOut()
			end
		elseif ChatSettingsModule.ChatWindowBackgroundFadeOutTime < tick() - CurrentTime1 then
			DoBackgroundFadeOut()
		end
	end
end)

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

function UpdateMousePosition(p1)
	-- upvalues: Config (copy), ChatSettingsModule (copy), NewChatWindow (copy), v2 (ref)
	if not Config.Visible or not Config.IsCoreGuiEnabled or not Config.TopbarEnabled and not ChatSettingsModule.ChatOnWithTopBarOff then return end
	if bubbleChatOnly() then return end
	local AbsolutePosition = NewChatWindow.GuiObject.AbsolutePosition
	local CheckIfPointIsInSquareResult = CheckIfPointIsInSquare(p1, AbsolutePosition, AbsolutePosition + NewChatWindow.GuiObject.AbsoluteSize)
	
	if CheckIfPointIsInSquareResult ~= v2 then
		UpdateFadingForMouseState(CheckIfPointIsInSquareResult)
	end
end

UserInputService.InputChanged:connect(function(Input, _)
	if Input.UserInputType == Enum.UserInputType.MouseMovement then
		UpdateMousePosition((Vector2.new(Input.Position.X, Input.Position.Y)))
	end
end)
UserInputService.TouchTap:connect(function(Entry, _)
	UpdateMousePosition(Entry[1])
end)
UserInputService.TouchMoved:connect(function(Touch, _)
	UpdateMousePosition((Vector2.new(Touch.Position.X, Touch.Position.Y)))
end)
UserInputService.Changed:connect(function(Property)
	-- upvalues: UserInputService (copy), NewChatWindow (copy), Chat1 (copy)
	if Property == "MouseBehavior" and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
		local AbsolutePosition = NewChatWindow.GuiObject.AbsolutePosition
		
		if CheckIfPointIsInSquare(Chat1.AbsoluteSize / 2, AbsolutePosition, AbsolutePosition + NewChatWindow.GuiObject.AbsoluteSize) then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
	end
end)
UpdateFadingForMouseState(true)
UpdateFadingForMouseState(false)
local Methods = {
	Signal = function()
		local BindableEvent = Instance.new("BindableEvent")
		local List = nil
		local Selected = nil
		
		return {
			fire = function(_, ...)
				-- upvalues: List (ref), Selected (ref), BindableEvent (copy)
				List = { ... }
				Selected = select("#", ...)
				BindableEvent:Fire()
			end,
			connect = function(_, Callback)
				-- upvalues: BindableEvent (copy), List (ref), Selected (ref)
				if not Callback then
					error("connect(nil)", 2)
				end
				return BindableEvent.Event:connect(function()
					-- upvalues: Callback (copy), List (upval), Selected (upval)
					Callback(unpack(List, 1, Selected))
				end)
			end,
			wait = function(_)
				-- upvalues: BindableEvent (copy), List (ref), Selected (ref)
				BindableEvent.Event:wait()
				assert(List, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")
				
				return unpack(List, 1, Selected)
			end
		}
	end
}

function SetVisibility(Visible)
	-- upvalues: NewChatWindow (copy), Config (copy)
	NewChatWindow:SetVisible(Visible)
	Config.VisibilityStateChanged:fire(Visible)
	Config.Visible = Visible
	
	if Config.IsCoreGuiEnabled then
		if Visible then
			InstantFadeIn()
			
			return
		end
		InstantFadeOut()
	end
end

local Callback = nil
Config.TopbarEnabled = true
Config.MessageCount = 0
Config.Visible = true
Config.IsCoreGuiEnabled = true

function Config:ToggleVisibility()
	-- upvalues: NewChatWindow (copy)
	SetVisibility(not NewChatWindow:GetVisible())
end

function Config:SetVisible(Visible)
	-- upvalues: NewChatWindow (copy)
	if NewChatWindow:GetVisible() ~= Visible then
		SetVisibility(Visible)
	end
end

function Config:FocusChatBar()
	-- upvalues: NewChatBar (copy)
	NewChatBar:CaptureFocus()
end

function Config:EnterWhisperState(p1)
	-- upvalues: NewChatBar (copy)
	NewChatBar:EnterWhisperState(p1)
end

function Config:GetVisibility()
	-- upvalues: NewChatWindow (copy)
	return NewChatWindow:GetVisible()
end

function Config.GetMessageCount(p1)
	return p1.MessageCount
end

function Config.TopbarEnabledChanged(p1, TopbarEnabled)
	p1.TopbarEnabled = TopbarEnabled
	p1.CoreGuiEnabled:fire(game:GetService("StarterGui"):GetCoreGuiEnabled(Enum.CoreGuiType.Chat))
end

function Config:IsFocused(_)
	-- upvalues: NewChatBar (copy)
	return NewChatBar:IsFocused()
end

Config.ChatBarFocusChanged = Methods.Signal()
Config.VisibilityStateChanged = Methods.Signal()
Config.MessagesChanged = Methods.Signal()
Config.MessagePosted = Methods.Signal()
Config.CoreGuiEnabled = Methods.Signal()
Config.ChatMakeSystemMessageEvent = Methods.Signal()
Config.ChatWindowPositionEvent = Methods.Signal()
Config.ChatWindowSizeEvent = Methods.Signal()
Config.ChatBarDisabledEvent = Methods.Signal()

function Config:fChatWindowPosition()
	-- upvalues: NewChatWindow (copy)
	return NewChatWindow.GuiObject.Position
end

function Config:fChatWindowSize()
	-- upvalues: NewChatWindow (copy)
	return NewChatWindow.GuiObject.Size
end

function Config:fChatBarDisabled(): boolean
	-- upvalues: NewChatBar (copy)
	return not NewChatBar:GetEnabled()
end

function Config:SpecialKeyPressed(SpecialKey, _)
	-- upvalues: IsStudio (ref), Callback (ref)
	if SpecialKey == Enum.SpecialKey.ChatHotkey and IsStudio then
		Callback()
	end
end

Config.CoreGuiEnabled:connect(function(IsCoreGuiEnabled)
	-- upvalues: Config (copy), ChatSettingsModule (copy), NewChatWindow (copy), NewChatBar (copy)
	Config.IsCoreGuiEnabled = IsCoreGuiEnabled
	local TopbarEnabled = IsCoreGuiEnabled and (Config.TopbarEnabled or ChatSettingsModule.ChatOnWithTopBarOff)
	NewChatWindow:SetCoreGuiEnabled(TopbarEnabled)
	
	if TopbarEnabled then
		InstantFadeIn()
	else
		NewChatBar:ReleaseFocus()
		InstantFadeOut()
	end
end)

function trimTrailingSpaces(Text: string): string
	local CountText = #Text
	while CountText > 0 and Text:find("^%s", CountText) do
		CountText -= 1
	end
	return Text:sub(1, CountText)
end

Config.ChatMakeSystemMessageEvent:connect(function(ExtraData)
	-- upvalues: Flag (ref), ChatSettingsModule (copy), NewChatWindow (copy), ChatConstantsModule (copy), NewChannelsBar (copy), Config (copy)
	if ExtraData.Text and type(ExtraData.Text) == "string" then
		while not Flag do
			wait()
		end
		local GeneralChannelName = ChatSettingsModule.GeneralChannelName
		local Channel = NewChatWindow:GetChannel(GeneralChannelName)
		
		if Channel then
			Channel:AddMessageToChannel({
				ID = -1,
				FromSpeaker = nil,
				SpeakerUserId = 0,
				IsFiltered = true,
				OriginalChannel = GeneralChannelName,
				MessageLength = string.len(ExtraData.Text),
				MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(ExtraData.Text)),
				Message = trimTrailingSpaces(ExtraData.Text),
				MessageType = ChatConstantsModule.MessageTypeSetCore,
				Time = os.time(),
				ExtraData = ExtraData
			})
			NewChannelsBar:UpdateMessagePostedInChannel(GeneralChannelName)
			Config.MessageCount += 1
			Config.MessagesChanged:fire(Config.MessageCount)
		end
	end
end)
Config.ChatBarDisabledEvent:connect(function(p1)
	-- upvalues: IsStudio (ref), NewChatBar (copy)
	if IsStudio then
		NewChatBar:SetEnabled(not p1)
		
		if p1 then
			NewChatBar:ReleaseFocus()
		end
	end
end)
Config.ChatWindowSizeEvent:connect(function(Size)
	-- upvalues: NewChatWindow (copy)
	NewChatWindow.GuiObject.Size = Size
end)
Config.ChatWindowPositionEvent:connect(function(Position)
	-- upvalues: NewChatWindow (copy)
	NewChatWindow.GuiObject.Position = Position
end)

Callback = function()
	-- upvalues: NewChatWindow (copy), NewChatBar (copy), Config (copy)
	if not NewChatWindow:GetCoreGuiEnabled() then return end
	if not NewChatBar:GetEnabled() then return end
	if not NewChatBar:IsFocused() and NewChatBar:GetVisible() then
		Config:SetVisible(true)
		InstantFadeIn()
		NewChatBar:CaptureFocus()
		Config.ChatBarFocusChanged:fire(true)
	end
end

BindableEvent3.Event:connect(function(p1)
	-- upvalues: Config (copy)
	Config.ChatBarFocusChanged:fire(p1)
end)

function DoSwitchCurrentChannel(p1)
	-- upvalues: NewChatWindow (copy)
	if NewChatWindow:GetChannel(p1) then
		NewChatWindow:SwitchCurrentChannel(p1)
	end
end

function SendMessageToSelfInTargetChannel(Text: string, OriginalChannel, ExtraData)
	-- upvalues: NewChatWindow (copy), ChatConstantsModule (copy)
	local Channel = NewChatWindow:GetChannel(OriginalChannel)
	
	if Channel then
		Channel:AddMessageToChannel({
			ID = -1,
			FromSpeaker = nil,
			SpeakerUserId = 0,
			IsFiltered = true,
			OriginalChannel = OriginalChannel,
			MessageLength = string.len(Text),
			MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(Text)),
			Message = trimTrailingSpaces(Text),
			MessageType = ChatConstantsModule.MessageTypeSystem,
			Time = os.time(),
			ExtraData = ExtraData
		})
	end
end

function chatBarFocused()
	-- upvalues: v2 (ref), Flag2 (ref), BindableEvent3 (copy)
	if not v2 then
		DoBackgroundFadeIn()
		
		if Flag2 then
			DoTextFadeIn()
		end
	end
	BindableEvent3:Fire(true)
end

function chatBarFocusLost(p1, _)
	-- upvalues: BindableEvent3 (copy), NewChatBar (copy), Config (copy), NewCommandProcessor (copy), NewChatWindow (copy), ChatSettingsModule (copy), MessageSenderModule (copy)
	DoBackgroundFadeIn()
	BindableEvent3:Fire(false)
	
	if p1 then
		local Text = NewChatBar:GetTextBox().Text
		
		if NewChatBar:IsInCustomState() then
			local CustomMessage = NewChatBar:GetCustomMessage()
			
			if CustomMessage then
				Text = CustomMessage
			end
			local CustomStateProcessCompletedMessageResult = NewChatBar:CustomStateProcessCompletedMessage(Text)
			NewChatBar:ResetCustomState()
			
			if CustomStateProcessCompletedMessageResult then return end
		end
		NewChatBar:GetTextBox().Text = ""
		
		if Text ~= "" then
			Config.MessagePosted:fire(Text)
			
			if not NewCommandProcessor:ProcessCompletedChatMessage(Text, NewChatWindow) then
				if ChatSettingsModule.DisallowedWhiteSpace then
					for i = 1, #ChatSettingsModule.DisallowedWhiteSpace do
						if ChatSettingsModule.DisallowedWhiteSpace[i] == "\t" then
							Text = string.gsub(Text, ChatSettingsModule.DisallowedWhiteSpace[i], " ")
						else
							Text = string.gsub(Text, ChatSettingsModule.DisallowedWhiteSpace[i], "")
						end
					end
				end
				local Replaced = string.gsub(string.gsub(Text, "\n", ""), "[ ]+", " ")
				local TargetMessageChannel = NewChatWindow:GetTargetMessageChannel()
				
				if TargetMessageChannel then
					MessageSenderModule:SendMessage(Replaced, TargetMessageChannel)
					
					return
				end
				MessageSenderModule:SendMessage(Replaced, nil)
			end
		end
	end
end

local List = {}

function setupChatBarConnections()
	-- upvalues: List (ref), NewChatBar (copy)
	for i = 1, #List do
		List[i]:Disconnect()
	end
	List = {}
	table.insert(List, (NewChatBar:GetTextBox().FocusLost:connect(chatBarFocusLost)))
	table.insert(List, (NewChatBar:GetTextBox().Focused:connect(chatBarFocused)))
end

setupChatBarConnections()
NewChatBar.GuiObjectsChanged:connect(setupChatBarConnections)

function getEchoMessagesInGeneral()
	-- upvalues: ChatSettingsModule (copy)
	return ChatSettingsModule.EchoMessagesInGeneralChannel == nil or ChatSettingsModule.EchoMessagesInGeneralChannel
end

T.OnMessageDoneFiltering.OnClientEvent:connect(function(p2)
	-- upvalues: ChatSettingsModule (copy), LocalPlayer (ref), NewChatWindow (copy)
	if not ChatSettingsModule.ShowUserOwnFilteredMessage and p2.FromSpeaker == LocalPlayer.Name then return end
	local OriginalChannel = p2.OriginalChannel
	local Channel = NewChatWindow:GetChannel(OriginalChannel)
	
	if Channel then
		Channel:UpdateMessageFiltered(p2)
	end
	if getEchoMessagesInGeneral() and ChatSettingsModule.GeneralChannelName and OriginalChannel ~= ChatSettingsModule.GeneralChannelName then
		local Channel1 = NewChatWindow:GetChannel(ChatSettingsModule.GeneralChannelName)
		
		if Channel1 then
			Channel1:UpdateMessageFiltered(p2)
		end
	end
end)
T.OnNewMessage.OnClientEvent:connect(function(p2, GeneralChannelName)
	-- upvalues: NewChatWindow (copy), LocalPlayer (ref), NewChannelsBar (copy), ChatSettingsModule (copy), Config (copy)
	local Channel = NewChatWindow:GetChannel(GeneralChannelName)
	
	if Channel then
		Channel:AddMessageToChannel(p2)
		
		if p2.FromSpeaker ~= LocalPlayer.Name then
			NewChannelsBar:UpdateMessagePostedInChannel(GeneralChannelName)
		end
		if getEchoMessagesInGeneral() and ChatSettingsModule.GeneralChannelName and GeneralChannelName ~= ChatSettingsModule.GeneralChannelName then
			local Channel1 = NewChatWindow:GetChannel(ChatSettingsModule.GeneralChannelName)
			
			if Channel1 then
				Channel1:AddMessageToChannel(p2)
			end
		end
		Config.MessageCount += 1
		Config.MessagesChanged:fire(Config.MessageCount)
		DoFadeInFromNewInformation()
	end
end)
T.OnNewSystemMessage.OnClientEvent:connect(function(p2, p3)
	-- upvalues: NewChatWindow (copy), NewChannelsBar (copy), Config (copy), ChatSettingsModule (copy)
	local p4 = p3 or "System"
	local Channel = NewChatWindow:GetChannel(p4)
	
	if Channel then
		Channel:AddMessageToChannel(p2)
		NewChannelsBar:UpdateMessagePostedInChannel(p4)
		Config.MessageCount += 1
		Config.MessagesChanged:fire(Config.MessageCount)
		DoFadeInFromNewInformation()
		
		if getEchoMessagesInGeneral() and ChatSettingsModule.GeneralChannelName and p4 ~= ChatSettingsModule.GeneralChannelName then
			local Channel1 = NewChatWindow:GetChannel(ChatSettingsModule.GeneralChannelName)
			
			if Channel1 then
				Channel1:AddMessageToChannel(p2)
			end
		end
	else
		warn(string.format("Just received system message for channel I'm not in [%s]", p4))
	end
end)

function HandleChannelJoined(GeneralChannelName, Text: string, p2, p3, p4, p5)
	-- upvalues: NewChatWindow (copy), ChatSettingsModule (copy), Flag (ref), NewChatBar (copy), ChatConstantsModule (copy), ChatLocalizationModule (ref), Result1_1 (ref), ChatTranslationEnabled (ref)
	if NewChatWindow:GetChannel(GeneralChannelName) then
		NewChatWindow:RemoveChannel(GeneralChannelName)
	end
	if GeneralChannelName == ChatSettingsModule.GeneralChannelName then
		Flag = true
	end
	if p3 then
		NewChatBar:SetChannelNameColor(GeneralChannelName, p3)
	end
	local AddChannelResult = NewChatWindow:AddChannel(GeneralChannelName)
	
	if AddChannelResult then
		if GeneralChannelName == ChatSettingsModule.GeneralChannelName then
			DoSwitchCurrentChannel(GeneralChannelName)
		end
		if p2 then
			local A: number = if ChatSettingsModule.MessageHistoryLengthPerChannel < #p2 then #p2 - ChatSettingsModule.MessageHistoryLengthPerChannel else 1
			for i = A, #p2 do
				AddChannelResult:AddMessageToChannel(p2[i])
			end
			if getEchoMessagesInGeneral() and p4 and ChatSettingsModule.GeneralChannelName and GeneralChannelName ~= ChatSettingsModule.GeneralChannelName then
				local Channel = NewChatWindow:GetChannel(ChatSettingsModule.GeneralChannelName)
				
				if Channel then
					Channel:AddMessagesToChannelByTimeStamp(p2, A)
				end
			end
		end
		if Text ~= "" then
			local Data = {
				ID = -1,
				FromSpeaker = nil,
				SpeakerUserId = 0,
				IsFiltered = true,
				ExtraData = nil,
				OriginalChannel = GeneralChannelName,
				MessageLength = string.len(Text),
				MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(Text)),
				Message = trimTrailingSpaces(Text),
				MessageType = ChatConstantsModule.MessageTypeWelcome,
				Time = os.time()
			}
			AddChannelResult:AddMessageToChannel(Data)
			
			if getEchoMessagesInGeneral() and p5 and not ChatSettingsModule.ShowChannelsBar and GeneralChannelName ~= ChatSettingsModule.GeneralChannelName then
				local Channel = NewChatWindow:GetChannel(ChatSettingsModule.GeneralChannelName)
				
				if Channel then
					Channel:AddMessageToChannel(Data)
				end
			end
		end
		local GameChatChatMainChatTranslationOnboarding: string = ChatLocalizationModule:Get("GameChat_ChatMain_ChatTranslationOnboarding", "Text chat will be translated into your language. Tap the symbol in front of the message to see the original. You can turn off translations in the Settings menu.")
		
		if Result1_1 and GameChatChatMainChatTranslationOnboarding ~= "" and GeneralChannelName == ChatSettingsModule.GeneralChannelName and ChatTranslationEnabled ~= nil and ChatTranslationEnabled.Value then
			AddChannelResult:AddMessageToChannel({
				ID = -2,
				FromSpeaker = nil,
				SpeakerUserId = 0,
				IsFiltered = true,
				ExtraData = nil,
				OriginalChannel = GeneralChannelName,
				MessageLength = string.len(GameChatChatMainChatTranslationOnboarding),
				MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(GameChatChatMainChatTranslationOnboarding)),
				Message = trimTrailingSpaces(GameChatChatMainChatTranslationOnboarding),
				MessageType = ChatConstantsModule.MessageTypeWelcome,
				Time = os.time()
			})
		end
		DoFadeInFromNewInformation()
	end
end

T.OnChannelJoined.OnClientEvent:connect(function(p6, p7, p8, p9)
	HandleChannelJoined(p6, p7, p8, p9, false, true)
end)
T.OnChannelLeft.OnClientEvent:connect(function(p6)
	-- upvalues: NewChatWindow (copy)
	NewChatWindow:RemoveChannel(p6)
	DoFadeInFromNewInformation()
end)
T.OnMuted.OnClientEvent:connect(function(_) end)
T.OnUnmuted.OnClientEvent:connect(function(_) end)
T.OnMainChannelSet.OnClientEvent:connect(function(p6)
	DoSwitchCurrentChannel(p6)
end)
coroutine.wrap(function()
	-- upvalues: DefaultChatSystemChatEvents (copy), NewChatBar (copy)
	local ChannelNameColorUpdated = DefaultChatSystemChatEvents:WaitForChild("ChannelNameColorUpdated", 5)
	
	if ChannelNameColorUpdated then
		ChannelNameColorUpdated.OnClientEvent:connect(function(p6, p7)
			-- upvalues: NewChatBar (upval)
			NewChatBar:SetChannelNameColor(p6, p7)
		end)
	end
end)()
local PlayerBlockedEventCore = nil
local PlayerMutedEventCore = nil
local PlayerUnblockedEventCore = nil
local PlayerUnmutedEventCore = nil
pcall(function()
	-- upvalues: PlayerBlockedEventCore (ref), StarterGui (copy), PlayerMutedEventCore (ref), PlayerUnblockedEventCore (ref), PlayerUnmutedEventCore (ref)
	PlayerBlockedEventCore = StarterGui:GetCore("PlayerBlockedEvent")
	PlayerMutedEventCore = StarterGui:GetCore("PlayerMutedEvent")
	PlayerUnblockedEventCore = StarterGui:GetCore("PlayerUnblockedEvent")
	PlayerUnmutedEventCore = StarterGui:GetCore("PlayerUnmutedEvent")
end)

function SendSystemMessageToSelf(Text: string)
	-- upvalues: NewChatWindow (copy), ChatConstantsModule (copy)
	local CurrentChannel = NewChatWindow:GetCurrentChannel()
	
	if CurrentChannel then
		CurrentChannel:AddMessageToChannel({
			ID = -1,
			FromSpeaker = nil,
			SpeakerUserId = 0,
			IsFiltered = true,
			ExtraData = nil,
			OriginalChannel = CurrentChannel.Name,
			MessageLength = string.len(Text),
			MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(Text)),
			Message = trimTrailingSpaces(Text),
			MessageType = ChatConstantsModule.MessageTypeSystem,
			Time = os.time()
		})
	end
end

function MutePlayer(p6)
	-- upvalues: DefaultChatSystemChatEvents (copy)
	local MutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("MutePlayerRequest")
	
	if MutePlayerRequest then
		return MutePlayerRequest:InvokeServer(p6.Name)
	else
		return false
	end
end

if PlayerBlockedEventCore then
	PlayerBlockedEventCore.Event:connect(function(Player)
		-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
		if MutePlayer(Player) then
			local DisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name
			SendSystemMessageToSelf(ChatLocalizationModule:Get("GameChat_ChatMain_SpeakerHasBeenBlocked", string.format("Speaker '%s' has been blocked.", DisplayName), { RBX_NAME = DisplayName }))
		end
	end)
end
if Enabled then
	local function ShowFriendJoinNotification() --[[ Line: 1029 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ChatSettingsModule (copy)
		return ChatSettingsModule.ShowFriendJoinNotification ~= nil and ChatSettingsModule.ShowFriendJoinNotification
	end
	
	if ShowFriendJoinNotification() then
		Players.PlayerAdded:Connect(function(Player: Player)
			-- upvalues: LocalPlayer (ref), ChatSettingsModule (copy), ChatLocalizationModule (ref)
			local Success, Result = pcall(function()
				-- upvalues: Player (copy), LocalPlayer (upval)
				return Player:IsFriendsWith(LocalPlayer.UserId)
			end)
			
			if Success and Result then
				local DisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name
				SendSystemMessageToSelf((ChatLocalizationModule:FormatMessageToSend("GameChat_FriendChatNotifier_JoinMessage", string.format("Your friend %s has joined the game.", DisplayName), "RBX_NAME", DisplayName)))
			end
		end)
	end
end
if PlayerMutedEventCore then
	PlayerMutedEventCore.Event:connect(function(Player)
		-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
		if MutePlayer(Player) then
			local DisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name
			SendSystemMessageToSelf(ChatLocalizationModule:Get("GameChat_ChatMain_SpeakerHasBeenMuted", string.format("Speaker '%s' has been muted.", DisplayName), { RBX_NAME = DisplayName }))
		end
	end)
end
function UnmutePlayer(p6)
	-- upvalues: DefaultChatSystemChatEvents (copy)
	local UnMutePlayerRequest = DefaultChatSystemChatEvents:FindFirstChild("UnMutePlayerRequest")
	
	if UnMutePlayerRequest then
		return UnMutePlayerRequest:InvokeServer(p6.Name)
	else
		return false
	end
end

if PlayerUnblockedEventCore then
	PlayerUnblockedEventCore.Event:connect(function(Player)
		-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
		if UnmutePlayer(Player) then
			local DisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name
			SendSystemMessageToSelf(ChatLocalizationModule:Get("GameChat_ChatMain_SpeakerHasBeenUnBlocked", string.format("Speaker '%s' has been unblocked.", DisplayName), { RBX_NAME = DisplayName }))
		end
	end)
end
if PlayerUnmutedEventCore then
	PlayerUnmutedEventCore.Event:connect(function(Player)
		-- upvalues: ChatSettingsModule (copy), ChatLocalizationModule (ref)
		if UnmutePlayer(Player) then
			local DisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled then Player.DisplayName else Player.Name
			SendSystemMessageToSelf(ChatLocalizationModule:Get("GameChat_ChatMain_SpeakerHasBeenUnMuted", string.format("Speaker '%s' has been unmuted.", DisplayName), { RBX_NAME = DisplayName }))
		end
	end)
end
spawn(function()
	-- upvalues: LocalPlayer (ref), StarterGui (copy), DefaultChatSystemChatEvents (copy)
	if LocalPlayer.UserId > 0 then
		pcall(function()
			-- upvalues: StarterGui (upval), DefaultChatSystemChatEvents (upval)
			local GetBlockedUserIdsCore = StarterGui:GetCore("GetBlockedUserIds")
			
			if #GetBlockedUserIdsCore > 0 then
				local SetBlockedUserIdsRequest = DefaultChatSystemChatEvents:FindFirstChild("SetBlockedUserIdsRequest")
				
				if SetBlockedUserIdsRequest then
					SetBlockedUserIdsRequest:FireServer(GetBlockedUserIdsCore)
				end
			end
		end)
	end
end)
spawn(function()
	-- upvalues: Chat (copy), LocalPlayer (ref), IsStudio (ref), RunService (copy)
	local Success, Result = pcall(function()
		-- upvalues: Chat (upval), LocalPlayer (upval)
		return Chat:CanUserChatAsync(LocalPlayer.UserId)
	end)
	
	if Success then
		IsStudio = RunService:IsStudio() or Result
	end
end)
local ServerResult = T.GetInitDataRequest:InvokeServer()

for _, Channel in pairs(ServerResult.Channels) do
	if Channel[1] == ChatSettingsModule.GeneralChannelName then
		HandleChannelJoined(Channel[1], Channel[2], Channel[3], Channel[4], true, false)
	end
end
for _, Channel in pairs(ServerResult.Channels) do
	if Channel[1] ~= ChatSettingsModule.GeneralChannelName then
		HandleChannelJoined(Channel[1], Channel[2], Channel[3], Channel[4], true, false)
	end
end
return Config