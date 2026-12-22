local Parent = script:FindFirstAncestor("Host").Parent
local CallGuardedModule = require(Parent.Host.callGuarded)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
ItFunction("reports a throwing listener with the source and does not throw", function()
	-- upvalues: ExpectFunction (copy), CallGuardedModule (copy)
	local List = {}
	
	local function reportError(Err, Context)
		-- upvalues: List (copy)
		table.insert(List, { err = Err, context = Context })
	end
	
	ExpectFunction(function()
		-- upvalues: CallGuardedModule (upval), reportError (copy)
		CallGuardedModule(reportError, "Test.onHide", function()
			error("broke", 0)
		end)
	end).never.toThrow()
	ExpectFunction(List).toEqual({ { err = "broke", context = { source = "Test.onHide" } } })
end)
ItFunction("passes the arguments through and reports nothing when the listener returns", function()
	-- upvalues: CallGuardedModule (copy), ExpectFunction (copy)
	local Count = 0
	local v1 = nil
	CallGuardedModule(function()
		-- upvalues: Count (ref)
		Count += 1
	end, "Test.onJoin", function(p1)
		-- upvalues: v1 (ref)
		v1 = p1
	end, 42)
	ExpectFunction(v1).toBe(42)
	ExpectFunction(Count).toBe(0)
end)