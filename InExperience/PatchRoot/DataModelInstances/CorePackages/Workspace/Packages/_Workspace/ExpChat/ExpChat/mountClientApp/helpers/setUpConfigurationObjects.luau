-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.4ms ]]

local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local IsTenFootInterfaceFunction = require(ExpChat.Parent.AppCommonLib).isTenFootInterface
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local Analytics = ExpChatSharedModule.Analytics
local ConfigModule = require(ExpChat.Config)
local Actions = ExpChat.Actions
local ConfigurationObjectsLoadedModule = require(Actions.ConfigurationObjectsLoaded)
local ChatInputBarConfigurationEnabledModule = require(Actions.ChatInputBarConfigurationEnabled)
local ChatWindowConfigurationEnabledModule = require(Actions.ChatWindowConfigurationEnabled)
local ChannelTabsConfigurationEnabledModule = require(Actions.ChannelTabsConfigurationEnabled)
local LocalTextChannelParticipantAddedModule = require(Actions.LocalTextChannelParticipantAdded)
local TargetTextChannelPropertyChangedFunction = ExpChatSharedModule.Actions.TargetTextChannelPropertyChanged
local BubbleChatSettingsChangedModule = require(Actions.BubbleChatSettingsChanged)
local ChatLayoutVerticalAlignmentChangedModule = require(Actions.ChatLayoutVerticalAlignmentChanged)
local ChatLayoutHorizontalAlignmentChangedModule = require(Actions.ChatLayoutHorizontalAlignmentChanged)
local ChatWindowSettingsChangedModule = require(Actions.ChatWindowSettingsChanged)
local ChatInputBarSettingsChangedModule = require(Actions.ChatInputBarSettingsChanged)
local ChannelTabsSettingsChangedModule = require(Actions.ChannelTabsSettingsChanged)
local DevTextBoxEnabledChangedModule = require(Actions.DevTextBoxEnabledChanged)
local SetUpBubbleChatConfigurationChildrenModule = require(script.Parent.setUpBubbleChatConfigurationChildren)
local SyncFriendsTabVisibilityModule = require(script.Parent.syncFriendsTabVisibility)
local GetEnableChatInputBarConfigurationAutocompleteEnabledModule = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local IsGlobalTabFirstModule = require(ExpChat.isGlobalTabFirst)
local GetFFlagExpChatFixChannelTabsMidExperienceToggleModule = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local GetTransparencyStoreModule = require(ExpChat.Stores.GetTransparencyStore)
local GetChannelTabsStoreModule = require(ExpChat.Stores.GetChannelTabsStore)
local GetChatConfigurationStoreModule = require(ExpChat.Stores.GetChatConfigurationStore)
local GetMessagesStoreModule = require(ExpChat.Stores.GetMessagesStore)
local Parent = ExpChat.Parent
local GetFFlagTextChatEnableUniverseChatTabsFunction = require(Parent.ExpChatShared).Flags.GetFFlagTextChatEnableUniverseChatTabs
local SharedFlagsModule = require(Parent.SharedFlags)
local IsStickyTabRestoreEnabledModule = require(ExpChat.isStickyTabRestoreEnabled)
local FFlagExpChatUseChannelTabsStore = SharedFlagsModule.FFlagExpChatUseChannelTabsStore
local FFlagExpChatUseChatConfigStore = SharedFlagsModule.FFlagExpChatUseChatConfigStore
local FFlagExpChatTabShortcutNav = SharedFlagsModule.FFlagExpChatTabShortcutNav
local Callback = nil

local function isKeyboardKeyCodeSanitized(KeyCode): boolean --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	local StringForKeyCode = UserInputService:GetStringForKeyCode(KeyCode)
	
	if StringForKeyCode == nil or StringForKeyCode == "" or KeyCode == Enum.KeyCode.None then
		warn("ChatInputBarConfiguration.KeyboardKeyCode has an unsupported keycode for rendering UI:" .. tostring(KeyCode))
		
		return false
	else
		return true
	end
