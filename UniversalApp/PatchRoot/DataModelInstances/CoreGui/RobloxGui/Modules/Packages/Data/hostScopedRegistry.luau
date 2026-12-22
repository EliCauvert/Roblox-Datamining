local CreateRegistryModule = require(script.Parent.createRegistry)
local HostScopedModule = require(script:FindFirstAncestor("Data").Parent.Host.hostScoped)

return function(p1, p2)
	-- upvalues: HostScopedModule (copy), CreateRegistryModule (copy)
	local HostScopedModuleResult = HostScopedModule(p1, function(_)
		-- upvalues: CreateRegistryModule (upval), p2 (copy)
		local RegistryModule = CreateRegistryModule(p2)
		
		return {
			registry = RegistryModule,
			dispose = RegistryModule.clear
		}
	end)
	
	return function()
		-- upvalues: HostScopedModuleResult (copy)
		return HostScopedModuleResult.get().registry
	end
end