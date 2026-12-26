-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Immutable = require(GameDetailRodux.Parent.AppCommonLib).Immutable
local AddGameDetailsModule = require(GameDetailRodux.GameDetails.AddGameDetails)
local SetGameDetailErrorModule = require(GameDetailRodux.GameDetails.SetGameDetailError)

return function(p1, p2)
	-- upvalues: SetGameDetailErrorModule (copy), Immutable (copy), AddGameDetailsModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetGameDetailErrorModule.name then
		p3 = Immutable.Set(p3, p2.universeId, { errorType = p2.errorType })
		
		return p3
	end
	if p2.type == AddGameDetailsModule.name then
		if not next(p3) then
			return p3
		end
		for i, _ in pairs(p2.gameDetails) do
			if p3[i] then
				p3 = Immutable.RemoveFromDictionary(p3, i)
			end
		end
	end
	return p3
end