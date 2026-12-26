-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TextChannelWindow = require(script.Parent.Parent.Lumberyak).Logger.new(nil, "TextChannelWindow")
TextChannelWindow:addSink({
	maxLevel = TextChannelWindow.Levels.Warning,
	log = function(_, p1, _)
		print(p1)
	end
})

return TextChannelWindow