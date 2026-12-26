-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GameProductInfoRodux = script:FindFirstAncestor("GameProductInfoRodux")
local Immutable = require(GameProductInfoRodux.Parent.AppCommonLib).Immutable
local SetGamesProductInfoModule = require(GameProductInfoRodux.SetGamesProductInfo)
local _ = require(GameProductInfoRodux.GameProductInfo)

return {
	key = "GamesProductInfoKey",
	reducer = function(p1, p2)
		-- upvalues: SetGamesProductInfoModule (copy), Immutable (copy)
		local p3 = p1 or {}
		assert(p3, "")
		
		if p2.type == SetGamesProductInfoModule.name then
			p3 = Immutable.JoinDictionaries(p3, p2.gamesProductInfo)
		end
		return p3
	end
}