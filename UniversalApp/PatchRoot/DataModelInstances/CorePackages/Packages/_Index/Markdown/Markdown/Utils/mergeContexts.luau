-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local DashModule = require(Markdown.Parent.Dash)
local _ = require(Markdown.Types)

return function(p1, p2)
	-- upvalues: DashModule (copy)
	return DashModule.joinDeep(p1, p2)
end