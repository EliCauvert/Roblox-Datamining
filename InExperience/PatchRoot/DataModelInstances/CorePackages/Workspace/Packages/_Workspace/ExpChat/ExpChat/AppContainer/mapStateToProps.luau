-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagExpChatNewInputBarModule = require(ExpChat.Flags.FFlagExpChatNewInputBar)
local FFlagExpChatFixInputBarOrphanBorderModule = require(ExpChat.Flags.FFlagExpChatFixInputBarOrphanBorder)
local SelectSelectedTabNameModule = require(ExpChat.selectSelectedTabName)
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local FFlagExpChatPresetChatEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatEnabled
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatUseChatConfigStore = SharedFlagsModule.FFlagExpChatUseChatConfigStore
local FFlagExpChatUseChannelTabsStore = SharedFlagsModule.FFlagExpChatUseChannelTabsStore

local function getIsChatInputBarVisible(p1, IsIsGlobalTabSelected) --[[ Line: 17 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (copy)
	local IsChatInputBarEnabled = p1.ChatVisibility.isChatInputBarEnabled
	
	return if GetFFlagTextChatEnableUniverseChatTabsFunction() and IsIsGlobalTabSelected and IsChatInputBarEnabled._propertyEnabled ~= nil then IsChatInputBarEnabled._topBarVisibility and (IsChatInputBarEnabled._coreGuiEnabled and not IsChatInputBarEnabled._devTextBoxEnabled) else IsChatInputBarEnabled.value
end

local function getSelectedTabType(p1) --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	local ChannelTabs = p1.ChannelTabs
	
	if ChannelTabs == nil or ChannelTabs.allChannelTabs == nil or ChannelTabs.selectedTabName == nil then
		return nil
	else
		local AllChannelTab = ChannelTabs.allChannelTabs[ChannelTabs.selectedTabName]
		
		return AllChannelTab and AllChannelTab.Type or nil
	end
end

return function(p1, p2)
	-- upvalues: FFlagExpChatUseChannelTabsStore (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), SelectSelectedTabNameModule (copy), FriendsChatTabNameModule (copy), FFlagExpChatFixInputBarOrphanBorderModule (copy), FFlagExpChatUseChatConfigStore (copy), FFlagExpChatPresetChatEnabled (copy), FFlagExpChatNewInputBarModule (copy), getSelectedTabType (copy), getIsChatInputBarVisible (copy)
	local ChannelTabs = if FFlagExpChatUseChannelTabsStore then nil else p1.ChannelTabs
	local SelectSelectedTabNameModuleResult = if FFlagExpChatUseChannelTabsStore or not GetFFlagTextChatEnableUniverseChatTabsFunction() then nil else SelectSelectedTabNameModule(p1)
	local IsIsGlobalTabSelected: boolean = if FFlagExpChatUseChannelTabsStore then p2.isGlobalTabSelected == true else SelectSelectedTabNameModuleResult == "RBXGlobal"
	local HasGlobalChannelTab = if FFlagExpChatUseChannelTabsStore or not GetFFlagTextChatEnableUniverseChatTabsFunction() then if FFlagExpChatUseChannelTabsStore then p2.hasGlobalChannelTab else false else ChannelTabs ~= nil and (ChannelTabs.allChannelTabs ~= nil and ChannelTabs.allChannelTabs.RBXGlobal ~= nil)
	local HasAllChannelTab = if not FFlagExpChatUseChannelTabsStore then ChannelTabs ~= nil and (ChannelTabs.allChannelTabs ~= nil and ChannelTabs.allChannelTabs[FriendsChatTabNameModule] ~= nil) elseif FFlagExpChatUseChannelTabsStore then p2.hasFriendsChannelTab else false
	local SelectedTabType = nil
	
	if FFlagExpChatUseChannelTabsStore then
		SelectedTabType = p2.selectedTabType
	else
		SelectedTabType = getSelectedTabType(p1)
	end
	local IsFriendsChat = SelectedTabType == "FriendsChat"
	local NoIsFriendsChat = not IsFriendsChat
	local T = {}
	local NoIsFriendsChat1 = nil
	
	if FFlagExpChatFixInputBarOrphanBorderModule then
		NoIsFriendsChat1 = getIsChatInputBarVisible(p1, IsIsGlobalTabSelected) and NoIsFriendsChat
	else
		NoIsFriendsChat1 = getIsChatInputBarVisible(p1, IsIsGlobalTabSelected)
	end
	T.isChatInputBarVisible = NoIsFriendsChat1
	T.isChatWindowVisible = p1.ChatVisibility.isChatWindowEnabled.value
	T.isChannelBarVisible = p1.ChatVisibility.isChannelBarEnabled.value or (GetFFlagTextChatEnableUniverseChatTabsFunction() and HasGlobalChannelTab and p1.ChatVisibility.isChatWindowEnabled.value or HasAllChannelTab and p1.ChatVisibility.isChatWindowEnabled.value)
	T.chatTopBarVisibility = p1.ChatVisibility.isChatInputBarEnabled._topBarVisibility and p1.ChatVisibility.isChatWindowEnabled._topBarVisibility
	T.chatLayoutAlignment = p1.ChatLayout.Alignment
	T.chatWindowSettings = if FFlagExpChatUseChatConfigStore then nil else p1.ChatLayout.ChatWindowSettings
	T.clientSettings = p1.ClientSettings
	T.selectedTabType = if FFlagExpChatUseChannelTabsStore then nil else SelectedTabType
	T.renderingFriends = IsFriendsChat
	T.isExperienceChatRendered = NoIsFriendsChat
	T.targetTextChannel = if FFlagExpChatPresetChatEnabled or FFlagExpChatNewInputBarModule then p1.TextChannels and p1.TextChannels.targetTextChannel else nil
	
	return T
end