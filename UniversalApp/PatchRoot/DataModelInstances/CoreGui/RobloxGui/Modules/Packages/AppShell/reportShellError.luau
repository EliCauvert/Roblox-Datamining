local AppShell = require(script:FindFirstAncestor("AppShell").Parent.Host.createLogger)("AppShell")

return function(p1, p2)
	-- upvalues: AppShell (copy)
	AppShell.error(tostring(p1), { source = p2.source, route = p2.route })
end