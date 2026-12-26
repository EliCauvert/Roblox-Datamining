-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local FriendsChatChannelAddedModule = require(ExpChat.Actions.FriendsChatChannelAdded)
local LocalTextChannelParticipantAddedModule = require(ExpChat.Actions.LocalTextChannelParticipantAdded)
local UniverseChatChannelAddedModule = require(ExpChat.Actions.UniverseChatChannelAdded)
local StickyTabObserverModule = require(script.Parent.StickyTabObserver)
local _ = require(script.Parent.StickyTabsStore)
local Methods = {
	[LocalTextChannelParticipantAddedModule.name] = function(p1)
		return p1.textChannel.Name
	end,
	[UniverseChatChannelAddedModule.name] = function(p1)
		return p1.channelName
	end,
	[FriendsChatChannelAddedModule.name] = function(p1)
		return p1.channelName
	end
}

return function(Callback, p1)
	-- upvalues: Methods (copy), StickyTabObserverModule (copy)
	return function(p2)
		-- upvalues: Callback (copy), Methods (upval), p1 (copy), StickyTabObserverModule (upval)
		local CallbackResult = Callback(p2)
		local Type = if type(p2) == "table" then p2.type else nil
		local Method = if type(Type) == "string" then Methods[Type] else nil
		
		if Method then
			local MethodResult = Method(p2)
			local ChannelTabs = p1:getState().ChannelTabs
			
			if ChannelTabs and ChannelTabs.allChannelTabs[MethodResult] then
				StickyTabObserverModule:goToStickyTab(MethodResult)
			end
		end
		return CallbackResult
	end
end