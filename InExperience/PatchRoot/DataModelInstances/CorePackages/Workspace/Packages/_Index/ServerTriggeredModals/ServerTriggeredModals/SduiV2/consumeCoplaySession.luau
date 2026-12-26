-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local TModule = require(Parent.t)
local Data = {
	mid = MessageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = TModule.strictInterface({
		universeId = TModule.string,
		isCoplaySession = TModule.boolean
	})
}

return function(UniverseId): boolean
	-- upvalues: MessageBus (copy), Data (copy)
	local Success, Result = pcall(MessageBus.getLast, Data)
	
	if Success and Result ~= nil and Result.isCoplaySession == true then
		MessageBus.publish(Data, { isCoplaySession = false, universeId = Result.universeId })
		
		return Result.universeId == UniverseId
	else
		return false
	end
end