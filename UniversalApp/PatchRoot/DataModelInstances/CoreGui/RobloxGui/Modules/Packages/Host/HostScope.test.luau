local Parent = script:FindFirstAncestor("Host").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local OverrideHostScopeModule = require(Parent.Dev.HostDev.overrideHostScope)
local ResetHostScopeModule = require(Parent.Dev.HostDev.resetHostScope)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(ResetHostScopeModule)

local function _()
	local Id = 0
	
	return function()
		-- upvalues: Id (ref)
		Id += 1
		local config = {
			disposed = 0,
			id = Id,
			dispose = function() end
		}
		
		function config.dispose()
			-- upvalues: config (copy)
			config.disposed += 1
		end
		
		return config
	end, function()
		-- upvalues: Id (ref)
		return Id
	end
end

DescribeFunction("HostScope", function()
	-- upvalues: ItFunction (copy), HostScopeModule (copy), ExpectFunction (copy), OverrideHostScopeModule (copy), ResetHostScopeModule (copy)
	ItFunction("creates the value once, only on the first get", function()
		-- upvalues: HostScopeModule (upval), ExpectFunction (upval)
		local HostScopeTestLazy = 0
		
		local function v9()
			-- upvalues: HostScopeTestLazy (ref)
			return HostScopeTestLazy
		end
		
		HostScopeTestLazy = HostScopeModule.declare("HostScopeTest.lazy", function()
			-- upvalues: HostScopeTestLazy (ref)
			HostScopeTestLazy += 1
			local config = {
				disposed = 0,
				id = HostScopeTestLazy,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end)
		ExpectFunction(v9()).toBe(0)
		ExpectFunction(HostScopeTestLazy.get()).toBe((HostScopeTestLazy.get()))
		ExpectFunction(v9()).toBe(1)
		ExpectFunction(HostScopeTestLazy.name).toBe("HostScopeTest.lazy")
	end)
	ItFunction("returns a value provided before first use, and errors naming the declaration on a provide after use", function()
		-- upvalues: HostScopeModule (upval), ExpectFunction (upval)
		local Id = 0
		
		local function v11()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		local function v12()
			-- upvalues: Id (ref)
			return Id
		end
		
		local HostScopeTestProvided = HostScopeModule.declare("HostScopeTest.provided", v11)
		local config = {
			id = 0,
			disposed = 0,
			dispose = function() end
		}
		HostScopeTestProvided.provide(config)
		ExpectFunction(HostScopeTestProvided.get()).toBe(config)
		ExpectFunction(v12()).toBe(0)
		local HostScopeTestUsed = HostScopeModule.declare("HostScopeTest.used", v11)
		HostScopeTestUsed.get()
		ExpectFunction(function()
			-- upvalues: HostScopeTestUsed (copy), config (copy)
			HostScopeTestUsed.provide(config)
		end).toThrow("HostScopeTest.used")
	end)
	ItFunction("overrides by name before first use, also before the declaration loads", function()
		-- upvalues: HostScopeModule (upval), OverrideHostScopeModule (upval), ExpectFunction (upval)
		local Id = 0
		
		local function v17()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		local HostScopeTestOverridden = HostScopeModule.declare("HostScopeTest.overridden", v17)
		local config = {
			id = 0,
			disposed = 0,
			dispose = function() end
		}
		OverrideHostScopeModule("HostScopeTest.overridden", config)
		ExpectFunction(HostScopeTestOverridden.get()).toBe(config)
		local config1 = {
			id = -1,
			disposed = 0,
			dispose = function() end
		}
		OverrideHostScopeModule("HostScopeTest.loadsLater", config1)
		ExpectFunction(HostScopeModule.declare("HostScopeTest.loadsLater", v17).get()).toBe(config1)
	end)
	ItFunction("rebuilds after a reset, disposing only the built values declared dispose = true", function()
		-- upvalues: HostScopeModule (upval), ResetHostScopeModule (upval), ExpectFunction (upval)
		local Id = 0
		
		local function v22()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		local function v23()
			-- upvalues: Id (ref)
			return Id
		end
		
		local HostScopeTestDisposed = HostScopeModule.declare("HostScopeTest.disposed", v22, { dispose = true })
		local HostScopeTestDropped = HostScopeModule.declare("HostScopeTest.dropped", v22)
		local GetResult = HostScopeTestDisposed.get()
		local GetResult1 = HostScopeTestDropped.get()
		ResetHostScopeModule()
		ExpectFunction(GetResult.disposed).toBe(1)
		ExpectFunction(GetResult1.disposed).toBe(0)
		ExpectFunction((HostScopeTestDisposed.get())).never.toBe(GetResult)
		ExpectFunction(HostScopeTestDropped.get()).never.toBe(GetResult1)
		ExpectFunction(v23()).toBe(4)
		local config = {
			id = 0,
			disposed = 0,
			dispose = function() end
		}
		HostScopeModule.declare("HostScopeTest.providedDisposed", v22, { dispose = true }).provide(config)
		ResetHostScopeModule()
		ExpectFunction(config.disposed).toBe(0)
	end)
	ItFunction("keeps disposing after a dispose throws, handing the error and its declaration's name to the handler", function()
		-- upvalues: HostScopeModule (upval), ExpectFunction (upval)
		local Id = 0
		
		local function v30()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		local GetResult = HostScopeModule.declare("HostScopeTest.disposedAfter", v30, { dispose = true }).get()
		HostScopeModule.declare("HostScopeTest.throwing", function()
			-- upvalues: v30 (copy)
			local v1 = v30()
			
			function v1.dispose()
				error("dispose failed", 0)
			end
			
			return v1
		end, { dispose = true }).get()
		local List = {}
		HostScopeModule.disposeAll(function(p1, Name)
			-- upvalues: List (copy)
			table.insert(List, { err = tostring(p1), name = Name })
		end)
		ExpectFunction(GetResult.disposed).toBe(1)
		ExpectFunction(List).toEqual({
			{ err = "dispose failed", name = "HostScopeTest.throwing" }
		})
	end)
	ItFunction("keeps a keepOnHostChange value across disposeAll; the test reset drops it", function()
		-- upvalues: HostScopeModule (upval), ExpectFunction (upval), ResetHostScopeModule (upval)
		local Id = 0
		
		local function v35()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		local function v36()
			-- upvalues: Id (ref)
			return Id
		end
		
		local HostScopeTestKeptOnHostChange = HostScopeModule.declare("HostScopeTest.keptOnHostChange", v35, { keepOnHostChange = true })
		local HostScopeTestDroppedOnHostChange = HostScopeModule.declare("HostScopeTest.droppedOnHostChange", v35)
		local GetResult = HostScopeTestKeptOnHostChange.get()
		local GetResult1 = HostScopeTestDroppedOnHostChange.get()
		HostScopeModule.disposeAll(function() end)
		ExpectFunction(HostScopeTestKeptOnHostChange.get()).toBe(GetResult)
		ExpectFunction(HostScopeTestDroppedOnHostChange.get()).never.toBe(GetResult1)
		ResetHostScopeModule()
		ExpectFunction(HostScopeTestKeptOnHostChange.get()).never.toBe(GetResult)
		ExpectFunction(v36()).toBe(4)
	end)
	ItFunction("takes an override on a keepOnHostChange declaration and keeps it across disposeAll", function()
		-- upvalues: HostScopeModule (upval), OverrideHostScopeModule (upval), ExpectFunction (upval)
		local HostScopeTestKeptOverridden = 0
		
		local function v42()
			-- upvalues: HostScopeTestKeptOverridden (ref)
			return HostScopeTestKeptOverridden
		end
		
		HostScopeTestKeptOverridden = HostScopeModule.declare("HostScopeTest.keptOverridden", function()
			-- upvalues: HostScopeTestKeptOverridden (ref)
			HostScopeTestKeptOverridden += 1
			local config = {
				disposed = 0,
				id = HostScopeTestKeptOverridden,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end, { keepOnHostChange = true })
		local config = {
			id = 0,
			disposed = 0,
			dispose = function() end
		}
		OverrideHostScopeModule("HostScopeTest.keptOverridden", config)
		HostScopeModule.disposeAll(function() end)
		ExpectFunction(HostScopeTestKeptOverridden.get()).toBe(config)
		ExpectFunction(v42()).toBe(0)
	end)
	ItFunction("errors when a name is declared twice", function()
		-- upvalues: HostScopeModule (upval), ExpectFunction (upval)
		local Id = 0
		
		local function v45()
			-- upvalues: Id (ref)
			Id += 1
			local config = {
				disposed = 0,
				id = Id,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			return config
		end
		
		HostScopeModule.declare("HostScopeTest.duplicate", v45)
		ExpectFunction(function()
			-- upvalues: HostScopeModule (upval), v45 (copy)
			HostScopeModule.declare("HostScopeTest.duplicate", v45)
		end).toThrow("HostScopeTest.duplicate")
	end)
end)