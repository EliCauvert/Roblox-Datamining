-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoduxNetworkingModule = require(script.Parent.RoduxNetworking)

return function(p1)
	-- upvalues: RoduxNetworkingModule (copy)
	local NetworkImpl = RoduxNetworkingModule.getNetworkImpl()
	RoduxNetworkingModule.setNetworkImpl(p1)
	
	return function()
		-- upvalues: RoduxNetworkingModule (upval), NetworkImpl (copy)
		RoduxNetworkingModule.setNetworkImpl(NetworkImpl)
	end
end