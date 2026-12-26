-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.chatTypes)

return function(p1): string
	return if p1.capture == nil then "Photo" else "Capture"
end