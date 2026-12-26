-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local GetGameInfoStoreModule = require(DataHydration.Game.GameInfo.getGameInfoStore)
local FFlagLuaAppDataHydrationUpdateItem = require(Parent.SharedFlags).FFlagLuaAppDataHydrationUpdateItem

return {
	syncExperienceGenreToGameInfo = function(p1, GenreL1, GenreL2)
		-- upvalues: FFlagLuaAppDataHydrationUpdateItem (copy), GetGameInfoStoreModule (copy)
		if not FFlagLuaAppDataHydrationUpdateItem then return end
		if GenreL1 or GenreL2 then
			GetGameInfoStoreModule(false).updateGameInfo(tostring(p1), { genreL1 = GenreL1, genreL2 = GenreL2 })
		end
	end
}