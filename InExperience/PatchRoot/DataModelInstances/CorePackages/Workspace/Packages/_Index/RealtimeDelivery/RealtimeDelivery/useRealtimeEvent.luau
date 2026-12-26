-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("RealtimeDelivery").RealtimeTypes)
local UseRealtimeNamespaceModule = require(script.Parent.useRealtimeNamespace)

return function(p1, Type, Callback, p2)
	-- upvalues: UseRealtimeNamespaceModule (copy)
	UseRealtimeNamespaceModule(p1, function(p3)
		-- upvalues: Type (copy), Callback (copy)
		if p3.Type == Type then
			Callback(p3)
		end
	end, p2)
end