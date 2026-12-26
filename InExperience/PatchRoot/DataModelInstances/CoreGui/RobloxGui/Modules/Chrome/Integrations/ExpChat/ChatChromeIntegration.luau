-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.5ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local TextChatService = game:GetService("TextChatService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local ChromeIntegrationUtilsModule = require(Chrome.Integrations.ChromeIntegrationUtils)
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local FocusSelectExpChatModule = require(Chrome.ChromeShared.Utility.FocusSelectExpChat)
local ViewportUtilModule = require(Chrome.ChromeShared.Service.ViewportUtil)
local MappedSignal = ChromeUtilsModule.MappedSignal
local GameSettings = UserSettings().GameSettings
local GuiService = game:GetService("GuiService")
local GamepadUtils = require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local Default = require(script.Parent.ChatIconVisibleSignals).default
local SignalsUtilsModule = require(CorePackages.Workspace.Packages.SignalsUtils)
local ReactModule = require(CorePackages.Packages.React)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local UnibarStyle = ChromeModule.UnibarStyle
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement

if require(RobloxGui.Modules.Flags.FFlagDebugDisableExperienceChatMain) then
	return nil
end
local ExpChatModule = require(CorePackages.Workspace.Packages.ExpChat)
local FocusNavigationStore = ExpChatModule.Stores.GetFocusNavigationStore(false)
local GetMessagesStoreFunction = ExpChatModule.Stores.GetMessagesStore
local ShouldSkipHistoricalMessageFunction = ExpChatModule.shouldSkipHistoricalMessage
local IsHistoricalMessageFunction = ExpChatModule.isHistoricalMessage
local ShouldSuppressUnreadForTabMetadataFunction = ExpChatModule.shouldSuppressUnreadForTabMetadata
local GetFriendsChatIconUnreadStoreModule = require(CorePackages.Workspace.Packages.FriendsChat.GetFriendsChatIconUnreadStore)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagExpChatWindowSyncUnibar = SharedFlagsModule.FFlagExpChatWindowSyncUnibar
local FFlagExpChatInitializeWindowFromGameSettings = SharedFlagsModule.FFlagExpChatInitializeWindowFromGameSettings
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlagsModule.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlagsModule.FFlagExpChatCanShowFriendsTab
local FFlagSideSheetHeaderChatIcon = SharedFlagsModule.FFlagSideSheetHeaderChatIcon
local FFlagExpChatHistoricalMessagesUnibarUnread = SharedFlagsModule.FFlagExpChatHistoricalMessagesUnibarUnread
local FFlagExpChatHistoricalUnreadExcludeLocalUser = SharedFlagsModule.FFlagExpChatHistoricalUnreadExcludeLocalUser
local FFlagExpChatContinuousListeningChatIconDot = SharedFlagsModule.FFlagExpChatContinuousListeningChatIconDot
local RedDotModule = if FFlagExpChatContinuousListeningChatIconDot then require(Chrome.Integrations.RedDot) else nil
local GetDictationStateStore = if FFlagExpChatContinuousListeningChatIconDot then ExpChatModule.Stores.GetDictationStateStore else nil
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)
local GetExperienceChatVisualConfigFunction = require(CorePackages.Workspace.Packages.ExpChat).getExperienceChatVisualConfig
local ExpChatSharedModule = require(CorePackages.Workspace.Packages.ExpChatShared)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local ShouldRenderTextChannelInDefaultWindowFunction = ExpChatSharedModule.shouldRenderTextChannelInDefaultWindow
local GetTextChannelDisplayModeFunction = ExpChatSharedModule.getTextChannelDisplayMode
local ExpChatSuppressWelcomeMessageUnibarUnread = game:DefineFastFlag("ExpChatSuppressWelcomeMessageUnibarUnread", false)
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local ExpChatPerfTracker = ExpChatModule.ExpChatPerfTracker
local ExpChatJoinIntentModule = require(CorePackages.Workspace.Packages.ExpChatJoinIntent)
local FStringOpenChatOnJoinNotificationTypes = ExpChatJoinIntentModule.FStringOpenChatOnJoinNotificationTypes
local Total = 0
local ChatVisible = nil

if FFlagExpChatInitializeWindowFromGameSettings then
	ChatVisible = GameSettings.ChatVisible
	ChatSelectorModule:SetVisible(ChatVisible)
