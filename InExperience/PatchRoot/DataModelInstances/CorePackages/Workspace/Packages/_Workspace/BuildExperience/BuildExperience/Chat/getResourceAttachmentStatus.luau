-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.chatTypes)

return function(p1)
	return if p1.type == "resource" and p1.loadStatus ~= nil then p1.loadStatus else "Ready"
end