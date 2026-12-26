-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ServiceLocatorModule = require(script.ServiceLocator)

return {
	ServiceLocator = ServiceLocatorModule,
	getService = function(p1)
		-- upvalues: ServiceLocatorModule (copy)
		return ServiceLocatorModule.get(p1)
	end,
	setupMockServices = function(List)
		-- upvalues: ServiceLocatorModule (copy)
		ServiceLocatorModule.clear()
		
		for i, Value in pairs(List) do
			ServiceLocatorModule.register(i, Value)
		end
	end,
	["jest.config"] = script["jest.config"]
}