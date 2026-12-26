-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ErrorFunction = require(script.Parent.Parent.Parent.LuauPolyfill).Error

return function(p1, Template: string, ...)
	-- upvalues: ErrorFunction (copy)
	if not p1 then
		error(ErrorFunction(string.format(Template, ...)))
	end
end