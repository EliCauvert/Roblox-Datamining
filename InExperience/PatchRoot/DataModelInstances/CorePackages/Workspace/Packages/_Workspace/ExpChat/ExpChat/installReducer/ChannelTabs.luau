-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ShouldRenderTextChannelInDefaultWindowFunction = ExpChatSharedModule.shouldRenderTextChannelInDefaultWindow
local GetTextChannelDisplayModeFunction = ExpChatSharedModule.getTextChannelDisplayMode
local SharedFlagsModule = require(Parent.SharedFlags)
local NewResult = ExpChatSharedModule.Logger:new("ExpChat/Reducers/" .. script.Name)
local Actions = ExpChat.Actions
local LocalTextChannelParticipantAddedModule = require(Actions.LocalTextChannelParticipantAdded)
local LocalTextChannelParticipantRemoved = ExpChatSharedModule.Actions.LocalTextChannelParticipantRemoved
local TextChannelRemoved = ExpChatSharedModule.Actions.TextChannelRemoved
local TargetTextChannelPropertyChanged = ExpChatSharedModule.Actions.TargetTextChannelPropertyChanged
local TextChatChannelSelected = ExpChatSharedModule.Actions.TextChatChannelSelected
local IncomingMessageReceivedModule = require(Actions.IncomingMessageReceived)
local UniverseChatSystemMessageAddedModule = require(Actions.UniverseChatSystemMessageAdded)
local UniverseChatChannelAddedModule = require(Actions.UniverseChatChannelAdded)
local UniverseChatChannelSelected = ExpChatSharedModule.Actions.UniverseChatChannelSelected
local FriendsChatChannelAddedModule = require(Actions.FriendsChatChannelAdded)
local FriendsChatChannelRemovedModule = require(Actions.FriendsChatChannelRemoved)
local FriendsChatChannelSelected = ExpChatSharedModule.Actions.FriendsChatChannelSelected
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local MarkChannelUnreadForSystemMessageModule = require(Actions.MarkChannelUnreadForSystemMessage)
local MarkChannelUnreadForIncomingMessageModule = require(Actions.MarkChannelUnreadForIncomingMessage)
local SetChannelUnreadStatusModule = require(Actions.SetChannelUnreadStatus)
local FFlagExpChatUnreadTabIndicatorV2WindowModule = require(ExpChat.Flags.FFlagExpChatUnreadTabIndicatorV2Window)
local GetFFlagExpChatFixChannelTabsMidExperienceToggleModule = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlagsModule.FFlagExpChatFriendsTabRequireDefaultChannels
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction = ExpChatSharedModule.Flags.GetFFlagExpChatSuppressWelcomeMessageTabUnread
local ChannelTabsConfigurationEnabledModule = require(Actions.ChannelTabsConfigurationEnabled)
local ShouldSuppressUnreadForTabMetadataModule = require(ExpChat.shouldSuppressUnreadForTabMetadata)
local IsGlobalTabFirstModule = require(ExpChat.isGlobalTabFirst)
local GetDefaultTabNameModule = require(ExpChat.getDefaultTabName)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatStickyTabs = SharedFlagsModule.FFlagExpChatStickyTabs
local IsUserSelectedTabTrackedModule = require(ExpChat.isUserSelectedTabTracked)
local CanReplaceUserSelectedTabModule = require(ExpChat.canReplaceUserSelectedTab)

local function insertTabAndReorder(AllChannelTabs, FriendsChatInfo)
	-- upvalues: Dictionary (copy)
	local Map = { [FriendsChatInfo.Name] = FriendsChatInfo }
	
	for i, AllChannelTab in AllChannelTabs do
		Map = Dictionary.join(Map, {
			[i] = Dictionary.set(AllChannelTabs[i], "TabIndex", AllChannelTab.TabIndex < FriendsChatInfo.TabIndex and AllChannelTab.TabIndex or AllChannelTab.TabIndex + 1)
		})
	end
	return Map
end

