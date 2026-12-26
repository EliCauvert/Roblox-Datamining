-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {
	new = function()
		return {}
	end
}

function Module.fromGameCache(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.universeId = p1.UniverseId
	NewModule.placeId = p1.PlaceId
	NewModule.name = p1.Name
	NewModule.playerCount = p1.PlayerCount
	NewModule.imageToken = p1.ImageToken
	NewModule.totalUpVotes = p1.VoteData.UpVotes
	NewModule.totalDownVotes = p1.VoteData.DownVotes
	
	return NewModule
end

function Module.fromJsonData(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.universeId = p1.universeId
	NewModule.placeId = p1.placeId
	NewModule.name = p1.name
	NewModule.playerCount = p1.playerCount
	NewModule.imageToken = p1.imageToken
	NewModule.totalUpVotes = p1.totalUpVotes
	NewModule.totalDownVotes = p1.totalDownVotes
	
	return NewModule
end

return Module