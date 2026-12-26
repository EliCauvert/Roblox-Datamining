-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").Types)

return function(p1, p2)
	return if p2 and p1.translation ~= nil and p1.translation ~= "" then p1.translation else p1.content
end