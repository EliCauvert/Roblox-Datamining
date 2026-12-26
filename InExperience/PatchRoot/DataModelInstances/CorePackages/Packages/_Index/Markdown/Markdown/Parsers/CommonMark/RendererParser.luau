-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Adapter)
local ParentModule = require(script.Parent)
local _ = require(Markdown.Types)
local Module = {
	parse = function(p1, p2)
		-- upvalues: ParentModule (copy)
		return (ParentModule.toRendererAst(ParentModule.parse(p1, p2), p2))
	end
}

function Module.safeParse(p1, p2)
	-- upvalues: Module (copy)
	if p2 == nil then
		return pcall(Module.parse, p1)
	else
		return pcall(Module.parse, p1, p2)
	end
end

return Module