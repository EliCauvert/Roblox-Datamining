local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatUseChannelTabsStore = require(ExpChat.Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStoreModule = if FFlagExpChatUseChannelTabsStore then require(ExpChat.Stores.GetChannelTabsStore) else nil

return function(p1)
	-- upvalues: FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy)
	local TextChannels = p1.TextChannels
	
	if TextChannels == nil then
		return nil
	end
	local TargetTextChannel = TextChannels.targetTextChannel
	
	if TargetTextChannel == nil or TargetTextChannel.Name == nil then
		local SelectedChannelName = TextChannels.selectedChannelName
		local ChannelTabsState = if FFlagExpChatUseChannelTabsStore then GetChannelTabsStoreModule(false).getChannelTabsState(false) else p1.ChannelTabs
		
		return if SelectedChannelName == nil or ChannelTabsState == nil or ChannelTabsState.allChannelTabs[SelectedChannelName] == nil then if ChannelTabsState == nil then SelectedChannelName else ChannelTabsState.selectedTabName or "RBXGeneral" else SelectedChannelName
	else
		return TargetTextChannel.Name
	end
end