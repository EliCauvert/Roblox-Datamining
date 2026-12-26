-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PrettyPrintModule = require(script.Parent.prettyPrint)
local Module = { outputFunction = print }

function Module.middleware(Callback, p1)
	-- upvalues: Module (copy), PrettyPrintModule (copy)
	return function(p2)
		-- upvalues: Callback (copy), Module (upval), PrettyPrintModule (upval), p1 (copy)
		local CallbackResult = Callback(p2)
		Module.outputFunction(("Action dispatched: %s\nState changed to: %s"):format(PrettyPrintModule(p2), PrettyPrintModule(p1:getState())))
		
		return CallbackResult
	end
end

return Module