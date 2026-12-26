-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Logger = require(script.Parent.Parent.Lumberyak).Logger.new(nil, "Logger")
local FromStringResult = Logger.Levels.fromString((game:DefineFastString("DebugLuaLogLevel", "")))
local DebugLuaLogPattern = game:DefineFastString("DebugLuaLogPattern", "")
Logger:setContext({ prefix = "[{loggerName}] - " })
Logger:addSink({
	maxLevel = FromStringResult,
	log = function(_, Text: string, _)
		-- upvalues: DebugLuaLogPattern (copy)
		if string.match(Text, DebugLuaLogPattern) then
			print(Text)
		end
	end
})

return Logger