local function hasFriendsTab(p1): boolean --[[ Line: 93 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: FriendsChatTabNameModule (copy)
	return p1[FriendsChatTabNameModule] ~= nil
end

local function priorityTabCount(AllChannelTabs): number --[[ Line: 99 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FriendsChatTabNameModule (copy), hasFriendsTab (copy)
	local HasRBXGeneral = AllChannelTabs.RBXGeneral ~= nil
	local HasRBXGlobal: boolean = GetFFlagTextChatEnableUniverseChatTabsFunction() and AllChannelTabs.RBXGlobal ~= nil
	local HasFriendsTab: boolean = hasFriendsTab(AllChannelTabs)
	
	return (if HasRBXGeneral then 1 else 0) + (if HasRBXGlobal then 1 else 0) + (if HasFriendsTab then 1 else 0)
end

local function nextDeveloperTabIndex(p1): number
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FriendsChatTabNameModule (copy), hasFriendsTab (copy), priorityTabCount (copy)
	return priorityTabCount(p1) + 1
end

local function getPlatformTabIndex(p1, p2): number
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy)
	return if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then if p1 == "RBXGlobal" then 1 elseif p2.RBXGlobal then 2 else 1 elseif p1 == "RBXGeneral" then 1 elseif p2.RBXGeneral then 2 else 1
end

local function getFriendsTabIndex(p1): number
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy)
	local HasRBXGeneral = p1.RBXGeneral ~= nil
	local HasRBXGlobal: boolean = GetFFlagTextChatEnableUniverseChatTabsFunction() and p1.RBXGlobal ~= nil
	
	return (if HasRBXGeneral then 1 else 0) + 1 + (if HasRBXGlobal then 1 else 0)
end

local function removeTabAndReorder(AllChannelTabs, AllChannelTab)
	-- upvalues: Dictionary (copy)
	if AllChannelTab == nil then
		return AllChannelTabs
	end
	local JoinResult = {}
	
	for i, AllChannelTab1 in AllChannelTabs do
		if i ~= AllChannelTab.Name then
			JoinResult = Dictionary.join(JoinResult, {
				[i] = Dictionary.set(AllChannelTabs[i], "TabIndex", AllChannelTab1.TabIndex < AllChannelTab.TabIndex and AllChannelTab1.TabIndex or AllChannelTab1.TabIndex - 1)
			})
		end
	end
	return JoinResult
end

local function removeChannelTab(p1, ChannelName)
	-- upvalues: removeTabAndReorder (copy), FFlagExpChatGlobalTabDefaultModule (copy), GetDefaultTabNameModule (copy), Dictionary (copy), IsUserSelectedTabTrackedModule (copy)
	local AllChannelTab = p1.allChannelTabs[ChannelName]
	
	if AllChannelTab == nil then
		return p1
	else
		local RemoveTabAndReorderResult = removeTabAndReorder(p1.allChannelTabs, AllChannelTab)
		local DefaultTabNameModule = if AllChannelTab.Name == p1.selectedTabName then if FFlagExpChatGlobalTabDefaultModule then GetDefaultTabNameModule(RemoveTabAndReorderResult) elseif RemoveTabAndReorderResult.RBXGeneral then "RBXGeneral" else nil else p1.selectedTabName
		local RemoveTabAndReorderResultEntry = DefaultTabNameModule and RemoveTabAndReorderResult[DefaultTabNameModule]
		
		return {
			allChannelTabs = if RemoveTabAndReorderResultEntry then Dictionary.join(RemoveTabAndReorderResult, {
				[DefaultTabNameModule] = Dictionary.join(RemoveTabAndReorderResult[DefaultTabNameModule], { HasUnreadMessages = false })
			}) else RemoveTabAndReorderResult,
			selectedTabName = DefaultTabNameModule,
			channelTabsConfigurationEnabled = p1.channelTabsConfigurationEnabled,
			hasUserSelectedTab = if IsUserSelectedTabTrackedModule() then p1.hasUserSelectedTab else nil
		}
	end
end

local function onChannelRemoved(p1, TextChannel) --[[ Line: 189 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: removeChannelTab (copy)
	return (removeChannelTab(p1, TextChannel.Name))
end

local function handleIncomingMessageReceived(p1, p2)
	-- upvalues: NewResult (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction (copy), ShouldSuppressUnreadForTabMetadataModule (copy), Dictionary (copy)
	NewResult:trace("IncomingMessageReceived dispatched")
	local ChannelNameOverride = if GetFFlagTextChatEnableUniverseChatTabsFunction() and p2.channelNameOverride then p2.channelNameOverride elseif p2.textChatMessage.TextChannel then if p2.textChatMessage.TextChannel.Name == "RBXSystem" then "RBXGeneral" else p2.textChatMessage.TextChannel.Name else nil
	local AllChannelTab = p1.allChannelTabs[ChannelNameOverride]
	
	if AllChannelTab == nil then
		return p1
	elseif p2.isSenderLocalPlayer or AllChannelTab.Name == p1.selectedTabName then
		return p1
	elseif GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction() and ShouldSuppressUnreadForTabMetadataModule(p2.textChatMessage.Metadata) then
		return p1
	else
		return Dictionary.join(p1, {
			allChannelTabs = Dictionary.join(p1.allChannelTabs, {
				[AllChannelTab.Name] = Dictionary.join(AllChannelTab, { HasUnreadMessages = true })
			})
		})
	end
end

local function handleUniverseChatSystemMessageAdded(p1, p2)
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction (copy), ShouldSuppressUnreadForTabMetadataModule (copy), Dictionary (copy)
	if not GetFFlagTextChatEnableUniverseChatTabsFunction() then
		return p1
	end
	local AllChannelTab = p1.allChannelTabs[p2.channelNameOverride]
	
	if AllChannelTab == nil then
		return p1
	elseif AllChannelTab.Name == p1.selectedTabName then
		return p1
	elseif GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction() and ShouldSuppressUnreadForTabMetadataModule(p2.metadata or "") then
		return p1
	else
		return Dictionary.join(p1, {
			allChannelTabs = Dictionary.join(p1.allChannelTabs, {
				[AllChannelTab.Name] = Dictionary.join(AllChannelTab, { HasUnreadMessages = true })
			})
		})
	end
end

local function pruneNonSpecialTabs(AllChannelTabs)
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), Dictionary (copy), IsGlobalTabFirstModule (copy), FriendsChatTabNameModule (copy), hasFriendsTab (copy)
	local T = {}
	local HasRBXGeneral = AllChannelTabs.RBXGeneral ~= nil
	
	if HasRBXGeneral then
		if FFlagExpChatGlobalTabDefaultModule then
			T.RBXGeneral = Dictionary.set(AllChannelTabs.RBXGeneral, "TabIndex", if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() and AllChannelTabs.RBXGlobal then 2 else 1)
		else
			T.RBXGeneral = Dictionary.set(AllChannelTabs.RBXGeneral, "TabIndex", 1)
		end
	end
	if AllChannelTabs.RBXGlobal ~= nil then
		if FFlagExpChatGlobalTabDefaultModule then
			T.RBXGlobal = Dictionary.set(AllChannelTabs.RBXGlobal, "TabIndex", if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then 1 elseif AllChannelTabs.RBXGeneral then 2 else 1)
		else
			T.RBXGlobal = Dictionary.set(AllChannelTabs.RBXGlobal, "TabIndex", if HasRBXGeneral then 2 else 1)
		end
	end
	if hasFriendsTab(AllChannelTabs) then
		T[FriendsChatTabNameModule] = AllChannelTabs[FriendsChatTabNameModule]
	end
	return T
end

local function isDefaultTabOnlyMode(p1): boolean --[[ Line: 312 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy)
	return if GetFFlagTextChatEnableUniverseChatTabsFunction() then not p1.channelTabsConfigurationEnabled else FFlagExpChatFriendsTabRequireDefaultChannels and not p1.channelTabsConfigurationEnabled
end

local function selectTextChannelTabByName(JoinResult, ChannelName, ShouldReorderTabs)
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FriendsChatTabNameModule (copy), Dictionary (copy), insertTabAndReorder (copy), removeTabAndReorder (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy), isDefaultTabOnlyMode (copy), hasFriendsTab (copy), priorityTabCount (copy)
	if ChannelName and JoinResult.allChannelTabs[ChannelName] then
		local AllChannelTab = JoinResult.allChannelTabs[ChannelName]
		local TabIndex = AllChannelTab.TabIndex
		
		if ShouldReorderTabs then
			if AllChannelTab.Name == "RBXGeneral" then
				if FFlagExpChatGlobalTabDefaultModule then
					local AllChannelTabs = JoinResult.allChannelTabs
					TabIndex = if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() and AllChannelTabs.RBXGlobal then 2 else 1
				else
					TabIndex = 1
				end
			elseif GetFFlagTextChatEnableUniverseChatTabsFunction() and AllChannelTab.Name == "RBXGlobal" then
				if FFlagExpChatGlobalTabDefaultModule then
					local AllChannelTabs = JoinResult.allChannelTabs
					TabIndex = if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then 1 elseif AllChannelTabs.RBXGeneral then 2 else 1
				else
					TabIndex = if JoinResult.allChannelTabs.RBXGeneral then 2 else 1
				end
			else
				local AllChannelTabs = JoinResult.allChannelTabs
				TabIndex = priorityTabCount(AllChannelTabs) + 1
			end
		end
		local JoinResult1 = Dictionary.join(AllChannelTab, { HasUnreadMessages = false, TabIndex = TabIndex })
		
		return Dictionary.join(JoinResult, {
			allChannelTabs = insertTabAndReorder(removeTabAndReorder(JoinResult.allChannelTabs, AllChannelTab), JoinResult1),
			selectedTabName = AllChannelTab.Name
		})
	elseif isDefaultTabOnlyMode(JoinResult) then
		return JoinResult
	else
		return Dictionary.join(JoinResult, { selectedTabName = ChannelName })
	end
end

return RoduxModule.createReducer({
	selectedTabName = nil,
	channelTabsConfigurationEnabled = false,
	hasUserSelectedTab = false,
	allChannelTabs = {}
}, {
	[ChannelTabsConfigurationEnabledModule.name] = function(p1, p2)
		-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (copy), Dictionary (copy), pruneNonSpecialTabs (copy), FFlagExpChatGlobalTabDefaultModule (copy), GetDefaultTabNameModule (copy), IsUserSelectedTabTrackedModule (copy)
		if not GetFFlagTextChatEnableUniverseChatTabsFunction() then
			return p1
		end
		if not GetFFlagExpChatFixChannelTabsMidExperienceToggleModule() or p2.enabled then
			return Dictionary.join(p1, { channelTabsConfigurationEnabled = p2.enabled })
		end
		local PruneNonSpecialTabsResult = pruneNonSpecialTabs(p1.allChannelTabs)
		local SelectedTabName = p1.selectedTabName
		
		if SelectedTabName == nil or PruneNonSpecialTabsResult[SelectedTabName] == nil then
			SelectedTabName = if FFlagExpChatGlobalTabDefaultModule then GetDefaultTabNameModule(PruneNonSpecialTabsResult) or (if PruneNonSpecialTabsResult.RBXGlobal then "RBXGlobal" else nil) elseif PruneNonSpecialTabsResult.RBXGeneral then "RBXGeneral" elseif PruneNonSpecialTabsResult.RBXGlobal then "RBXGlobal" else nil
		end
		if SelectedTabName and PruneNonSpecialTabsResult[SelectedTabName] then
			PruneNonSpecialTabsResult = Dictionary.join(PruneNonSpecialTabsResult, {
				[SelectedTabName] = Dictionary.join(PruneNonSpecialTabsResult[SelectedTabName], { HasUnreadMessages = false })
			})
		end
		return {
			channelTabsConfigurationEnabled = false,
			allChannelTabs = PruneNonSpecialTabsResult,
			selectedTabName = SelectedTabName,
			hasUserSelectedTab = if IsUserSelectedTabTrackedModule() then p1.hasUserSelectedTab else nil
		}
	end,
	[LocalTextChannelParticipantAddedModule.name] = function(p1, p2)
		-- upvalues: NewResult (copy), ShouldRenderTextChannelInDefaultWindowFunction (copy), GetTextChannelDisplayModeFunction (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy), FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy), FriendsChatTabNameModule (copy), insertTabAndReorder (copy), CanReplaceUserSelectedTabModule (copy), Dictionary (copy), isDefaultTabOnlyMode (copy), hasFriendsTab (copy), priorityTabCount (copy)
		local Name = p2.textChannel.Name
		NewResult:trace("LocalTextChannelParticipantAdded dispatched: {}", Name)
		
		if p1.allChannelTabs[Name] ~= nil or Name == "RBXSystem" then
			return p1
		end
		if not ShouldRenderTextChannelInDefaultWindowFunction(p2.textChannel, GetTextChannelDisplayModeFunction()) then
			return p1
		end
		if isDefaultTabOnlyMode(p1) and Name ~= "RBXGeneral" then
			return p1
		end
		local TabIndex = nil
		if Name == "RBXGeneral" then
			if FFlagExpChatGlobalTabDefaultModule then
				local AllChannelTabs = p1.allChannelTabs
				TabIndex = if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() and AllChannelTabs.RBXGlobal then 2 else 1
			else
				TabIndex = 1
			end
		elseif GetFFlagTextChatEnableUniverseChatTabsFunction() and Name == "RBXGlobal" then
			if FFlagExpChatGlobalTabDefaultModule then
				local AllChannelTabs = p1.allChannelTabs
				TabIndex = if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then 1 elseif AllChannelTabs.RBXGeneral then 2 else 1
			else
				TabIndex = if p1.allChannelTabs.RBXGeneral then 2 else 1
			end
		else
			local AllChannelTabs = p1.allChannelTabs
			TabIndex = priorityTabCount(AllChannelTabs) + 1
		end
		local InsertTabAndReorderResult = insertTabAndReorder(p1.allChannelTabs, {
			HasUnreadMessages = false,
			Name = Name,
			TabIndex = TabIndex,
			Type = "TextChat"
		})
		
		if GetFFlagTextChatEnableUniverseChatTabsFunction() then
			local SelectedTabName = p1.selectedTabName
			local CanReplaceUserSelectedTabModule1 = CanReplaceUserSelectedTabModule(p1.hasUserSelectedTab)
			
			if CanReplaceUserSelectedTabModule1 and SelectedTabName == "RBXGlobal" and Name == "RBXGeneral" and (not FFlagExpChatGlobalTabDefaultModule or not IsGlobalTabFirstModule()) then
				SelectedTabName = "RBXGeneral"
			elseif CanReplaceUserSelectedTabModule1 and SelectedTabName == FriendsChatTabNameModule and (Name == "RBXGeneral" or Name == "RBXGlobal") then
				SelectedTabName = Name
			end
			return Dictionary.join(p1, {
				allChannelTabs = InsertTabAndReorderResult,
				selectedTabName = SelectedTabName
			})
		elseif Name == "RBXGeneral" and p1.selectedTabName == FriendsChatTabNameModule and CanReplaceUserSelectedTabModule(p1.hasUserSelectedTab) then
			return Dictionary.join(p1, {
				selectedTabName = "RBXGeneral",
				allChannelTabs = InsertTabAndReorderResult
			})
		else
			return Dictionary.join(p1, { allChannelTabs = InsertTabAndReorderResult })
		end
	end,
	[LocalTextChannelParticipantRemoved.name] = function(p1, p2)
		-- upvalues: NewResult (copy), removeChannelTab (copy), onChannelRemoved (copy)
		NewResult:trace("LocalTextChannelParticipantRemoved dispatched: {}", p2.textChannel.Name)
		
		return onChannelRemoved(p1, p2.textChannel)
	end,
	[TextChannelRemoved.name] = function(p1, p2)
		-- upvalues: NewResult (copy), removeChannelTab (copy), onChannelRemoved (copy)
		NewResult:trace("TextChannelRemoved dispatched: {}", p2.textChannel.Name)
		
		return onChannelRemoved(p1, p2.textChannel)
	end,
	[TargetTextChannelPropertyChanged.name] = function(p1, p2)
		-- upvalues: NewResult (copy), FFlagExpChatStickyTabs (copy), Dictionary (copy), selectTextChannelTabByName (copy)
		NewResult:trace("TargetTextChannelPropertyChanged dispatched")
		local Name = if p2.textChannel then p2.textChannel.Name else nil
		
		if FFlagExpChatStickyTabs then
			return selectTextChannelTabByName(if p2.isUserInitiated then Dictionary.join(p1, { hasUserSelectedTab = true }) else p1, Name, p2.shouldReorderTabs)
		else
			return selectTextChannelTabByName(p1, Name, p2.shouldReorderTabs)
		end
	end,
	[TextChatChannelSelected.name] = function(p1, p2)
		-- upvalues: NewResult (copy), IsUserSelectedTabTrackedModule (copy), selectTextChannelTabByName (copy), Dictionary (copy)
		NewResult:trace("TextChatChannelSelected dispatched: {}", p2.channelName)
		
		if IsUserSelectedTabTrackedModule() then
			return selectTextChannelTabByName(Dictionary.join(p1, { hasUserSelectedTab = true }), p2.channelName, p2.shouldReorderTabs)
		else
			return selectTextChannelTabByName(p1, p2.channelName, p2.shouldReorderTabs)
		end
	end,
	[IncomingMessageReceivedModule.name] = handleIncomingMessageReceived,
	[MarkChannelUnreadForIncomingMessageModule.name] = if FFlagExpChatUnreadTabIndicatorV2WindowModule then handleIncomingMessageReceived else nil,
	[UniverseChatSystemMessageAddedModule.name] = handleUniverseChatSystemMessageAdded,
	[MarkChannelUnreadForSystemMessageModule.name] = if FFlagExpChatUnreadTabIndicatorV2WindowModule then handleUniverseChatSystemMessageAdded else nil,
	[UniverseChatChannelAddedModule.name] = function(p1, p2)
		-- upvalues: NewResult (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy), insertTabAndReorder (copy), GetDefaultTabNameModule (copy), FriendsChatTabNameModule (copy), CanReplaceUserSelectedTabModule (copy), Dictionary (copy)
		NewResult:trace("UniverseChatChannelAdded dispatched: {}", p2.channelName)
		
		if p1.allChannelTabs[p2.channelName] ~= nil then
			return p1
		end
		local TabIndex = p2.tabIndex
		
		if GetFFlagTextChatEnableUniverseChatTabsFunction() and p2.channelName == "RBXGlobal" then
			if FFlagExpChatGlobalTabDefaultModule then
				local AllChannelTabs = p1.allChannelTabs
				TabIndex = if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then 1 elseif AllChannelTabs.RBXGeneral then 2 else 1
			else
				TabIndex = if p1.allChannelTabs.RBXGeneral then 2 else 1
			end
		end
		local InsertTabAndReorderResult = insertTabAndReorder(p1.allChannelTabs, {
			HasUnreadMessages = false,
			Name = p2.channelName,
			TabIndex = TabIndex,
			Type = "UniverseChat"
		})
		local SelectedTabName = nil
		
		if GetFFlagTextChatEnableUniverseChatTabsFunction() then
			SelectedTabName = p1.selectedTabName
			
			if SelectedTabName == nil then
				SelectedTabName = if FFlagExpChatGlobalTabDefaultModule then GetDefaultTabNameModule(InsertTabAndReorderResult) or p2.channelName elseif InsertTabAndReorderResult.RBXGeneral then "RBXGeneral" else p2.channelName
			elseif FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() and p2.channelName == "RBXGlobal" and not p1.hasUserSelectedTab then
				SelectedTabName = p2.channelName
			elseif SelectedTabName == FriendsChatTabNameModule and CanReplaceUserSelectedTabModule(p1.hasUserSelectedTab) then
				SelectedTabName = p2.channelName
			end
		else
			SelectedTabName = p1.selectedTabName or p2.channelName
		end
		return Dictionary.join(p1, {
			allChannelTabs = InsertTabAndReorderResult,
			selectedTabName = SelectedTabName
		})
	end,
	[FriendsChatChannelAddedModule.name] = function(p1, p2)
		-- upvalues: NewResult (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), insertTabAndReorder (copy), FFlagExpChatGlobalTabDefaultModule (copy), GetDefaultTabNameModule (copy), Dictionary (copy)
		NewResult:trace("FriendsChatChannelAdded dispatched: {}", p2.channelName)
		
		if p1.allChannelTabs[p2.channelName] ~= nil then
			return p1
		end
		local FriendsChatInfo = {
			HasUnreadMessages = false,
			Type = "FriendsChat",
			Name = p2.channelName,
			TabIndex = (if HasRBXGeneral then 1 else 0) + 1 + (if HasRBXGlobal then 1 else 0)
		}
		local AllChannelTabs = p1.allChannelTabs
		local HasRBXGeneral = AllChannelTabs.RBXGeneral ~= nil
		local HasRBXGlobal: boolean = GetFFlagTextChatEnableUniverseChatTabsFunction() and AllChannelTabs.RBXGlobal ~= nil
		local InsertTabAndReorderResult = insertTabAndReorder(p1.allChannelTabs, FriendsChatInfo)
		local SelectedTabName = p1.selectedTabName
		
		if SelectedTabName == nil then
			SelectedTabName = if FFlagExpChatGlobalTabDefaultModule then GetDefaultTabNameModule(InsertTabAndReorderResult) or p2.channelName elseif InsertTabAndReorderResult.RBXGeneral then "RBXGeneral" else p2.channelName
		end
		return Dictionary.join(p1, {
			allChannelTabs = InsertTabAndReorderResult,
			selectedTabName = SelectedTabName
		})
	end,
	[FriendsChatChannelRemovedModule.name] = function(p1, p2)
		-- upvalues: NewResult (copy), removeChannelTab (copy)
		NewResult:trace("FriendsChatChannelRemoved dispatched: {}", p2.channelName)
		
		return (removeChannelTab(p1, p2.channelName))
	end,
	[FriendsChatChannelSelected.name] = function(p1, p2)
		-- upvalues: NewResult (copy), FFlagExpChatStickyTabs (copy), Dictionary (copy)
		NewResult:trace("FriendsChatChannelSelected dispatched: {}", p2.channelName)
		
		if FFlagExpChatStickyTabs then
			return Dictionary.join(p1, {
				hasUserSelectedTab = true,
				selectedTabName = p2.channelName
			})
		else
			return Dictionary.join(p1, { selectedTabName = p2.channelName })
		end
	end,
	[SetChannelUnreadStatusModule.name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		local AllChannelTab = p1.allChannelTabs[p2.channelName]
		
		if AllChannelTab == nil then
			return p1
		else
			return Dictionary.join(p1, {
				allChannelTabs = Dictionary.join(p1.allChannelTabs, {
					[p2.channelName] = Dictionary.join(AllChannelTab, { HasUnreadMessages = p2.hasUnreadMessages })
				})
			})
		end
	end,
	[UniverseChatChannelSelected.name] = function(p1, p2)
		-- upvalues: NewResult (copy), IsUserSelectedTabTrackedModule (copy), Dictionary (copy)
		NewResult:trace("UniverseChatChannelSelected dispatched: {}", p2.channelName)
		local AllChannelTab = p1.allChannelTabs[p2.channelName]
		
		if AllChannelTab ~= nil then
			return Dictionary.join(p1, {
				allChannelTabs = Dictionary.join(p1.allChannelTabs, {
					[p2.channelName] = Dictionary.join(AllChannelTab, { HasUnreadMessages = false })
				}),
				selectedTabName = p2.channelName,
				hasUserSelectedTab = if IsUserSelectedTabTrackedModule() and p2.isUserInitiated then true else nil
			})
		elseif IsUserSelectedTabTrackedModule() then
			return Dictionary.join(p1, {
				selectedTabName = p2.channelName,
				hasUserSelectedTab = if p2.isUserInitiated then true else nil
			})
		else
			return Dictionary.join(p1, { selectedTabName = p2.channelName })
		end
	end
})