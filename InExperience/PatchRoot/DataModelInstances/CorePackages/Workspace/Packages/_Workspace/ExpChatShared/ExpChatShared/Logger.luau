-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExpChat = require(script:FindFirstAncestor("ExpChatShared").Parent.Lumberyak).Logger.new(nil, "ExpChat")
local Success, Result = pcall(function()
	return {
		level = game:DefineFastString("DebugLuaLogLevel", ""),
		pattern = game:DefineFastString("DebugLuaLogPattern", "")
	}
end)

if not Success then
	Result = { level = "debug", pattern = "" }
end
ExpChat:setContext({ prefix = "[{loggerName} ({level})] - " })
ExpChat:addSink({
	maxLevel = ExpChat.Levels.fromString(Result.level),
	log = function(_, Text: string, _)
		-- upvalues: Result (ref)
		if string.match(Text, Result.pattern) then
			print(Text)
		end
	end
})

return ExpChat