end

local function shouldReorderTabs(AllChannelTabs, TargetTextChannel): boolean
	-- upvalues: TextChatService (copy), ConfigModule (copy), FFlagExpChatUseChannelTabsStore (copy)
	local AllChannelTab = if TargetTextChannel then AllChannelTabs[TargetTextChannel.Name] else nil
	
	if AllChannelTab == nil then
		return false
	end
	local Count = 0
	
	for _ in pairs(AllChannelTabs) do
		Count += 1
	end
	local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
	
	if ChannelTabsConfiguration then
		local X = ChannelTabsConfiguration.AbsoluteSize.X
		
		return (if X < Count * ConfigModule.ChannelTabsSettings.MinTabWidth then math.floor((X - ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth) / ConfigModule.ChannelTabsSettings.MinTabWidth) else Count or math.floor((X - ConfigModule.ChannelTabsSettings.DropdownIconContainerWidth) / ConfigModule.ChannelTabsSettings.MinTabWidth)) < (if FFlagExpChatUseChannelTabsStore then AllChannelTab.tabIndex else AllChannelTab.TabIndex)
	else
		return false
	end
end

return function(p1, p2)
	-- upvalues: Analytics (copy), TextChatService (copy), GetTransparencyStoreModule (copy), ChatInputBarConfigurationEnabledModule (copy), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy), shouldReorderTabs (copy), FFlagExpChatTabShortcutNav (copy), IsStickyTabRestoreEnabledModule (copy), FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy), TargetTextChannelPropertyChangedFunction (copy), DevTextBoxEnabledChangedModule (copy), GetEnableChatInputBarConfigurationAutocompleteEnabledModule (copy), UserInputService (copy), IsTenFootInterfaceFunction (copy), FFlagExpChatUseChatConfigStore (copy), GetChatConfigurationStoreModule (copy), ChatInputBarSettingsChangedModule (copy), ChatWindowConfigurationEnabledModule (copy), ChatLayoutHorizontalAlignmentChangedModule (copy), ChatLayoutVerticalAlignmentChangedModule (copy), ChatWindowSettingsChangedModule (copy), BubbleChatSettingsChangedModule (copy), SetUpBubbleChatConfigurationChildrenModule (copy), Players (copy), LocalTextChannelParticipantAddedModule (copy), Callback (ref), SyncFriendsTabVisibilityModule (copy), ChannelTabsConfigurationEnabledModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetMessagesStoreModule (copy), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (copy), ChannelTabsSettingsChangedModule (copy), ConfigurationObjectsLoadedModule (copy), isKeyboardKeyCodeSanitized (copy)
	if p2.analytics then
		Analytics.with(p2.analytics)
	end
	local function v43(p3, p4, p5)
		-- upvalues: Analytics (upval)
		local Hex = nil
		
		if type(p5) == "number" or type(p5) == "boolean" or typeof(p5) == "EnumItem" then
			Hex = tostring(p5)
		elseif typeof(p5) == "Color3" then
			Hex = p5:ToHex()
		else
			if typeof(p5) ~= "Font" then return end
			Hex = tostring((string.gsub(p5.Family, "rbxasset://fonts/families/", ""))) .. " " .. tostring(p5.Weight) .. " " .. tostring(p5.Style)
		end
		assert(Hex, "should exist")
		Analytics.FireClientAnalyticsWithEventName(p3, { [p4] = Hex })
	end
	
	local Flag = false
	
	local function v45()
		-- upvalues: TextChatService (upval), GetTransparencyStoreModule (upval), p1 (copy), ChatInputBarConfigurationEnabledModule (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), shouldReorderTabs (upval), FFlagExpChatTabShortcutNav (upval), IsStickyTabRestoreEnabledModule (upval), Flag (ref), FFlagExpChatGlobalTabDefaultModule (upval), IsGlobalTabFirstModule (upval), TargetTextChannelPropertyChangedFunction (upval), p2 (copy), DevTextBoxEnabledChangedModule (upval), GetEnableChatInputBarConfigurationAutocompleteEnabledModule (upval), UserInputService (upval), v43 (copy), IsTenFootInterfaceFunction (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), ChatInputBarSettingsChangedModule (upval), isKeyboardKeyCodeSanitized (upval)
		local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
		local Label = {}
		
		if not ChatInputBarConfiguration then
			return {}
		end
		local TransparencyStoreModule = GetTransparencyStoreModule(false)
		p1:dispatch(ChatInputBarConfigurationEnabledModule(ChatInputBarConfiguration.Enabled))
		
		if ChatInputBarConfiguration.Enabled then
			TransparencyStoreModule.resetAllTransparency()
		end
		ChatInputBarConfiguration:GetPropertyChangedSignal("Enabled"):Connect(function()
			-- upvalues: p1 (upval), ChatInputBarConfigurationEnabledModule (upval), ChatInputBarConfiguration (copy), TransparencyStoreModule (copy)
			p1:dispatch(ChatInputBarConfigurationEnabledModule(ChatInputBarConfiguration.Enabled))
			
			if ChatInputBarConfiguration.Enabled then
				TransparencyStoreModule.resetAllTransparency()
			end
		end)
		ChatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel"):Connect(function()
			-- upvalues: ChatInputBarConfiguration (copy), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), p1 (upval), shouldReorderTabs (upval), FFlagExpChatTabShortcutNav (upval), IsStickyTabRestoreEnabledModule (upval), Flag (upval), FFlagExpChatGlobalTabDefaultModule (upval), IsGlobalTabFirstModule (upval), TargetTextChannelPropertyChangedFunction (upval)
			local TargetTextChannel = ChatInputBarConfiguration.TargetTextChannel
			local ShouldReorderTabs = shouldReorderTabs(if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getChannelTabsState(false).allChannelTabs else p1:getState().ChannelTabs.allChannelTabs, TargetTextChannel)
			
			if FFlagExpChatTabShortcutNav and ShouldReorderTabs and TargetTextChannel ~= nil and (if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getChannelTabsState(false).selectedTabName else p1:getState().ChannelTabs.selectedTabName) == TargetTextChannel.Name then
				ShouldReorderTabs = false
			end
			if if IsStickyTabRestoreEnabledModule() then Flag else FFlagExpChatGlobalTabDefaultModule and (Flag and IsGlobalTabFirstModule()) then
				Flag = false
				local HasUserSelectedTab = nil
				local SelectedTabName = nil
				
				if FFlagExpChatUseChannelTabsStore then
					local ChannelTabsState = GetChannelTabsStoreModule(false).getChannelTabsState(false)
					HasUserSelectedTab = ChannelTabsState.hasUserSelectedTab
					SelectedTabName = ChannelTabsState.selectedTabName
				else
					local ChannelTabs = p1:getState().ChannelTabs
					HasUserSelectedTab = ChannelTabs ~= nil and ChannelTabs.hasUserSelectedTab
					SelectedTabName = if ChannelTabs == nil then nil else ChannelTabs.selectedTabName
				end
				if if IsStickyTabRestoreEnabledModule() then HasUserSelectedTab or FFlagExpChatGlobalTabDefaultModule and (IsGlobalTabFirstModule() and SelectedTabName == "RBXGlobal") else not HasUserSelectedTab and SelectedTabName == "RBXGlobal" then
					if IsStickyTabRestoreEnabledModule() then
						ChatInputBarConfiguration.TargetTextChannel = if SelectedTabName then p1:getState().TextChannels.allTextChannels[SelectedTabName] else nil
					end
					return
				end
			end
			p1:dispatch(TargetTextChannelPropertyChangedFunction(TargetTextChannel, ShouldReorderTabs))
			
			if FFlagExpChatUseChannelTabsStore then
				GetChannelTabsStoreModule(false).setTargetChannel(TargetTextChannel and TargetTextChannel.Name, ShouldReorderTabs)
			end
		end)
		
		if p2.defaultTargetTextChannel then
			ChatInputBarConfiguration.TargetTextChannel = p2.defaultTargetTextChannel
		elseif TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
			game:GetService("Chat"):GetPropertyChangedSignal("IsAutoMigrated"):Once(function()
				-- upvalues: TextChatService (upval), IsStickyTabRestoreEnabledModule (upval), ChatInputBarConfiguration (copy), Flag (upval), FFlagExpChatGlobalTabDefaultModule (upval)
				local RBXGeneral = TextChatService:FindFirstChild("RBXGeneral", true)
				
				if RBXGeneral and RBXGeneral:IsA("TextChannel") then
					if IsStickyTabRestoreEnabledModule() then
						Flag = not (ChatInputBarConfiguration.TargetTextChannel == RBXGeneral)
					elseif FFlagExpChatGlobalTabDefaultModule then
						Flag = true
					end
					ChatInputBarConfiguration.TargetTextChannel = RBXGeneral
				end
			end)
		end
		p1:dispatch(DevTextBoxEnabledChangedModule(ChatInputBarConfiguration.TextBox ~= nil))
		ChatInputBarConfiguration:GetPropertyChangedSignal("TextBox"):Connect(function()
			-- upvalues: p1 (upval), DevTextBoxEnabledChangedModule (upval), ChatInputBarConfiguration (copy)
			p1:dispatch(DevTextBoxEnabledChangedModule(ChatInputBarConfiguration.TextBox ~= nil))
		end)
		p1.changed:connect(function(Value, p3)
			-- upvalues: ChatInputBarConfiguration (copy)
			if Value.TextChannels ~= p3.TextChannels and Value.TextChannels.targetTextChannel ~= p3.TextChannels.targetTextChannel then
				ChatInputBarConfiguration.TargetTextChannel = Value.TextChannels.targetTextChannel
			end
		end)
		local List = {
			"BackgroundTransparency", "BackgroundColor3", "TextSize", "TextColor3",
			"TextStrokeColor3", "TextStrokeTransparency", "FontFace", "PlaceholderColor3",
			"KeyboardKeyCode"
		}
		
		if GetEnableChatInputBarConfigurationAutocompleteEnabledModule() and ChatInputBarConfiguration.AutocompleteEnabled ~= nil then
			table.insert(List, "AutocompleteEnabled")
		end
		for _, Value in ipairs(List) do
			if ChatInputBarConfiguration[Value] then
				local ChatInputBarSetting = ChatInputBarConfiguration[Value]
				
				if Value == "KeyboardKeyCode" then
					local IsKeyboardKeyCodeSanitized: boolean = isKeyboardKeyCodeSanitized(ChatInputBarSetting)
					if not IsKeyboardKeyCodeSanitized then
						ChatInputBarConfiguration.KeyboardKeyCode = Enum.KeyCode.Slash
						Label[Value] = Enum.KeyCode.Slash
						continue
					end
				end
				Label[Value] = ChatInputBarSetting
				v43("ChatInputBarConfigurationLoaded", Value, ChatInputBarSetting)
			end
		end
		if IsTenFootInterfaceFunction() then
			Label.TextSize = math.floor(0.5 + Label.TextSize * 1.5)
		end
		ChatInputBarConfiguration.Changed:Connect(function(Property)
			-- upvalues: ChatInputBarConfiguration (copy), UserInputService (upval), p1 (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), ChatInputBarSettingsChangedModule (upval), v43 (upval), isKeyboardKeyCodeSanitized (upval)
			local ChatInputBarSetting = ChatInputBarConfiguration[Property]
			
			if Property == "KeyboardKeyCode" then
				local IsKeyboardKeyCodeSanitized: boolean = isKeyboardKeyCodeSanitized(ChatInputBarSetting)
				if not IsKeyboardKeyCodeSanitized then
					ChatInputBarConfiguration.KeyboardKeyCode = p1:getState().ChatLayout.ChatInputBarSettings.KeyboardKeyCode
					
					return
				end
			end
			if FFlagExpChatUseChatConfigStore then
				GetChatConfigurationStoreModule(false).setChatInputBarProperty(Property, ChatInputBarSetting)
			else
				p1:dispatch(ChatInputBarSettingsChangedModule(Property, ChatInputBarSetting))
			end
			v43("ChatInputBarConfigurationChanged", Property, ChatInputBarSetting)
		end)
		
		return Label
	end
	
	local function v46()
		-- upvalues: TextChatService (upval), v43 (copy), IsTenFootInterfaceFunction (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), p1 (copy), BubbleChatSettingsChangedModule (upval), SetUpBubbleChatConfigurationChildrenModule (upval)
		local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")
		local Label = {}
		
		if not BubbleChatConfiguration then
			return {}
		end
		for i, Value in ipairs({
			"Enabled", "AdorneeName", "BubbleDuration", "BubblesSpacing",
			"VerticalStudsOffset", "LocalPlayerStudsOffset", "MinimizeDistance",
			"MaxDistance", "BackgroundColor3", "TextColor3", "TextSize", "FontFace",
			"MaxBubbles", "TailVisible", "BackgroundTransparency"
		}) do
			if BubbleChatConfiguration[Value] ~= nil then
				local BubbleChatSetting = BubbleChatConfiguration[Value]
				Label[Value] = BubbleChatSetting
				v43("BubbleChatConfigurationLoaded", Value, BubbleChatSetting)
			end
		end
		if IsTenFootInterfaceFunction() then
			Label.TextSize = math.floor(0.5 + Label.TextSize * 1.5)
		end
		BubbleChatConfiguration.Changed:Connect(function(Property)
			-- upvalues: BubbleChatConfiguration (copy), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), p1 (upval), BubbleChatSettingsChangedModule (upval), v43 (upval)
			local BubbleChatSetting = BubbleChatConfiguration[Property]
			
			if FFlagExpChatUseChatConfigStore then
				GetChatConfigurationStoreModule(false).setBubbleChatProperty(Property, BubbleChatSetting)
			else
				p1:dispatch(BubbleChatSettingsChangedModule(Property, BubbleChatSetting))
			end
			v43("BubbleChatConfigurationChanged", Property, BubbleChatSetting)
		end)
		local SetUpBubbleChatConfigurationChildrenModuleResult = SetUpBubbleChatConfigurationChildrenModule(p1)
		
		for i, Value in pairs(SetUpBubbleChatConfigurationChildrenModuleResult) do
			if Value then
				Label[i] = SetUpBubbleChatConfigurationChildrenModuleResult[i]
			end
		end
		return Label
	end
	
	local function v47()
		-- upvalues: Players (upval), TextChatService (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), p1 (copy), LocalTextChannelParticipantAddedModule (upval)
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then return end
		for _, TextSource in TextChatService:GetDescendants() do
			if TextSource:IsA("TextSource") and TextSource.UserId == LocalPlayer.UserId then
				local Parent = TextSource.Parent
				
				if Parent and Parent:IsA("TextChannel") then
					if FFlagExpChatUseChannelTabsStore then
						GetChannelTabsStoreModule(false).handleLocalTextChannelParticipantAdded(Parent)
					else
						p1:dispatch(LocalTextChannelParticipantAddedModule(Parent))
					end
				end
			end
		end
	end
	
	local function v48()
		-- upvalues: TextChatService (upval), Callback (upval), SyncFriendsTabVisibilityModule (upval), p1 (copy), ChannelTabsConfigurationEnabledModule (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), GetMessagesStoreModule (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (upval), v47 (copy), v43 (copy), IsTenFootInterfaceFunction (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), ChannelTabsSettingsChangedModule (upval)
		local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
		local Label = {}
		
		if Callback then
			Callback()
		end
		Callback = SyncFriendsTabVisibilityModule(p1)
		
		if not ChannelTabsConfiguration then
			return {}
		end
		p1:dispatch(ChannelTabsConfigurationEnabledModule(ChannelTabsConfiguration.Enabled))
		
		if GetFFlagTextChatEnableUniverseChatTabsFunction() then
			local MessagesStoreModule = GetMessagesStoreModule(false)
			
			if MessagesStoreModule then
				MessagesStoreModule.setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
			end
		end
		if FFlagExpChatUseChannelTabsStore then
			GetChannelTabsStoreModule(false).setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
		end
		ChannelTabsConfiguration:GetPropertyChangedSignal("Enabled"):Connect(function()
			-- upvalues: p1 (upval), ChannelTabsConfigurationEnabledModule (upval), ChannelTabsConfiguration (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), GetMessagesStoreModule (upval), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStoreModule (upval), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (upval), v47 (upval)
			p1:dispatch(ChannelTabsConfigurationEnabledModule(ChannelTabsConfiguration.Enabled))
			
			if GetFFlagTextChatEnableUniverseChatTabsFunction() then
				local MessagesStoreModule = GetMessagesStoreModule(false)
				
				if MessagesStoreModule then
					MessagesStoreModule.setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
				end
			end
			if FFlagExpChatUseChannelTabsStore then
				GetChannelTabsStoreModule(false).setChannelTabsConfigurationEnabled(ChannelTabsConfiguration.Enabled)
			end
			if GetFFlagExpChatFixChannelTabsMidExperienceToggleModule() and GetFFlagTextChatEnableUniverseChatTabsFunction() and ChannelTabsConfiguration.Enabled then
				v47()
			end
		end)
		
		for _, Value in ipairs({
			"BackgroundTransparency", "BackgroundColor3", "HoverBackgroundColor3",
			"FontFace", "TextSize", "TextColor3", "SelectedTabTextColor3",
			"TextStrokeColor3", "TextStrokeTransparency"
		}) do
			if ChannelTabsConfiguration[Value] then
				local ChannelTabsSetting = ChannelTabsConfiguration[Value]
				Label[Value] = ChannelTabsSetting
				v43("ChannelTabsConfigurationLoaded", Value, ChannelTabsSetting)
			end
		end
		if IsTenFootInterfaceFunction() then
			Label.TextSize = math.floor(0.5 + Label.TextSize * 1.5)
		end
		ChannelTabsConfiguration.Changed:Connect(function(Property)
			-- upvalues: ChannelTabsConfiguration (copy), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), p1 (upval), ChannelTabsSettingsChangedModule (upval), v43 (upval)
			local ChannelTabsSetting = ChannelTabsConfiguration[Property]
			
			if FFlagExpChatUseChatConfigStore then
				GetChatConfigurationStoreModule(false).setChannelTabsProperty(Property, ChannelTabsSetting)
			else
				p1:dispatch(ChannelTabsSettingsChangedModule(Property, ChannelTabsSetting))
			end
			v43("ChannelTabsConfigurationChanged", Property, ChannelTabsSetting)
		end)
		
		return Label
	end
	
	local ChatWindowSettings = (function()
		-- upvalues: TextChatService (upval), p1 (copy), ChatWindowConfigurationEnabledModule (upval), ChatLayoutHorizontalAlignmentChangedModule (upval), ChatLayoutVerticalAlignmentChangedModule (upval), v43 (copy), IsTenFootInterfaceFunction (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), ChatWindowSettingsChangedModule (upval)
		local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		local Label = {}
		
		if not ChatWindowConfiguration then
			return {}
		end
		p1:dispatch(ChatWindowConfigurationEnabledModule(ChatWindowConfiguration.Enabled))
		ChatWindowConfiguration:GetPropertyChangedSignal("Enabled"):Connect(function()
			-- upvalues: p1 (upval), ChatWindowConfigurationEnabledModule (upval), ChatWindowConfiguration (copy)
			p1:dispatch(ChatWindowConfigurationEnabledModule(ChatWindowConfiguration.Enabled))
		end)
		p1:dispatch(ChatLayoutHorizontalAlignmentChangedModule(ChatWindowConfiguration.HorizontalAlignment))
		ChatWindowConfiguration:GetPropertyChangedSignal("HorizontalAlignment"):Connect(function()
			-- upvalues: p1 (upval), ChatLayoutHorizontalAlignmentChangedModule (upval), ChatWindowConfiguration (copy)
			p1:dispatch(ChatLayoutHorizontalAlignmentChangedModule(ChatWindowConfiguration.HorizontalAlignment))
		end)
		p1:dispatch(ChatLayoutVerticalAlignmentChangedModule(ChatWindowConfiguration.VerticalAlignment))
		ChatWindowConfiguration:GetPropertyChangedSignal("VerticalAlignment"):Connect(function()
			-- upvalues: p1 (upval), ChatLayoutVerticalAlignmentChangedModule (upval), ChatWindowConfiguration (copy)
			p1:dispatch(ChatLayoutVerticalAlignmentChangedModule(ChatWindowConfiguration.VerticalAlignment))
		end)
		
		for _, Value in ipairs({
			"BackgroundColor3", "BackgroundTransparency", "FontFace", "TextColor3",
			"TextSize", "TextStrokeColor3", "TextStrokeTransparency", "HeightScale",
			"WidthScale", "HorizontalAlignment", "VerticalAlignment"
		}) do
			if ChatWindowConfiguration[Value] then
				local ChatWindowSetting = ChatWindowConfiguration[Value]
				Label[Value] = ChatWindowSetting
				v43("ChatWindowConfigurationLoaded", Value, ChatWindowSetting)
			end
		end
		if IsTenFootInterfaceFunction() then
			Label.TextSize = math.floor(0.5 + Label.TextSize * 1.5)
		end
		ChatWindowConfiguration.Changed:Connect(function(Property)
			-- upvalues: ChatWindowConfiguration (copy), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), p1 (upval), ChatWindowSettingsChangedModule (upval), v43 (upval)
			local ChatWindowSetting = ChatWindowConfiguration[Property]
			
			if FFlagExpChatUseChatConfigStore then
				GetChatConfigurationStoreModule(false).setChatWindowProperty(Property, ChatWindowSetting)
			else
				p1:dispatch(ChatWindowSettingsChangedModule(Property, ChatWindowSetting))
			end
			v43("ChatWindowConfigurationChanged", Property, ChatWindowSetting)
		end)
		
		return Label
	end)()
	local BubbleChatSettings = v46()
	local ChatInputBarSettings = v45()
	local ChannelTabsSettings = v48()
	
	if FFlagExpChatUseChatConfigStore then
		local ChatConfigurationStoreModule = GetChatConfigurationStoreModule(false)
		ChatConfigurationStoreModule.mergeBubbleChatSettings(BubbleChatSettings)
		ChatConfigurationStoreModule.mergeChatWindowSettings(ChatWindowSettings)
		ChatConfigurationStoreModule.mergeChatInputBarSettings(ChatInputBarSettings)
		ChatConfigurationStoreModule.mergeChannelTabsSettings(ChannelTabsSettings)
	else
		p1:dispatch(ConfigurationObjectsLoadedModule({
			bubbleChatSettings = BubbleChatSettings,
			chatWindowSettings = ChatWindowSettings,
			chatInputBarSettings = ChatInputBarSettings,
			channelTabsSettings = ChannelTabsSettings
		}))
	end
end