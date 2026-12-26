-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FormatCaughtErrorModule = require(script.Parent.formatCaughtError)

return function(p1, p2)
	-- upvalues: FormatCaughtErrorModule (copy)
	local FormatCaughtErrorModuleResult = FormatCaughtErrorModule(p1, p2)
	task.spawn(function()
		-- upvalues: FormatCaughtErrorModuleResult (copy)
		error(FormatCaughtErrorModuleResult, 0)
	end)
end