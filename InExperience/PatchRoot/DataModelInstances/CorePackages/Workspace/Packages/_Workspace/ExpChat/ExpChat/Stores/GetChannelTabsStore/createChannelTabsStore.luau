-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.0ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsModule = require(Parent.Signals)
local TutilsModule = require(Parent.tutils)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ShouldRenderTextChannelInDefaultWindowFunction = ExpChatSharedModule.shouldRenderTextChannelInDefaultWindow
local GetTextChannelDisplayModeFunction = ExpChatSharedModule.getTextChannelDisplayMode
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local ShouldSuppressUnreadForTabMetadataModule = require(ExpChat.shouldSuppressUnreadForTabMetadata)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagExpChatFixChannelTabsMidExperienceToggleModule = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction = ExpChatSharedModule.Flags.GetFFlagExpChatSuppressWelcomeMessageTabUnread
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlagsModule.FFlagExpChatFriendsTabRequireDefaultChannels
local IsGlobalTabFirstModule = require(ExpChat.isGlobalTabFirst)
local GetDefaultTabNameModule = require(ExpChat.getDefaultTabName)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatStickyTabs = SharedFlagsModule.FFlagExpChatStickyTabs
local IsUserSelectedTabTrackedModule = require(ExpChat.isUserSelectedTabTracked)
local CanReplaceUserSelectedTabModule = require(ExpChat.canReplaceUserSelectedTab)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local Callback = nil

local function reorderTabs(Tbl)
	-- upvalues: Callback (ref)
	local Copy = table.clone(Tbl)
	local List = {}
	
	for _, Value in pairs(Copy) do
		table.insert(List, Value)
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: Callback (upval)
		local CallbackResult = Callback(A.name)
		local CallbackResult1 = Callback(B.name)
		
		return if CallbackResult and CallbackResult1 then CallbackResult < CallbackResult1 elseif CallbackResult then true else not CallbackResult1 and A.tabIndex < B.tabIndex
	end)
	
	for TabIndex, TextChatInfo in ipairs(List) do
		Copy[TextChatInfo.name] = {
			type = TextChatInfo.type,
			name = TextChatInfo.name,
			tabIndex = TabIndex,
			HasUnreadMessages = TextChatInfo.HasUnreadMessages
		}
	end
	return Copy
end

