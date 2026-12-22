local HostScopeModule = require(script.Parent.HostScope)
local RuntimeHostModule = require(script.Parent.RuntimeHost)

return function(p1, Callback)
	-- upvalues: RuntimeHostModule (copy), HostScopeModule (copy)
	local DeclareResult = HostScopeModule.declare(p1, function()
		-- upvalues: Callback (copy), RuntimeHostModule (upval)
		return Callback(RuntimeHostModule.getRuntimeHost())
	end, { dispose = true })
	
	return {
		create = Callback,
		get = DeclareResult.get,
		peek = DeclareResult.peek
	}
end