local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateRouteResourceSwitchModule = require(script.Parent.createRouteResourceSwitch)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createRouteResourceSwitch", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), CreateRouteResourceSwitchModule (copy), ExpectFunction (copy), CountNodesModule (copy)
	ItFunction("keeps the resource for one key, switches on a new key and builds once per key", function()
		-- upvalues: SignalsModule (upval), CreateRouteResourceSwitchModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ id = "a", other = "x" })
		local Ids = {}
		local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
			routeParameters = Signal,
			keyOf = function(p1)
				return p1.id
			end,
			resourceFor = function(p1): string
				-- upvalues: Ids (copy)
				table.insert(Ids, p1.id)
				
				return `resource {p1.id}`
			end
		})
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource a")
		Signal2({ id = "a", other = "y" })
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource a")
		Signal2({ id = "b" })
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource b")
		ExpectFunction(Ids).toEqual({ "a", "b" })
	end)
	ItFunction("treats a nil key and an empty key as different keys", function()
		-- upvalues: SignalsModule (upval), CreateRouteResourceSwitchModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({})
		local Count = 0
		local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
			routeParameters = Signal,
			keyOf = function(p1)
				return p1.key
			end,
			resourceFor = function(): number
				-- upvalues: Count (ref)
				Count += 1
				
				return Count
			end
		})
		ExpectFunction(RouteResourceSwitchModule(false)).toBe(1)
		Signal2({ key = "" })
		ExpectFunction(RouteResourceSwitchModule(false)).toBe(2)
	end)
	ItFunction("re-reads the same parameters when keyOf threw for them", function()
		-- upvalues: SignalsModule (upval), CreateRouteResourceSwitchModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ id = "a" })
		local Flag = false
		local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
			routeParameters = Signal,
			keyOf = function(p1)
				-- upvalues: Flag (ref)
				if Flag then
					Flag = false
					error("keyOf failed")
				end
				return p1.id
			end,
			resourceFor = function(p1): string
				return `resource {p1.id}`
			end
		})
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource a")
		Signal2({ id = "b" })
		Flag = true
		ExpectFunction(function()
			-- upvalues: RouteResourceSwitchModule (copy)
			RouteResourceSwitchModule(false)
		end).toThrow()
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource b")
	end)
	ItFunction("keeps the old resource and builds again on the next read when building the new one throws", function()
		-- upvalues: SignalsModule (upval), CreateRouteResourceSwitchModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ id = "a" })
		local Flag = false
		local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
			routeParameters = Signal,
			keyOf = function(p1)
				return p1.id
			end,
			resourceFor = function(p1): string
				-- upvalues: Flag (ref)
				if Flag and p1.id == "b" then
					Flag = false
					error("resourceFor failed")
				end
				return `resource {p1.id}`
			end
		})
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource a")
		Signal2({ id = "b" })
		Flag = true
		ExpectFunction(function()
			-- upvalues: RouteResourceSwitchModule (copy)
			RouteResourceSwitchModule(false)
		end).toThrow()
		ExpectFunction(RouteResourceSwitchModule(false)).toBe("resource b")
	end)
	ItFunction("creates no reactive node, to build or to switch", function()
		-- upvalues: SignalsModule (upval), CreateRouteResourceSwitchModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ id = "a" })
		local RouteResourceSwitchModule = CreateRouteResourceSwitchModule({
			routeParameters = Signal,
			keyOf = function(p1)
				return p1.id
			end,
			resourceFor = function(p1): string
				return `resource {p1.id}`
			end
		})
		ExpectFunction((CountNodesModule(function()
			-- upvalues: RouteResourceSwitchModule (copy), Signal2 (copy)
			RouteResourceSwitchModule(false)
			Signal2({ id = "b" })
			RouteResourceSwitchModule(false)
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
end)