-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.GameProtocolTypes)
local Module = {
	new = function()
		return { referralPage = "LuaChat" }
	end
}

function Module.fromPlaceId(PlaceId, IsTeamTest)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.placeId = PlaceId
	NewModule.isTeamTest = IsTeamTest
	
	return NewModule
end

function Module.fromUserId(UserId, PlaceId)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.userId = UserId
	NewModule.placeId = PlaceId
	
	return NewModule
end

function Module.fromPlaceInstance(PlaceId, GameInstanceId)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.placeId = PlaceId
	NewModule.gameInstanceId = GameInstanceId
	
	return NewModule
end

function Module.fromConversationId(PlaceId, ConversationId)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.placeId = PlaceId
	NewModule.conversationId = ConversationId
	
	return NewModule
end

function Module.fromParams(List)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	for i, Value in pairs(List) do
		NewModule[i] = Value
	end
	return NewModule
end

return Module