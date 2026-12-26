-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AssetFavorites = require(script:FindFirstAncestor("AssetFavorites").Parent.Lumberyak).Logger.new(nil, "AssetFavorites")
local Success, Result = pcall(function()
	return {
		level = game:DefineFastString("DebugLuaLogLevel", ""),
		pattern = game:DefineFastString("DebugLuaLogPattern", "")
	}
end)

if not Success then
	Result = { level = "debug", pattern = "" }
end
AssetFavorites:setContext({ prefix = "[{loggerName} - {level}] - " })
AssetFavorites:addSink({
	maxLevel = AssetFavorites.Levels.fromString(Result.level),
	log = function(_, p1, _)
		-- upvalues: Result (ref)
		if p1:match(Result.pattern) then
			print(p1)
		end
	end
})

return AssetFavorites