else
	ChatVisible = ChatSelectorModule:GetVisibility()
end
local RegisterResult1 = nil
local VisibilityStateChanged = ChatSelectorModule.VisibilityStateChanged
local Smallest = 0
local Flag = false

local function readHistoricalWindowMessageCount(Enabled) --[[ Line: 109 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy)
	local MessagesStore = GetMessagesStoreFunction(Enabled)
	local GetHistoricalWindowUnreadCount = if FFlagExpChatHistoricalUnreadExcludeLocalUser then MessagesStore.getHistoricalWindowUnreadCount else MessagesStore.getHistoricalWindowMessageCount
	
	return if GetHistoricalWindowUnreadCount then GetHistoricalWindowUnreadCount(Enabled) else 0
end

local function getHistoricalUnreadCount(): number
	-- upvalues: GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy), Smallest (ref), readHistoricalWindowMessageCount (copy)
	local HistoricalWindowMessageCount = readHistoricalWindowMessageCount(false)
	Smallest = math.min(Smallest, HistoricalWindowMessageCount)
	
	return HistoricalWindowMessageCount - Smallest
end

local function acknowledgeHistoricalMessages()
	-- upvalues: Smallest (ref), GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy), readHistoricalWindowMessageCount (copy)
	Smallest = readHistoricalWindowMessageCount(false)
end

local function updateUnreadNotification()
	-- upvalues: RegisterResult1 (ref), FFlagExpChatHistoricalMessagesUnibarUnread (copy), GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy), Smallest (ref), GetFriendsChatIconUnreadStoreModule (copy), Total (ref), ChatVisible (ref), readHistoricalWindowMessageCount (copy)
	if not RegisterResult1.notification then return end
	local HistoricalWindowMessageCountDelta = nil
	if FFlagExpChatHistoricalMessagesUnibarUnread then
		local HistoricalWindowMessageCount = readHistoricalWindowMessageCount(false)
		Smallest = math.min(Smallest, HistoricalWindowMessageCount)
		HistoricalWindowMessageCountDelta = HistoricalWindowMessageCount - Smallest
	else
		HistoricalWindowMessageCountDelta = 0
	end
	local UnreadCountToDisplay = GetFriendsChatIconUnreadStoreModule(false).getUnreadCountToDisplay(false)
	local NewTotal = Total + UnreadCountToDisplay + HistoricalWindowMessageCountDelta
	
	if ChatVisible or NewTotal == 0 then
		RegisterResult1.notification:clear()
	else
		RegisterResult1.notification:fireCount(NewTotal)
	end
end

