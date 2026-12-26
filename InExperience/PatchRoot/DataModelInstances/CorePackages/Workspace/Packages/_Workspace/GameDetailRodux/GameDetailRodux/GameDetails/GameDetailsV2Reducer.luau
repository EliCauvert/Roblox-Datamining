-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Immutable = require(GameDetailRodux.Parent.AppCommonLib).Immutable
local AddGameDetailsV2Module = require(GameDetailRodux.GameDetails.AddGameDetailsV2)

return function(p1, p2)
	-- upvalues: AddGameDetailsV2Module (copy), Immutable (copy)
	local p3 = p1 or {}
	
	if p2.type == AddGameDetailsV2Module.name then
		p3 = Immutable.JoinDictionaries(p3, p2.gameDetails)
	end
	return p3
end