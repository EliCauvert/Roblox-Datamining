local AppShellTransientRequests = require(script:FindFirstAncestor("AppShell").Parent.Host.HostScope).declare("AppShell.transientRequests", function()
	return (setmetatable({}, { __mode = "kv" }))
end, { keepOnHostChange = true })

return table.freeze({
	register = function(p1, p2)
		-- upvalues: AppShellTransientRequests (copy)
		AppShellTransientRequests.get()[p1] = p2
	end,
	get = function(p1)
		-- upvalues: AppShellTransientRequests (copy)
		return AppShellTransientRequests.get()[p1]
	end
})