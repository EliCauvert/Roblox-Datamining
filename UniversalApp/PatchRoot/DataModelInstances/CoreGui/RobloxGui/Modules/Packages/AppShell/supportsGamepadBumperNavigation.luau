local HostFlagsModule = require(script:FindFirstAncestor("AppShell").Parent.PlatformFlags.hostFlags)

return function()
	-- upvalues: HostFlagsModule (copy)
	return HostFlagsModule().FFlagAddGamepadBumperNavigation3
end