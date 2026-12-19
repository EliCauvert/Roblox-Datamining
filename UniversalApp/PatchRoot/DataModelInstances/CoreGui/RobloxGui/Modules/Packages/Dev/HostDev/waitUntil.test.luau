local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local WaitUntilModule = require(script.Parent.waitUntil)
ItFunction("returns once the predicate turns true, after yielding frames", function()
	-- upvalues: WaitUntilModule (copy), ExpectFunction (copy)
	local Flag = false
	task.defer(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	WaitUntilModule(function()
		-- upvalues: Flag (ref)
		return Flag
	end, "deferred write")
	ExpectFunction(Flag).toBe(true)
end)
ItFunction("names the label when the predicate never turns true", function()
	-- upvalues: ExpectFunction (copy), WaitUntilModule (copy)
	ExpectFunction(function()
		-- upvalues: WaitUntilModule (upval)
		WaitUntilModule(function(): boolean
			return false
		end, "never ready", 3)
	end).toThrow("waitUntil timed out: never ready")
end)
ItFunction("takes the caller's frame step between checks", function()
	-- upvalues: WaitUntilModule (copy), ExpectFunction (copy)
	local Count = 0
	WaitUntilModule(function(): boolean
		-- upvalues: Count (ref)
		return Count == 3
	end, "three steps", nil, function()
		-- upvalues: Count (ref)
		Count += 1
		task.wait()
	end)
	ExpectFunction(Count).toBe(3)
end)