local function localUserCanChat() --[[ Line: 145 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RunService (copy), Chat (copy), Players (copy)
	if RunService:IsStudio() then
		return true
	else
		local Success, Result = pcall(function()
			-- upvalues: Chat (upval), Players (upval)
			return Chat:CanUserChatAsync(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
		end)
		
		return Success and Result
	end
end

if not FFlagExpChatWindowSyncUnibar then
	VisibilityStateChanged:connect(function(p1)
		-- upvalues: Default (copy)
		Default.setVisibleViaChatSelector(p1)
	end)
	ChatSelectorModule.ChatWindowToggled:connect(function(p1)
		-- upvalues: Default (copy)
		Default.setVisibleViaChatSelector(p1)
	end)
end
if FFlagExpChatWindowSyncUnibar then
	GameSettings:GetPropertyChangedSignal("ChatVisible"):Connect(function()
		-- upvalues: Default (copy), GameSettings (copy)
		Default.setGameSettingsChatVisible(GameSettings.ChatVisible)
	end)
	Default.setGameSettingsChatVisible(GameSettings.ChatVisible)
end
local NewMappedSignal = MappedSignal.new(VisibilityStateChanged, function()
	-- upvalues: ChatVisible (ref)
	return ChatVisible
end, function()
	-- upvalues: ChatSelectorModule (copy), GuiService (copy), GameSettings (copy), ChatVisible (ref), Flag (ref), Total (ref), FFlagExpChatHistoricalMessagesUnibarUnread (copy), Smallest (ref), GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy), GetFriendsChatIconUnreadStoreModule (copy), updateUnreadNotification (copy), readHistoricalWindowMessageCount (copy)
	local Visibility = ChatSelectorModule.GetVisibility()
	
	if not GuiService.MenuIsOpen then
		GameSettings.ChatVisible = Visibility
	end
	ChatVisible = Visibility
	Flag = true
	
	if Visibility then
		Total = 0
		
		if FFlagExpChatHistoricalMessagesUnibarUnread then
			Smallest = readHistoricalWindowMessageCount(false)
		end
		GetFriendsChatIconUnreadStoreModule(false).clearDisplayCount()
	end
	updateUnreadNotification()
end)

local function hideAppChat() --[[ Line: 201 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: InExperienceAppChatModalModule (copy)
	if InExperienceAppChatModalModule:getVisible() then
		InExperienceAppChatModalModule.default:setVisible(false)
	end
end

local function revealChat() --[[ Line: 209 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: InExperienceAppChatModalModule (copy), ChatSelectorModule (copy), FFlagEnableConsoleExpControls (copy), FocusSelectExpChatModule (copy), RegisterResult1 (ref), hideAppChat (copy)
	hideAppChat()
	ChatSelectorModule:SetVisible(true)
	
	if FFlagEnableConsoleExpControls then
		FocusSelectExpChatModule(RegisterResult1.id)
	end
end

local function isChatOpenAvailable(): boolean --[[ Line: 219 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: RegisterResult1 (ref), ServiceModule (copy)
	return RegisterResult1.availability:get() ~= ServiceModule.AvailabilitySignal.Unavailable
end

local function isSpatialDirectOpen(): boolean --[[ Line: 223 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: IsInExperienceUIVREnabled (copy), IsSpatialFunction (copy), InExperienceUIVRIXP (copy)
	return IsInExperienceUIVREnabled and (IsSpatialFunction() and not InExperienceUIVRIXP:isMovePanelToCenter())
end

local function ensureOpenChat(Callback)
	-- upvalues: ChatVisible (ref), InExperienceAppChatModalModule (copy), IsInExperienceUIVREnabled (copy), IsSpatialFunction (copy), InExperienceUIVRIXP (copy), ChatSelectorModule (copy), FFlagEnableConsoleExpControls (copy), FocusSelectExpChatModule (copy), RegisterResult1 (ref), ChromeIntegrationUtilsModule (copy), ServiceModule (copy), hideAppChat (copy), isSpatialDirectOpen (copy), isChatOpenAvailable (copy), revealChat (copy)
	if not ChatVisible then
		if isSpatialDirectOpen() then
			hideAppChat()
			ChatSelectorModule:SetVisible(true)
			
			if FFlagEnableConsoleExpControls then
				FocusSelectExpChatModule(RegisterResult1.id)
				
				return
			end
		else
			ChromeIntegrationUtilsModule.dismissRobloxMenuAndRun(function()
				-- upvalues: Callback (copy), RegisterResult1 (upval), ServiceModule (upval), InExperienceAppChatModalModule (upval), ChatSelectorModule (upval), FFlagEnableConsoleExpControls (upval), FocusSelectExpChatModule (upval), hideAppChat (upval), isChatOpenAvailable (upval), revealChat (upval)
				if Callback() and isChatOpenAvailable() then
					revealChat()
				end
			end)
		end
	elseif InExperienceAppChatModalModule:getVisible() then
		InExperienceAppChatModalModule.default:setVisible(false)
	end
end

RegisterResult1 = ServiceModule:register({
	id = "chat",
	label = "CoreScripts.TopBar.Chat",
	sideSheetPlacement = if FFlagSideSheetHeaderChatIcon or FFlagRemoveFriendsChatUnibarEntrypoints and FFlagExpChatCanShowFriendsTab then SideSheetPlacement.Unibar else SideSheetPlacement.None,
	activated = function(_)
		-- upvalues: ChatVisible (ref), ChatSelectorModule (copy), ExpChatPerfTracker (copy), IsInExperienceUIVREnabled (copy), IsSpatialFunction (copy), InExperienceUIVRIXP (copy), ChromeIntegrationUtilsModule (copy), InExperienceAppChatModalModule (copy), FFlagEnableConsoleExpControls (copy), FocusSelectExpChatModule (copy), RegisterResult1 (ref), isSpatialDirectOpen (copy), hideAppChat (copy), revealChat (copy)
		if ChatVisible then
			ChatSelectorModule:SetVisible(false)
			
			return
		end
		ExpChatPerfTracker.start(ExpChatPerfTracker.Events.ChatWindowMountTTI, {})
		
		if isSpatialDirectOpen() then
			ChatSelectorModule:SetVisible(true)
		else
			ChromeIntegrationUtilsModule.dismissRobloxMenuAndRun(function()
				-- upvalues: InExperienceAppChatModalModule (upval), ChatSelectorModule (upval), FFlagEnableConsoleExpControls (upval), FocusSelectExpChatModule (upval), RegisterResult1 (upval), hideAppChat (upval), revealChat (upval)
				revealChat()
			end)
		end
	end,
	isActivated = NewMappedSignal,
	selected = if FFlagEnableConsoleExpControls then function(p1)
		-- upvalues: ServiceModule (copy), UserInputService (copy), GamepadUtils (copy), FocusSelectExpChatModule (copy), RegisterResult1 (ref)
		local Connection = nil
		local Connection1 = nil
		local Connection2 = nil
		Connection = ServiceModule:selectedItem():connect(function(Id)
			-- upvalues: p1 (copy), Connection (ref), Connection1 (ref), Connection2 (ref)
			assert(Id ~= p1.id, "Expected selectedId to not be self.id on selection")
			Connection:disconnect()
			Connection1:Disconnect()
			Connection2:Disconnect()
		end)
		Connection1 = UserInputService.InputChanged:Connect(function(Input)
			-- upvalues: GamepadUtils (upval), FocusSelectExpChatModule (upval), RegisterResult1 (upval)
			if Input.KeyCode == Enum.KeyCode.Thumbstick1 and GamepadUtils.mapPositionToDirection(Vector2.new(Input.Position.X, Input.Position.Y)) == Enum.KeyCode.Down then
				FocusSelectExpChatModule(RegisterResult1.id)
			end
		end)
		Connection2 = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: FocusSelectExpChatModule (upval), RegisterResult1 (upval)
			local KeyCode = Input.KeyCode
			
			if KeyCode == Enum.KeyCode.DPadDown or KeyCode == Enum.KeyCode.Down then
				FocusSelectExpChatModule(RegisterResult1.id)
			end
		end)
	end else nil,
	components = {
		Icon = function(_)
			-- upvalues: GetExperienceChatVisualConfigFunction (copy), CommonIconModule (copy), NewMappedSignal (copy), FFlagExpChatContinuousListeningChatIconDot (copy), FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), SignalsReactModule (copy), GetDictationStateStore (copy), ReactModule (copy), RedDotModule (copy)
			local ExperienceChatVisualConfig = GetExperienceChatVisualConfigFunction()
			local CommonIconModuleResult = CommonIconModule(ExperienceChatVisualConfig.icon.off, ExperienceChatVisualConfig.icon.on, NewMappedSignal)
			
			if FFlagExpChatContinuousListeningChatIconDot then
				local IconSize = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule.ICON_SIZE
				local UseSignalStateResult = SignalsReactModule.useSignalState(GetDictationStateStore(false).getIsListening)
				
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(IconSize, IconSize)
				}, {
					Icon = CommonIconModuleResult,
					ListeningDot = ReactModule.createElement(RedDotModule, {
						position = UDim2.new(1, -7, 1, -7),
						visible = UseSignalStateResult
					})
				})
			else
				return CommonIconModuleResult
			end
		end
	}
})
RegisterResult1.chatOpenCapability = {
	isAvailable = isChatOpenAvailable,
	ensureOpenChat = ensureOpenChat
}
SignalsUtilsModule.createDetachedEffect(function(p1)
	-- upvalues: Default (copy), RegisterResult1 (ref), FFlagExpChatWindowSyncUnibar (copy), ExpChatModule (copy)
	if Default.getIsChatIconVisible(p1) then
		RegisterResult1.availability:available()
	else
		RegisterResult1.availability:unavailable()
	end
	if FFlagExpChatWindowSyncUnibar then
		ExpChatModule.Events.ChatTopBarButtonActivated((Default.getIsChatWindowVisible(p1)))
	end
end)
ChromeUtilsModule.setCoreGuiAvailability(RegisterResult1, Enum.CoreGuiType.Chat, function(p1)
	-- upvalues: Default (copy)
	Default.setCoreGuiEnabled(p1)
end)

if FFlagEnableConsoleExpControls then
	SignalsUtilsModule.createDetachedEffect(function(p1)
		-- upvalues: FocusNavigationStore (copy), ServiceModule (copy), ConstantsModule (copy)
		if FocusNavigationStore.getChatInputBarFocused(p1) then
			ServiceModule:setShortcutBar(ConstantsModule.UNIBAR_SHORTCUTBAR_ID)
		else
			ServiceModule:setShortcutBar(nil)
		end
	end)
end
SignalsUtilsModule.createDetachedEffect(function(p1)
	-- upvalues: GetFriendsChatIconUnreadStoreModule (copy), updateUnreadNotification (copy)
	GetFriendsChatIconUnreadStoreModule(p1).getUnreadCountToDisplay(p1)
	updateUnreadNotification()
end)

if FFlagExpChatHistoricalMessagesUnibarUnread then
	SignalsUtilsModule.createDetachedEffect(function(p1)
		-- upvalues: GetMessagesStoreFunction (copy), FFlagExpChatHistoricalUnreadExcludeLocalUser (copy), Flag (ref), ChatVisible (ref), Smallest (ref), updateUnreadNotification (copy), readHistoricalWindowMessageCount (copy)
		local MessagesStore = GetMessagesStoreFunction(p1)
		local GetHistoricalWindowUnreadCount = if FFlagExpChatHistoricalUnreadExcludeLocalUser then MessagesStore.getHistoricalWindowUnreadCount else MessagesStore.getHistoricalWindowMessageCount
		
		if GetHistoricalWindowUnreadCount then
			local _ = GetHistoricalWindowUnreadCount(p1)
		end
		if Flag and ChatVisible then
			Smallest = readHistoricalWindowMessageCount(false)
		end
		updateUnreadNotification()
	end)
end
local function shouldIgnoreUnreadForMessage(p1) --[[ Line: 389 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (copy), IsHistoricalMessageFunction (copy), ShouldSkipHistoricalMessageFunction (copy), ExpChatSuppressWelcomeMessageUnibarUnread (copy), ShouldSuppressUnreadForTabMetadataFunction (copy)
	return if FFlagExpChatHistoricalMessagesUnibarUnread and IsHistoricalMessageFunction(p1) then true elseif p1 == nil then ExpChatSuppressWelcomeMessageUnibarUnread and ShouldSuppressUnreadForTabMetadataFunction(p1 and p1.Metadata) else ShouldSkipHistoricalMessageFunction(p1) or ExpChatSuppressWelcomeMessageUnibarUnread and ShouldSuppressUnreadForTabMetadataFunction(p1 and p1.Metadata)
end

TextChatService.MessageReceived:Connect(function(TextChatMessage)
	-- upvalues: GetTextChannelDisplayModeFunction (copy), ShouldRenderTextChannelInDefaultWindowFunction (copy), FFlagExpChatHistoricalMessagesUnibarUnread (copy), IsHistoricalMessageFunction (copy), ShouldSkipHistoricalMessageFunction (copy), ExpChatSuppressWelcomeMessageUnibarUnread (copy), ShouldSuppressUnreadForTabMetadataFunction (copy), ChatVisible (ref), Total (ref), updateUnreadNotification (copy), shouldIgnoreUnreadForMessage (copy)
	if not ShouldRenderTextChannelInDefaultWindowFunction(TextChatMessage.TextChannel, (GetTextChannelDisplayModeFunction())) then return end
	if shouldIgnoreUnreadForMessage(TextChatMessage) then return end
	if not ChatVisible then
		Total += 1
		updateUnreadNotification()
	end
end)

if GetFFlagTextChatEnableUniverseChatTabsFunction() then
	TextChatService.UniverseChatMessageReceived:Connect(function(TextChatMessage)
		-- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (copy), IsHistoricalMessageFunction (copy), ShouldSkipHistoricalMessageFunction (copy), ExpChatSuppressWelcomeMessageUnibarUnread (copy), ShouldSuppressUnreadForTabMetadataFunction (copy), ChatVisible (ref), Total (ref), updateUnreadNotification (copy), shouldIgnoreUnreadForMessage (copy)
		if shouldIgnoreUnreadForMessage(TextChatMessage) then return end
		if not ChatVisible then
			Total += 1
			updateUnreadNotification()
		end
	end)
end
local v1 = 0
ChatSelectorModule.MessagesChanged:connect(function(p1)
	-- upvalues: ChatVisible (ref), Total (ref), v1 (ref), updateUnreadNotification (copy)
	if not ChatVisible then
		Total += p1 - v1
		updateUnreadNotification()
	end
	v1 = p1
end)

if not FFlagExpChatWindowSyncUnibar then
	ChatSelectorModule.ChatActiveChanged:connect(function(p1)
		-- upvalues: Default (copy)
		Default.setChatActiveCalledByDeveloper(p1)
	end)
end
local function setChatVisibilityOnLoad()
	-- upvalues: GameSettings (copy), ViewportUtilModule (copy), ChatVisible (ref), ChatSelectorModule (copy)
	local ChatVisible1 = not ViewportUtilModule.isSmallTouchScreen() and GameSettings.ChatVisible
	ChatVisible = ChatVisible1
	ChatSelectorModule:SetVisible(ChatVisible1)
end

if FStringOpenChatOnJoinNotificationTypes ~= "" then
	require(CorePackages.Workspace.Packages.NotificationsCommon).DeeplinkTapListeners.connect(ExpChatJoinIntentModule.handleDeeplinkTap)
end
local function openChatForJoinIntent(p1)
	-- upvalues: ExpChatJoinIntentModule (copy), TextChatService (copy), ChatVisible (ref), RegisterResult1 (ref), ServiceModule (copy), GameSettings (copy), ChatSelectorModule (copy), ExpChatSharedModule (copy), isChatOpenAvailable (copy)
	local ReadResult = ExpChatJoinIntentModule.read(game.PlaceId)
	
	if ReadResult.result == "none" then return end
	local Result = ReadResult.result
	
	if ReadResult.result == "accepted" then
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end
		local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		Result = if p1 then if ChatVisible then "alreadyOpen" elseif isChatOpenAvailable() then if ChatWindowConfiguration and not ChatWindowConfiguration.Enabled then "chatWindowDisabled" else "opened" else "chatUnavailable" else "cannotChat"
	end
	if Result == "opened" then
		GameSettings.ChatVisible = true
		ChatVisible = true
		ChatSelectorModule:SetVisible(true)
	end
	local Intent = ReadResult.intent
	ExpChatSharedModule.Analytics.FireClientAnalyticsWithEventName("joinIntentChatOpen", {
		result = Result,
		notificationType = if Intent then Intent.notificationType else "",
		notificationId = Intent and Intent.notificationId or "",
		chatTarget = Intent and Intent.chatTarget or "",
		source = if Intent then Intent.source else ""
	})
end

coroutine.wrap(function()
	-- upvalues: Players (copy), RunService (copy), Chat (copy), Default (copy), GameSettings (copy), ViewportUtilModule (copy), ChatVisible (ref), ChatSelectorModule (copy), FStringOpenChatOnJoinNotificationTypes (copy), openChatForJoinIntent (copy), localUserCanChat (copy)
	local LocalPlayer = Players.LocalPlayer
	while not LocalPlayer do
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		LocalPlayer = Players.LocalPlayer
	end
	local LocalUserCanChatResult = localUserCanChat()
	Default.setLocalUserChat(LocalUserCanChatResult)
	
	if LocalUserCanChatResult then
		local ChatVisible1 = not ViewportUtilModule.isSmallTouchScreen() and GameSettings.ChatVisible
		ChatVisible = ChatVisible1
		ChatSelectorModule:SetVisible(ChatVisible1)
	end
	if FStringOpenChatOnJoinNotificationTypes ~= "" then
		openChatForJoinIntent(LocalUserCanChatResult)
	end
end)()

function _simulateChat()
	-- upvalues: ChatVisible (ref), Total (ref), updateUnreadNotification (copy)
	while true do
		task.wait(math.random(1, 15))
		if ChatVisible then
			continue
		end
		Total += 1
		updateUnreadNotification()
	end
end

return RegisterResult1