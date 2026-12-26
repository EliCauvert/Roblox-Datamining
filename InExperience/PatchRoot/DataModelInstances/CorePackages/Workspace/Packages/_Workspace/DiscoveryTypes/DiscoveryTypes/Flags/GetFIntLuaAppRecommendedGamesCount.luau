-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastInt("LuaAppRecommendedGamesCount", 6)

return function(): number
	local LuaAppRecommendedGamesCountFastInt: number = game:GetFastInt("LuaAppRecommendedGamesCount")
	
	if LuaAppRecommendedGamesCountFastInt > 20 then
		warn("Maximum Recommended Games Fetch Count has exceeded 20: ", LuaAppRecommendedGamesCountFastInt)
	end
	return LuaAppRecommendedGamesCountFastInt
end