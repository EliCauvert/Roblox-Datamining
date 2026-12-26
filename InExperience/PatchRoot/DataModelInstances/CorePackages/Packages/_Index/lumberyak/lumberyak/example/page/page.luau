-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PageLoggerModule = require(script.Parent.pageLogger)
local ComponentModule = require(script.Parent.component)

return {
	init = function(p1)
		-- upvalues: PageLoggerModule (copy)
		PageLoggerModule:setParent(p1)
	end,
	doSomething = function()
		-- upvalues: PageLoggerModule (copy), ComponentModule (copy)
		PageLoggerModule:info("calling {root} {foo}")
		
		return ComponentModule()
	end
}