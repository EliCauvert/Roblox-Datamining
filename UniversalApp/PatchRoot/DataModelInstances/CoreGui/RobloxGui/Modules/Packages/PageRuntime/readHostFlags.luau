local HostFlagsModule = require(script:FindFirstAncestor("PageRuntime").Parent.PlatformFlags.hostFlags)

return function()
	-- upvalues: HostFlagsModule (copy)
	local t = {}
	
	for i, value in HostFlagsModule() do
		if typeof(value) == "boolean" or typeof(value) == "number" or typeof(value) == "string" then
			t[i] = value
		end
	end
	return t
end