local HostScopedModule = require(script:FindFirstAncestor("Data").Parent.Host.hostScoped)

return function(p1)
	-- upvalues: HostScopedModule (copy)
	return HostScopedModule(p1.name, function(p2)
		-- upvalues: p1 (copy)
		return require(script.Parent.createEntityStore)(p2, p1)
	end)
end