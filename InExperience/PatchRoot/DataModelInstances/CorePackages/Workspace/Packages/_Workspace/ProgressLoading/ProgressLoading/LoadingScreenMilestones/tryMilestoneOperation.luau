-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ForwardErrorToScriptContextModule = require(script.Parent.forwardErrorToScriptContext)

local function reportMilestoneError(Err)
	-- upvalues: ForwardErrorToScriptContextModule (copy)
	ForwardErrorToScriptContextModule(debug.traceback(tostring(Err), 2))
end

return function(p1)
	-- upvalues: reportMilestoneError (copy)
	return (xpcall(p1, reportMilestoneError))
end