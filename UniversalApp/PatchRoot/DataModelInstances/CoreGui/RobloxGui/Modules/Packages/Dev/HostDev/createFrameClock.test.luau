local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateFrameClockModule = require(script.Parent.createFrameClock)

local function createFakeHeartbeat()
	local Tbl = {}
	
	return {
		Connect = function(_, Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = true
			
			return {
				Disconnect = function()
					-- upvalues: Tbl (upval), Key (copy)
					Tbl[Key] = nil
				end
			}
		end
	}, function(p1)
		-- upvalues: Tbl (copy)
		for i in table.clone(Tbl) do
			i(p1)
		end
	end
end

DescribeFunction("createFrameClock", function()
	-- upvalues: ItFunction (copy), createFakeHeartbeat (copy), CreateFrameClockModule (copy), ExpectFunction (copy)
	ItFunction("fires a delay on the frame its time is reached, whatever the frame's wall length", function()
		-- upvalues: createFakeHeartbeat (upval), CreateFrameClockModule (upval), ExpectFunction (upval)
		for _, value in { 0.0001, 0.5 } do
			local FakeHeartbeat, FakeHeartbeat2 = createFakeHeartbeat()
			local FrameClockModule = CreateFrameClockModule(FakeHeartbeat)
			local Count = 0
			FrameClockModule.delay(0.25, function()
				-- upvalues: Count (ref)
				Count += 1
			end)
			
			for _ = 1, 14 do
				FakeHeartbeat2(value)
			end
			ExpectFunction(Count).toBe(0)
			FakeHeartbeat2(value)
			ExpectFunction(Count).toBe(1)
			FakeHeartbeat2(value)
			ExpectFunction(Count).toBe(1)
			FrameClockModule.stop()
		end
	end)
	ItFunction("moves wallTimeMillis only with frames", function()
		-- upvalues: createFakeHeartbeat (upval), CreateFrameClockModule (upval), ExpectFunction (upval)
		local FakeHeartbeat, FakeHeartbeat2 = createFakeHeartbeat()
		local FrameClockModule = CreateFrameClockModule(FakeHeartbeat)
		local WallTimeMillisResult = FrameClockModule.wallTimeMillis()
		ExpectFunction(FrameClockModule.wallTimeMillis()).toBe(WallTimeMillisResult)
		
		for _ = 1, 60 do
			FakeHeartbeat2(1)
		end
		ExpectFunction(FrameClockModule.now()).toBeCloseTo(1, 5)
		ExpectFunction(FrameClockModule.wallTimeMillis() - WallTimeMillisResult).toBeCloseTo(1000, 3)
		FrameClockModule.stop()
	end)
	ItFunction("advance fires what is due, a cancelled delay never fires, and pending counts the delays still to fire", function()
		-- upvalues: createFakeHeartbeat (upval), CreateFrameClockModule (upval), ExpectFunction (upval)
		local FrameClockModule = CreateFrameClockModule((createFakeHeartbeat()))
		local List = {}
		FrameClockModule.delay(1, function()
			-- upvalues: List (copy)
			table.insert(List, "a")
		end)
		local DelayResult: () -> () = FrameClockModule.delay(2, function()
			-- upvalues: List (copy)
			table.insert(List, "b")
		end)
		FrameClockModule.delay(3, function()
			-- upvalues: List (copy)
			table.insert(List, "c")
		end)
		ExpectFunction(FrameClockModule.pending()).toBe(3)
		DelayResult()
		ExpectFunction(FrameClockModule.pending()).toBe(2)
		FrameClockModule.advance(2.5)
		ExpectFunction(List).toEqual({ "a" })
		ExpectFunction(FrameClockModule.pending()).toBe(1)
		FrameClockModule.advance(1)
		ExpectFunction(List).toEqual({ "a", "c" })
		ExpectFunction(FrameClockModule.pending()).toBe(0)
		FrameClockModule.stop()
	end)
	ItFunction("fires the delays one advance covers in deadline order, not registration order", function()
		-- upvalues: createFakeHeartbeat (upval), CreateFrameClockModule (upval), ExpectFunction (upval)
		local FrameClockModule = CreateFrameClockModule((createFakeHeartbeat()))
		local List = {}
		local Callback = nil
		FrameClockModule.delay(10, function()
			-- upvalues: List (copy), Callback (ref)
			table.insert(List, "long")
			
			if Callback ~= nil then
				Callback()
			end
		end)
		Callback = FrameClockModule.delay(1, function()
			-- upvalues: List (copy)
			table.insert(List, "short")
		end)
		FrameClockModule.advance(10)
		ExpectFunction(List).toEqual({ "short", "long" })
		FrameClockModule.stop()
	end)
	ItFunction("stop ends time", function()
		-- upvalues: createFakeHeartbeat (upval), CreateFrameClockModule (upval), ExpectFunction (upval)
		local FakeHeartbeat, FakeHeartbeat2 = createFakeHeartbeat()
		local FrameClockModule = CreateFrameClockModule(FakeHeartbeat)
		FrameClockModule.stop()
		FakeHeartbeat2(1)
		ExpectFunction(FrameClockModule.now()).toBe(0)
	end)
end)