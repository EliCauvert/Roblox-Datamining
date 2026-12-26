-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local InvariantModule = require(script.Parent.invariant)
local InvokeGuardedCallbackImplModule = require(script.Parent.invokeGuardedCallbackImpl)
local Callback = nil
local Flag = false
local v1 = nil
local Flag1 = false
local v2 = nil
local Methods = {
	onError = function(p1)
		-- upvalues: Flag (ref), v1 (ref)
		Flag = true
		v1 = p1
	end
}
local Module = {
	invokeGuardedCallback = function(...)
		-- upvalues: Flag (ref), v1 (ref), InvokeGuardedCallbackImplModule (copy), Methods (copy)
		Flag = false
		v1 = nil
		InvokeGuardedCallbackImplModule(Methods, ...)
	end
}

function Module.invokeGuardedCallbackAndCatchFirstError(...)
	-- upvalues: Module (copy), Flag (ref), Callback (ref), Flag1 (ref), v2 (ref)
	Module.invokeGuardedCallback(...)
	
	if Flag then
		local CallbackResult = Callback()
		
		if not Flag1 then
			Flag1 = true
			v2 = CallbackResult
		end
	end
end

function Module.rethrowCaughtError()
	-- upvalues: Flag1 (ref), v2 (ref)
	if Flag1 then
		local v3 = v2
		Flag1 = false
		v2 = nil
		error(v3)
	end
end

function Module.hasCaughtError()
	-- upvalues: Flag (ref)
	return Flag
end

Callback = function()
	-- upvalues: Flag (ref), v1 (ref), InvariantModule (copy)
	if Flag then
		local v3 = v1
		Flag = false
		v1 = nil
		
		return v3
	else
		InvariantModule(false, "clearCaughtError was called but no error was captured. This error is likely caused by a bug in React. Please file an issue.")
		
		return nil
	end
end

Module.clearCaughtError = Callback

return Module