local AppShellNavigationStructure = require(script:FindFirstAncestor("AppShell").Parent.Host.HostScope).declare("AppShell.navigationStructure", function()
	return (setmetatable({}, { __mode = "kv" }))
end, { keepOnHostChange = true })

return table.freeze({
	register = function(p1, p2)
		-- upvalues: AppShellNavigationStructure (copy)
		AppShellNavigationStructure.get()[p1] = p2
	end,
	get = function(p1)
		-- upvalues: AppShellNavigationStructure (copy)
		return AppShellNavigationStructure.get()[p1]
	end
})