local function insertTabAndReorder(Tbl, p1) --[[ Line: 124 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: reorderTabs (copy)
	local Copy = table.clone(Tbl)
	Copy[p1.name] = p1
	
	return (reorderTabs(Copy))
end

local function removeTabAndReorder(Tbl, AllChannelTab) --[[ Line: 134 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: reorderTabs (copy)
	local Copy = table.clone(Tbl)
	Copy[AllChannelTab.name] = nil
	
	return (reorderTabs(Copy))
end

Callback = function(Name)
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy), FriendsChatTabNameModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy)
	return if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() then if Name == "RBXGlobal" then 1 elseif Name == "RBXGeneral" then 2 elseif Name == FriendsChatTabNameModule then 3 else nil elseif Name == "RBXGeneral" then 1 elseif Name == "RBXGlobal" and GetFFlagTextChatEnableUniverseChatTabsFunction() then 2 elseif Name == FriendsChatTabNameModule then 3 else nil
end

local function pruneNonSpecialTabs(AllChannelTabs)
	-- upvalues: Callback (ref), reorderTabs (copy)
	local T = {}
	
	for i, AllChannelTab in AllChannelTabs do
		if Callback(i) ~= nil then
			T[i] = AllChannelTab
		end
	end
	return (reorderTabs(T))
end

local function isDefaultTabOnlyMode(p1): boolean --[[ Line: 191 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy)
	return if GetFFlagTextChatEnableUniverseChatTabsFunction() then not p1.channelTabsConfigurationEnabled else FFlagExpChatFriendsTabRequireDefaultChannels and not p1.channelTabsConfigurationEnabled
end

local function markTabUnread(Tbl, Name)
	local AllChannelTab = Tbl.allChannelTabs[Name]
	
	if AllChannelTab == nil or AllChannelTab.HasUnreadMessages or Name == Tbl.selectedTabName then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.allChannelTabs = table.clone(Tbl.allChannelTabs)
		local Copy1 = table.clone(AllChannelTab)
		Copy1.HasUnreadMessages = true
		Copy.allChannelTabs[Name] = Copy1
		
		return Copy
	end
end

local function isTargetChannelNoOp(p1, SelectedTabName, p2, p3): boolean
	-- upvalues: IsUserSelectedTabTrackedModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy), Callback (ref), isDefaultTabOnlyMode (copy)
	if IsUserSelectedTabTrackedModule() and p3 and not p1.hasUserSelectedTab then
		return false
	else
		local AllChannelTab = if SelectedTabName then p1.allChannelTabs[SelectedTabName] else nil
		
		return if AllChannelTab then not p2 and (p1.selectedTabName == SelectedTabName and (AllChannelTab.type == "FriendsChat" or not AllChannelTab.HasUnreadMessages)) else SelectedTabName == nil or (isDefaultTabOnlyMode(p1) and Callback(SelectedTabName) == nil or p1.selectedTabName == SelectedTabName)
	end
end

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), TutilsModule (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction (copy), ShouldSuppressUnreadForTabMetadataModule (copy), markTabUnread (copy), isTargetChannelNoOp (copy), IsUserSelectedTabTrackedModule (copy), reorderTabs (copy), FFlagExpChatFriendsTabRequireDefaultChannels (copy), Callback (ref), FFlagExpChatGlobalTabDefaultModule (copy), GetDefaultTabNameModule (copy), CanReplaceUserSelectedTabModule (copy), IsGlobalTabFirstModule (copy), FFlagExpChatStickyTabs (copy), ShouldRenderTextChannelInDefaultWindowFunction (copy), GetTextChannelDisplayModeFunction (copy), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (copy), pruneNonSpecialTabs (copy), insertTabAndReorder (copy), isDefaultTabOnlyMode (copy), removeTabAndReorder (copy)
	local Signal, Signal2 = CreateSignalFunction({
		selectedTabName = nil,
		channelTabsConfigurationEnabled = false,
		hasUserSelectedTab = false,
		allChannelTabs = {}
	})
	local Callback1 = nil
	
	return {
		getChannelTabsState = Signal,
		getSelectedTabName = CreateComputedFunction(function(p1)
			-- upvalues: Signal (copy)
			return Signal(p1).selectedTabName
		end),
		getUnreadChannels = CreateComputedFunction(function(p1)
			-- upvalues: Signal (copy)
			local T = {}
			
			for i, AllChannelTab in pairs(Signal(p1).allChannelTabs) do
				if AllChannelTab.HasUnreadMessages then
					T[i] = true
				end
			end
			return T
		end, TutilsModule.deepEqual),
		handleIncomingOrOutgoingMessage = function(TextChatMessage, p2, p3)
			-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (upval), GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction (upval), ShouldSuppressUnreadForTabMetadataModule (upval), Signal2 (copy), markTabUnread (upval)
			if not GetFFlagTextChatEnableUniverseChatTabsFunction() and not TextChatMessage.TextChannel or p2 then return end
			if GetFFlagExpChatSuppressWelcomeMessageTabUnreadFunction() and ShouldSuppressUnreadForTabMetadataModule(TextChatMessage.Metadata) then return end
			local Name = nil
			
			if GetFFlagTextChatEnableUniverseChatTabsFunction() then
				if p3 then
					Name = p3
				else
					if not TextChatMessage.TextChannel then return end
					Name = TextChatMessage.TextChannel.Name
				end
			end
			Signal2(function(p4)
				-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (upval), TextChatMessage (copy), Name (ref), markTabUnread (upval)
				if not GetFFlagTextChatEnableUniverseChatTabsFunction() then
					local TextChannel = TextChatMessage.TextChannel
					
					if TextChannel == nil then
						return p4
					end
					Name = TextChannel.Name
				end
				if Name == "RBXSystem" then
					Name = "RBXGeneral"
				end
				return (markTabUnread(p4, Name))
			end)
		end,
		setSelectedTab = function(SelectedTabName)
			-- upvalues: Signal2 (copy)
			Signal2(function(Tbl)
				-- upvalues: SelectedTabName (copy)
				local AllChannelTab = Tbl.allChannelTabs[SelectedTabName]
				
				if Tbl.selectedTabName == SelectedTabName and (AllChannelTab == nil or not AllChannelTab.HasUnreadMessages) then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				Copy.selectedTabName = SelectedTabName
				
				if Copy.allChannelTabs[SelectedTabName] then
					Copy.allChannelTabs = table.clone(Copy.allChannelTabs)
					local Copy1 = table.clone(Copy.allChannelTabs[SelectedTabName])
					Copy1.HasUnreadMessages = false
					Copy.allChannelTabs[SelectedTabName] = Copy1
				end
				return Copy
			end)
		end,
		setTargetChannel = function(SelectedTabName, p2, p3)
			-- upvalues: Signal2 (copy), isTargetChannelNoOp (upval), IsUserSelectedTabTrackedModule (upval), reorderTabs (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), Callback (upval), insertTabAndReorder (upval), isDefaultTabOnlyMode (upval)
			Signal2(function(Tbl)
				-- upvalues: isTargetChannelNoOp (upval), SelectedTabName (copy), p2 (copy), p3 (copy), IsUserSelectedTabTrackedModule (upval), reorderTabs (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), Callback (upval), insertTabAndReorder (upval), isDefaultTabOnlyMode (upval)
				if isTargetChannelNoOp(Tbl, SelectedTabName, p2, p3) then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				
				if IsUserSelectedTabTrackedModule() and p3 then
					Copy.hasUserSelectedTab = true
				end
				if SelectedTabName and Copy.allChannelTabs[SelectedTabName] then
					local AllChannelTab = Copy.allChannelTabs[SelectedTabName]
					local Data = {
						type = AllChannelTab.type,
						name = AllChannelTab.name,
						tabIndex = if p2 then 0 else AllChannelTab.tabIndex,
						HasUnreadMessages = AllChannelTab.type == "FriendsChat" and AllChannelTab.HasUnreadMessages
					}
					Copy.allChannelTabs = insertTabAndReorder(Copy.allChannelTabs, Data)
					Copy.selectedTabName = AllChannelTab.name
					
					return Copy
				elseif SelectedTabName == nil or isDefaultTabOnlyMode(Copy) and Callback(SelectedTabName) == nil then
					return Copy
				else
					Copy.selectedTabName = SelectedTabName
					
					return Copy
				end
			end)
		end,
		addChannelTab = function(p2, p3)
			-- upvalues: Signal2 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), reorderTabs (upval), Callback (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), CanReplaceUserSelectedTabModule (upval), IsGlobalTabFirstModule (upval), FFlagExpChatStickyTabs (upval), Callback1 (ref), Signal (copy), insertTabAndReorder (upval), isDefaultTabOnlyMode (upval)
			local Name = p2.name
			Signal2(function(Tbl)
				-- upvalues: Name (copy), p2 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), p3 (copy), reorderTabs (upval), Callback (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), CanReplaceUserSelectedTabModule (upval), IsGlobalTabFirstModule (upval), insertTabAndReorder (upval), isDefaultTabOnlyMode (upval)
				if Tbl.allChannelTabs[Name] ~= nil then
					return Tbl
				end
				if p2.type == "TextChat" and Name ~= "RBXGeneral" and isDefaultTabOnlyMode(Tbl) then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				local AllChannelTabs = Copy.allChannelTabs
				
				if p3 ~= nil then
					local T = {}
					
					for i, AllChannelTab in Copy.allChannelTabs do
						if p3 <= AllChannelTab.tabIndex then
							local Copy1 = table.clone(AllChannelTab)
							Copy1.tabIndex = AllChannelTab.tabIndex + 1
							T[i] = Copy1
						else
							T[i] = AllChannelTab
						end
					end
					AllChannelTabs = T
				end
				local Data = {
					HasUnreadMessages = false,
					type = p2.type,
					name = Name,
					tabIndex = p3 or 0
				}
				Copy.allChannelTabs = insertTabAndReorder(AllChannelTabs, Data)
				local v1 = Callback(Name)
				local v2 = Callback(Copy.selectedTabName)
				
				if Copy.selectedTabName ~= nil then
					if v1 ~= nil and v1 < (v2 or math.huge) and v2 ~= nil and CanReplaceUserSelectedTabModule(Copy.hasUserSelectedTab) and (not FFlagExpChatGlobalTabDefaultModule or not IsGlobalTabFirstModule() or Name ~= "RBXGlobal" or not Copy.hasUserSelectedTab) then
						Copy.selectedTabName = Name
					end
				elseif p2.type ~= "TextChat" then
					if FFlagExpChatGlobalTabDefaultModule then
						Copy.selectedTabName = GetDefaultTabNameModule(Copy.allChannelTabs) or Name
						
						return Copy
					else
						Copy.selectedTabName = if Copy.allChannelTabs.RBXGeneral then "RBXGeneral" else Name
						
						return Copy
					end
				end
				return Copy
			end)
			
			if FFlagExpChatStickyTabs and Callback1 and Signal(false).allChannelTabs[Name] then
				Callback1(Name)
			end
		end,
		handleLocalTextChannelParticipantAdded = function(p4)
			-- upvalues: ShouldRenderTextChannelInDefaultWindowFunction (upval), GetTextChannelDisplayModeFunction (upval), Signal2 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), reorderTabs (upval), Callback (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), CanReplaceUserSelectedTabModule (upval), IsGlobalTabFirstModule (upval), FFlagExpChatStickyTabs (upval), Callback1 (ref), Signal (copy)
			if p4.Name == "RBXSystem" then return end
			if not ShouldRenderTextChannelInDefaultWindowFunction(p4, GetTextChannelDisplayModeFunction()) then return end
			local TextChatInfo = { type = "TextChat", name = p4.Name }
			local Name = TextChatInfo.name
			local v1 = nil
			Signal2(function(Tbl)
				-- upvalues: Name (copy), TextChatInfo (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatFriendsTabRequireDefaultChannels (upval), v1 (copy), reorderTabs (upval), Callback (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), CanReplaceUserSelectedTabModule (upval), IsGlobalTabFirstModule (upval)
				if Tbl.allChannelTabs[Name] ~= nil then
					return Tbl
				end
				if TextChatInfo.type == "TextChat" and Name ~= "RBXGeneral" and isDefaultTabOnlyMode(Tbl) then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				local AllChannelTabs = Copy.allChannelTabs
				
				if v1 ~= nil then
					local T = {}
					
					for i, AllChannelTab in Copy.allChannelTabs do
						if v1 <= AllChannelTab.tabIndex then
							local Copy1 = table.clone(AllChannelTab)
							Copy1.tabIndex = AllChannelTab.tabIndex + 1
							T[i] = Copy1
						else
							T[i] = AllChannelTab
						end
					end
					AllChannelTabs = T
				end
				local Data = {
					HasUnreadMessages = false,
					type = TextChatInfo.type,
					name = Name,
					tabIndex = v1 or 0
				}
				Copy.allChannelTabs = insertTabAndReorder(AllChannelTabs, Data)
				local v2 = Callback(Name)
				local v3 = Callback(Copy.selectedTabName)
				
				if Copy.selectedTabName ~= nil then
					if v2 ~= nil and v2 < (v3 or math.huge) and v3 ~= nil and CanReplaceUserSelectedTabModule(Copy.hasUserSelectedTab) and (not FFlagExpChatGlobalTabDefaultModule or not IsGlobalTabFirstModule() or Name ~= "RBXGlobal" or not Copy.hasUserSelectedTab) then
						Copy.selectedTabName = Name
					end
				elseif TextChatInfo.type ~= "TextChat" then
					if FFlagExpChatGlobalTabDefaultModule then
						Copy.selectedTabName = GetDefaultTabNameModule(Copy.allChannelTabs) or Name
						
						return Copy
					else
						Copy.selectedTabName = if Copy.allChannelTabs.RBXGeneral then "RBXGeneral" else Name
						
						return Copy
					end
				end
				return Copy
			end)
			
			if FFlagExpChatStickyTabs and Callback1 and Signal(false).allChannelTabs[Name] then
				Callback1(Name)
			end
		end,
		handleChannelRemoved = function(p5)
			-- upvalues: Signal2 (copy), reorderTabs (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), removeTabAndReorder (upval)
			Signal2(function(Tbl)
				-- upvalues: p5 (copy), reorderTabs (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval), removeTabAndReorder (upval)
				local AllChannelTab = Tbl.allChannelTabs[p5]
				
				if AllChannelTab == nil then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				Copy.allChannelTabs = removeTabAndReorder(Copy.allChannelTabs, AllChannelTab)
				
				if AllChannelTab.name == Copy.selectedTabName then
					if FFlagExpChatGlobalTabDefaultModule then
						Copy.selectedTabName = GetDefaultTabNameModule(Copy.allChannelTabs)
					else
						Copy.selectedTabName = if Copy.allChannelTabs.RBXGeneral then "RBXGeneral" else nil
					end
				end
				if Copy.selectedTabName and Copy.allChannelTabs[Copy.selectedTabName] then
					Copy.allChannelTabs = table.clone(Copy.allChannelTabs)
					local Copy1 = table.clone(Copy.allChannelTabs[Copy.selectedTabName])
					Copy1.HasUnreadMessages = false
					Copy.allChannelTabs[Copy.selectedTabName] = Copy1
				end
				return Copy
			end)
		end,
		markChannelUnread = function(p5)
			-- upvalues: Signal2 (copy), markTabUnread (upval)
			Signal2(function(p6)
				-- upvalues: markTabUnread (upval), p5 (copy)
				return (markTabUnread(p6, p5))
			end)
		end,
		setChannelUnreadStatus = function(p5, HasUnreadMessages)
			-- upvalues: Signal2 (copy)
			Signal2(function(Tbl)
				-- upvalues: p5 (copy), HasUnreadMessages (copy)
				local AllChannelTab = Tbl.allChannelTabs[p5]
				
				if AllChannelTab == nil or AllChannelTab.HasUnreadMessages == HasUnreadMessages then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					Copy.allChannelTabs = table.clone(Copy.allChannelTabs)
					local Copy1 = table.clone(Copy.allChannelTabs[p5])
					Copy1.HasUnreadMessages = HasUnreadMessages
					Copy.allChannelTabs[p5] = Copy1
					
					return Copy
				end
			end)
		end,
		setChannelTabsConfigurationEnabled = function(ChannelTabsConfigurationEnabled)
			-- upvalues: Signal2 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (upval), pruneNonSpecialTabs (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval)
			Signal2(function(Tbl)
				-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (upval), GetFFlagExpChatFixChannelTabsMidExperienceToggleModule (upval), ChannelTabsConfigurationEnabled (copy), pruneNonSpecialTabs (upval), FFlagExpChatGlobalTabDefaultModule (upval), GetDefaultTabNameModule (upval)
				if not GetFFlagTextChatEnableUniverseChatTabsFunction() then
					return Tbl
				end
				if not GetFFlagExpChatFixChannelTabsMidExperienceToggleModule() or ChannelTabsConfigurationEnabled then
					local Copy = table.clone(Tbl)
					Copy.channelTabsConfigurationEnabled = ChannelTabsConfigurationEnabled
					
					return Copy
				end
				local PruneNonSpecialTabsResult = pruneNonSpecialTabs(Tbl.allChannelTabs)
				local SelectedTabName = Tbl.selectedTabName
				
				if SelectedTabName == nil or PruneNonSpecialTabsResult[SelectedTabName] == nil then
					SelectedTabName = if FFlagExpChatGlobalTabDefaultModule then GetDefaultTabNameModule(PruneNonSpecialTabsResult) or (if PruneNonSpecialTabsResult.RBXGlobal then "RBXGlobal" else nil) elseif PruneNonSpecialTabsResult.RBXGeneral then "RBXGeneral" elseif PruneNonSpecialTabsResult.RBXGlobal then "RBXGlobal" else nil
				end
				if SelectedTabName and PruneNonSpecialTabsResult[SelectedTabName] then
					PruneNonSpecialTabsResult[SelectedTabName].HasUnreadMessages = false
				end
				return {
					channelTabsConfigurationEnabled = false,
					allChannelTabs = PruneNonSpecialTabsResult,
					selectedTabName = SelectedTabName,
					hasUserSelectedTab = Tbl.hasUserSelectedTab
				}
			end)
		end,
		setOnChannelTabAdded = function(Value)
			-- upvalues: Callback1 (ref)
			Callback1 = Value
		end
	}
end