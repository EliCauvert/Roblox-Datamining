-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local AddGamesModule = require(script.Parent.AddGames)
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.DiscoveryTypes)

local function getMergedState(p1, Games)
	-- upvalues: CryoModule (copy)
	local JoinResults = {}
	
	for i, _ in pairs(Games) do
		if p1[i] then
			JoinResults[i] = CryoModule.Dictionary.join(p1[i], Games[i])
		else
			JoinResults[i] = Games[i]
		end
	end
	return (CryoModule.Dictionary.join(p1, JoinResults))
end

return {
	key = "GameInfosKey",
	reducer = function(p2, p3)
		-- upvalues: AddGamesModule (copy), getMergedState (copy)
		local p4 = p2 or {}
		assert(p4, "")
		
		if p3.type == AddGamesModule.name then
			p4 = getMergedState(p4, p3.games)
		end
		return p4
	end
}