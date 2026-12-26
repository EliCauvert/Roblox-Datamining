-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatUseChannelTabsStore = require(ExpChat.Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStoreModule = if FFlagExpChatUseChannelTabsStore then require(ExpChat.Stores.GetChannelTabsStore) else nil

local function getOpenChannelName(p1)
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

local function getMessageChannelName(p1, p2)
	local Name = nil
	
	if p2 == nil then
		if p1.TextChannel == nil then
			return nil
		end
		Name = p1.TextChannel.Name
	else
		Name = p2
	end
	if Name == "RBXSystem" then
		Name = "RBXGeneral"
	end
	return Name
end

return function(p1, p2, Name): boolean
	-- upvalues: getOpenChannelName (copy)
	local OpenChannelName = getOpenChannelName(p1)
	local Name1 = nil
	local v1 = nil
	
	if Name == nil then
		if p2.TextChannel == nil then
			v1 = nil
			return OpenChannelName == nil or v1 == nil or v1 == OpenChannelName
		else
			Name1 = p2.TextChannel.Name
		end
	else
		Name1 = Name
	end
	if Name1 == "RBXSystem" then
		Name1 = "RBXGeneral"
	end
	v1 = Name1
	return OpenChannelName == nil or v1 == nil or v1 == OpenChannelName
end