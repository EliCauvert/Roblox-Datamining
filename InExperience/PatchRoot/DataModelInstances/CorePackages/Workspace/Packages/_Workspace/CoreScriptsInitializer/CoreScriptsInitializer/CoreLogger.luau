-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CoreLogger = require(script.Parent.Parent.Lumberyak).Logger.new(nil, "CoreLogger")
local FromStringResult = CoreLogger.Levels.fromString((game:DefineFastString("DebugLuaLogLevel", "")))
local DebugLuaLogPattern = game:DefineFastString("DebugLuaLogPattern", "")
CoreLogger:setContext({ prefix = "[{loggerName}] - " })
CoreLogger:addSink({
	maxLevel = FromStringResult,
	log = function(_, Text: string, _)
		-- upvalues: DebugLuaLogPattern (copy)
		if string.match(Text, DebugLuaLogPattern) then
			print(Text)
		end
	end
})

return CoreLogger