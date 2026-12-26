-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Songbird = require(script:FindFirstAncestor("Songbird").Parent.Lumberyak).Logger.new(nil, "Songbird")
local Success, Result = pcall(function()
	return {
		level = game:DefineFastString("DebugLuaLogLevel", ""),
		pattern = game:DefineFastString("DebugLuaLogPattern", "")
	}
end)

if not Success then
	Result = { level = "debug", pattern = "" }
end
Songbird:setContext({ prefix = "[{loggerName} - {level}] - " })
Songbird:addSink({
	maxLevel = Songbird.Levels.fromString(Result.level),
	log = function(_, p1, _)
		-- upvalues: Result (ref)
		if p1:match(Result.pattern) then
			print(p1)
		end
	end
})

return Songbird