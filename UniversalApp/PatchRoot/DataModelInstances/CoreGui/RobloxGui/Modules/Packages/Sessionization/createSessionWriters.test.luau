local Parent = script:FindFirstAncestor("Sessionization").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateSessionWritersModule = require(script.Parent.createSessionWriters)
local NavigationSessionHarnessModule = require(Parent.Dev.SessionizationDev.navigationSessionHarness)
local list = {
	{
		identifier = "grouped",
		parent = "level1",
		exclusiveGroup = "_group",
		deleteOnGameLeave = true,
		writer = "Test",
		metadata = { "first", "second" }
	},
	{
		identifier = "tagged",
		parent = "level2b",
		tag = "Tag",
		writer = "Test"
	},
	{
		identifier = "dynamic",
		parent = "level1",
		dynamicTag = true,
		writer = "Test"
	},
	{
		identifier = "onlyMetadata",
		parent = "level1",
		metadataOnly = true,
		writer = "Test",
		metadata = { "id" }
	}
}

local function _()
	-- upvalues: NavigationSessionHarnessModule (copy), CreateSessionWritersModule (copy), list (copy)
	local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
	
	return FakeEngine, (CreateSessionWritersModule(list, function()
		-- upvalues: FakeEngine (copy)
		return FakeEngine
	end))
end

DescribeFunction("createSessionWriters", function()
	-- upvalues: ItFunction (copy), NavigationSessionHarnessModule (copy), CreateSessionWritersModule (copy), list (copy), ExpectFunction (copy)
	ItFunction("writes the group sweep, the set, the marks, then the declared metadata that has a value", function()
		-- upvalues: NavigationSessionHarnessModule (upval), CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
		CreateSessionWritersModule(list, function()
			-- upvalues: FakeEngine (copy)
			return FakeEngine
		end).grouped.set({ second = "b", undeclared = "x" })
		ExpectFunction(FakeEngine.calls).toEqual({
			"RemoveSessionsWithMetadataKey(_group)",
			"SetSession(level1, grouped, grouped)",
			"SetMetadata(grouped, _group, True)",
			"SetMetadata(grouped, _deleteOnGameLeave, True)",
			"SetMetadata(grouped, second, b)"
		})
	end)
	ItFunction("sets a row's own tag, else its identifier; a dynamic tag is the caller's, else the identifier", function()
		-- upvalues: NavigationSessionHarnessModule (upval), CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
		local SessionWritersModule = CreateSessionWritersModule(list, function()
			-- upvalues: FakeEngine (copy)
			return FakeEngine
		end)
		SessionWritersModule.tagged.set()
		SessionWritersModule.dynamic.set(nil, "Gamepad")
		SessionWritersModule.dynamic.set()
		ExpectFunction(FakeEngine.calls).toEqual({
			"SetSession(level2b, tagged, Tag)",
			"SetSession(level1, dynamic, Gamepad)",
			"SetSession(level1, dynamic, dynamic)"
		})
	end)
	ItFunction("a metadata-only row writes only when its session exists", function()
		-- upvalues: NavigationSessionHarnessModule (upval), CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
		local SessionWritersModule = CreateSessionWritersModule(list, function()
			-- upvalues: FakeEngine (copy)
			return FakeEngine
		end)
		SessionWritersModule.onlyMetadata.set({ id = "1" })
		ExpectFunction(FakeEngine.calls).toEqual({})
		FakeEngine.setSession("level1", "onlyMetadata", "x")
		SessionWritersModule.onlyMetadata.set({ id = "2" })
		ExpectFunction(FakeEngine.calls).toEqual({
			"SetSession(level1, onlyMetadata, x)",
			"SetMetadata(onlyMetadata, id, 2)"
		})
	end)
	ItFunction("sets one metadata value only on an existing session; remove and exists follow the engine", function()
		-- upvalues: NavigationSessionHarnessModule (upval), CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
		local SessionWritersModule = CreateSessionWritersModule(list, function()
			-- upvalues: FakeEngine (copy)
			return FakeEngine
		end)
		SessionWritersModule.tagged.setMetadata("k", "v")
		ExpectFunction(SessionWritersModule.tagged.exists()).toBe(false)
		SessionWritersModule.tagged.set()
		SessionWritersModule.tagged.setMetadata("k", "v")
		ExpectFunction(SessionWritersModule.tagged.exists()).toBe(true)
		SessionWritersModule.tagged.remove()
		ExpectFunction(SessionWritersModule.tagged.exists()).toBe(false)
		ExpectFunction(FakeEngine.calls).toEqual({
			"SetSession(level2b, tagged, Tag)",
			"SetMetadata(tagged, k, v)",
			"RemoveSession(tagged)"
		})
	end)
	ItFunction("getMetadata reads the engine's value for the row's session, nil when absent, without a write", function()
		-- upvalues: NavigationSessionHarnessModule (upval), CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
		local SessionWritersModule = CreateSessionWritersModule(list, function()
			-- upvalues: FakeEngine (copy)
			return FakeEngine
		end)
		ExpectFunction(SessionWritersModule.grouped.getMetadata("first")).toBeNil()
		SessionWritersModule.grouped.set({ first = "a" })
		ExpectFunction(SessionWritersModule.grouped.getMetadata("first")).toBe("a")
		ExpectFunction(SessionWritersModule.grouped.getMetadata("second")).toBeNil()
		ExpectFunction(SessionWritersModule.tagged.getMetadata("first")).toBeNil()
		ExpectFunction(#FakeEngine.calls).toBe(5)
	end)
	ItFunction("logs a failing engine call and never raises it", function()
		-- upvalues: CreateSessionWritersModule (upval), list (upval), ExpectFunction (upval)
		local SessionWritersModule = CreateSessionWritersModule(list, function()
			return {
				setSession = function(_, _, _)
					error("engine down")
				end,
				replaceSession = function() end,
				removeSession = function(_)
					error("engine down")
				end,
				removeSessionsWithMetadataKey = function() end,
				setMetadata = function() end,
				sessionExists = function()
					error("engine down")
				end,
				getMetadata = function(_, _)
					error("engine down")
				end
			}
		end)
		ExpectFunction(function()
			-- upvalues: SessionWritersModule (copy), ExpectFunction (upval)
			SessionWritersModule.tagged.set()
			ExpectFunction(SessionWritersModule.tagged.getMetadata("k")).toBeNil()
			SessionWritersModule.tagged.remove()
			SessionWritersModule.tagged.setMetadata("k", "v")
		end).never.toThrow()
		ExpectFunction(SessionWritersModule.tagged.exists()).toBe(false)
	end)
end)