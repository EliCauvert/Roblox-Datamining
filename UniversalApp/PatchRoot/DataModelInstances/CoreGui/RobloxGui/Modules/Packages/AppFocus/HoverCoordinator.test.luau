local Parent = script:FindFirstAncestor("AppFocus").Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local HoverCoordinatorModule = require(script.Parent.HoverCoordinator)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _()
	-- upvalues: CreateFakeHostModule (copy), HoverCoordinatorModule (copy), List (copy)
	local FakeHostModule = CreateFakeHostModule()
	local NewHoverCoordinator = HoverCoordinatorModule.new(FakeHostModule)
	table.insert(List, NewHoverCoordinator.dispose)
	
	return NewHoverCoordinator, FakeHostModule
end

local _ = function(p1)
	-- upvalues: Jest (copy), List (copy), SignalsModule (copy)
	local FnResult = Jest.fn()
	local v1 = false
	table.insert(List, SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v1 (ref), FnResult (copy)
		local v2 = p1(p2)
		
		if v1 then
			FnResult(v2)
		end
		v1 = true
	end))
	
	return FnResult
end

DescribeFunction("HoverCoordinator", function()
	-- upvalues: ItFunction (copy), CreateFakeHostModule (copy), HoverCoordinatorModule (copy), List (copy), Jest (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold a second enter in the waiting slot and hand hover to it when the hovered tile leaves", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), Jest (upval), SignalsModule (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		local GetHoveredKey = NewHoverCoordinator.getHoveredKey
		local FnResult = Jest.fn()
		local v1 = false
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: GetHoveredKey (copy), v1 (ref), FnResult (copy)
			local v2 = GetHoveredKey(p1)
			
			if v1 then
				FnResult(v2)
			end
			v1 = true
		end))
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("b")
		ExpectFunction(NewHoverCoordinator:isHovered("a")(false)).toBe(true)
		ExpectFunction(NewHoverCoordinator:isHovered("b")(false)).toBe(false)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		NewHoverCoordinator:cancelHover("a")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBe("b")
		ExpectFunction(FnResult).toHaveBeenLastCalledWith("b")
		NewHoverCoordinator:cancelHover("b")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBeNil()
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(nil)
	end)
	ItFunction("SHOULD let a third enter take hover and ignore the first two tiles' later leaves", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("b")
		NewHoverCoordinator:requestHover("c")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBe("c")
		ExpectFunction(NewHoverCoordinator:isHovered("a")(false)).toBe(false)
		ExpectFunction(NewHoverCoordinator:isHovered("b")(false)).toBe(false)
		NewHoverCoordinator:cancelHover("a")
		NewHoverCoordinator:cancelHover("b")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBe("c")
	end)
	ItFunction("SHOULD clear the waiting slot when the waiting tile leaves", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("b")
		NewHoverCoordinator:cancelHover("b")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBe("a")
		NewHoverCoordinator:cancelHover("a")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBeNil()
	end)
	ItFunction("SHOULD clear the waiting slot on reset", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("b")
		NewHoverCoordinator:reset()
		NewHoverCoordinator:requestHover("c")
		NewHoverCoordinator:cancelHover("c")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBeNil()
	end)
	ItFunction("SHOULD wake only the two keys involved through isHovered", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), Jest (upval), SignalsModule (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		local A = NewHoverCoordinator:isHovered("a")
		local FnResult = Jest.fn()
		local v1 = false
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: A (copy), v1 (ref), FnResult (copy)
			local v2 = A(p1)
			
			if v1 then
				FnResult(v2)
			end
			v1 = true
		end))
		local B = NewHoverCoordinator:isHovered("b")
		local FnResult1 = Jest.fn()
		local v2 = false
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: B (copy), v2 (ref), FnResult1 (copy)
			local v3 = B(p1)
			
			if v2 then
				FnResult1(v3)
			end
			v2 = true
		end))
		local C = NewHoverCoordinator:isHovered("c")
		local FnResult2 = Jest.fn()
		local v3 = false
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: C (copy), v3 (ref), FnResult2 (copy)
			local v4 = C(p1)
			
			if v3 then
				FnResult2(v4)
			end
			v3 = true
		end))
		ExpectFunction(NewHoverCoordinator:isHovered("a")(false)).toBe(false)
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:requestHover("b")
		NewHoverCoordinator:cancelHover("a")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(false)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).toHaveBeenLastCalledWith(true)
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
		ExpectFunction(NewHoverCoordinator:isHovered("b")(false)).toBe(true)
	end)
	ItFunction("SHOULD clear on reset and on experience leave, notifying only when a tile was hovered", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), Jest (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local NewHoverCoordinator = HoverCoordinatorModule.new(FakeHostModule)
		table.insert(List, NewHoverCoordinator.dispose)
		local GetHoveredKeyFunction = NewHoverCoordinator.getHoveredKey
		local FnResult = Jest.fn()
		local v1 = false
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: GetHoveredKeyFunction (copy), v1 (ref), FnResult (copy)
			local v2 = GetHoveredKeyFunction(p1)
			
			if v1 then
				FnResult(v2)
			end
			v1 = true
		end))
		NewHoverCoordinator:reset()
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		NewHoverCoordinator:requestHover("a")
		NewHoverCoordinator:reset()
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBeNil()
		NewHoverCoordinator:requestHover("b")
		FakeHostModule.emit("experienceLeave")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBeNil()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(4)
		NewHoverCoordinator.dispose()
		NewHoverCoordinator:requestHover("c")
		FakeHostModule.emit("experienceLeave")
		ExpectFunction(NewHoverCoordinator.getHoveredKey(false)).toBe("c")
	end)
	ItFunction("SHOULD never show two hovered tiles or a hovered key that is not a live tile (seeded random sequence)", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		local _Random = Random.new(20261114)
		local list = {
			"a",
			"b",
			"c",
			"d",
			"e"
		}
		local t = {}
		local t1 = {}
		
		for _, value in list do
			t1[value] = NewHoverCoordinator:isHovered(value)
		end
		for _ = 1, 2000 do
			local Entry = list[_Random:NextInteger(1, #list)]
			local NextIntegerResult: number = _Random:NextInteger(1, 100)
			
			if NextIntegerResult <= 40 then
				t[Entry] = true
				NewHoverCoordinator:requestHover(Entry)
			elseif NextIntegerResult <= 70 then
				if t[Entry] then
					NewHoverCoordinator:cancelHover(Entry)
				end
			elseif NextIntegerResult <= 85 then
				if t[Entry] then
					t[Entry] = nil
					NewHoverCoordinator:cancelHover(Entry)
				end
			else
				NewHoverCoordinator:reset()
			end
			local HoveredKey = NewHoverCoordinator.getHoveredKey(false)
			local Count = 0
			
			for _, value1 in list do
				if t1[value1](false) then
					Count += 1
					ExpectFunction(value1).toBe(HoveredKey)
				end
			end
			ExpectFunction(Count <= 1).toBe(true)
			
			if HoveredKey ~= nil then
				ExpectFunction(t[HoveredKey]).toBe(true)
			end
		end
	end)
end)
DescribeFunction("HoverCoordinator cost", function()
	-- upvalues: ItFunction (copy), CreateFakeHostModule (copy), HoverCoordinatorModule (copy), List (copy), CountNodesModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD cost a tile at most the ruled 1 signal for its hover read, with no computed or effect", function()
		-- upvalues: CreateFakeHostModule (upval), HoverCoordinatorModule (upval), List (upval), CountNodesModule (upval), ExpectFunction (upval)
		local NewHoverCoordinator = HoverCoordinatorModule.new((CreateFakeHostModule()))
		table.insert(List, NewHoverCoordinator.dispose)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: NewHoverCoordinator (copy)
			NewHoverCoordinator:isHovered("tile-1")
		end)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(0)
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
	end)
end)