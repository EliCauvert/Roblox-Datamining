local Parent = script:FindFirstAncestor("AppFocus").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TraversalModule = require(script.Parent.traversal)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function createService()
	local t = {}
	local Count = 0
	
	return {
		registerFocusBehavior = function(_, Key, p1)
			-- upvalues: t (copy)
			t[Key] = p1
		end,
		deregisterFocusBehavior = function(_, Key, p1)
			-- upvalues: t (copy), Count (ref)
			if t[Key] == p1 then
				t[Key] = nil
			end
			Count += 1
		end,
		behaviorOf = function(_, Frame)
			-- upvalues: t (copy)
			return t[Frame]
		end,
		deregisterCount = function(_)
			-- upvalues: Count (ref)
			return Count
		end
	}
end

local function _(Parent)
	local Frame = Instance.new("Frame")
	Frame.Parent = Parent
	
	return Frame
end

DescribeFunction("props", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), ItFunction (copy), ExpectFunction (copy), TraversalModule (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback()
	end)
	ItFunction("isolated stops all four sides", function()
		-- upvalues: ExpectFunction (upval), TraversalModule (upval)
		ExpectFunction(TraversalModule.isolated.SelectionBehaviorUp).toBe(Enum.SelectionBehavior.Stop)
		ExpectFunction(TraversalModule.isolated.SelectionBehaviorDown).toBe(Enum.SelectionBehavior.Stop)
		ExpectFunction(TraversalModule.isolated.SelectionBehaviorLeft).toBe(Enum.SelectionBehavior.Stop)
		ExpectFunction(TraversalModule.isolated.SelectionBehaviorRight).toBe(Enum.SelectionBehavior.Stop)
	end)
	ItFunction("returns the same frozen table for the same sides and a different one for different sides", function()
		-- upvalues: TraversalModule (upval), ExpectFunction (upval)
		local GroupPropsResult = TraversalModule.groupProps({
			left = Enum.SelectionBehavior.Escape,
			right = Enum.SelectionBehavior.Stop
		})
		local GroupPropsResult1 = TraversalModule.groupProps({
			left = Enum.SelectionBehavior.Stop,
			right = Enum.SelectionBehavior.Stop
		})
		ExpectFunction(GroupPropsResult).toBe((TraversalModule.groupProps({
			left = Enum.SelectionBehavior.Escape,
			right = Enum.SelectionBehavior.Stop
		})))
		ExpectFunction(GroupPropsResult).never.toBe(GroupPropsResult1)
		ExpectFunction(table.isfrozen(GroupPropsResult)).toBe(true)
		ExpectFunction(GroupPropsResult.SelectionBehaviorUp).toBeNil()
		ExpectFunction(GroupPropsResult.SelectionBehaviorLeft).toBe(Enum.SelectionBehavior.Escape)
	end)
	ItFunction("a frame's props add SelectionGroup, leave unset sides unwritten and are the caller's to extend", function()
		-- upvalues: TraversalModule (upval), ExpectFunction (upval)
		local GroupFramePropsResult = TraversalModule.groupFrameProps({ right = Enum.SelectionBehavior.Stop })
		ExpectFunction(GroupFramePropsResult.SelectionGroup).toBe(true)
		ExpectFunction(GroupFramePropsResult.SelectionBehaviorRight).toBe(Enum.SelectionBehavior.Stop)
		ExpectFunction(GroupFramePropsResult.SelectionBehaviorLeft).toBeNil()
		ExpectFunction(table.isfrozen(GroupFramePropsResult)).toBe(false)
		ExpectFunction(TraversalModule.groupFrameProps({ right = Enum.SelectionBehavior.Stop })).never.toBe(GroupFramePropsResult)
	end)
	ItFunction("isGroup reads SelectionGroup", function()
		-- upvalues: ExpectFunction (upval), TraversalModule (upval)
		local Frame = Instance.new("Frame")
		ExpectFunction(TraversalModule.isGroup(Frame)).toBe(false)
		Frame.SelectionGroup = true
		ExpectFunction(TraversalModule.isGroup(Frame)).toBe(true)
	end)
end)
DescribeFunction("redirectOnEntry", function()
	-- upvalues: ItFunction (copy), createService (copy), TraversalModule (copy), ExpectFunction (copy)
	ItFunction("tries the remembered selection, then the restore target, then the targets, in that order", function()
		-- upvalues: createService (upval), TraversalModule (upval), ExpectFunction (upval)
		local Service = createService()
		local Frame = Instance.new("Frame")
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local Frame2 = Instance.new("Frame")
		Frame2.Parent = Frame
		local Frame3 = Instance.new("Frame")
		Frame3.Parent = Frame
		TraversalModule.redirectOnEntry(Service, Frame, {
			targets = function()
				-- upvalues: Frame3 (copy)
				return { Frame3 }
			end,
			restore = function()
				-- upvalues: Frame2 (copy)
				return Frame2
			end
		})
		local BehaviorOfResult = Service:behaviorOf(Frame)
		ExpectFunction(BehaviorOfResult.getTargets()).toEqual({ Frame2, Frame3 })
		BehaviorOfResult.onDescendantFocusChanged(Frame1)
		ExpectFunction(BehaviorOfResult.getTargets()).toEqual({ Frame1, Frame3 })
	end)
	ItFunction("skips a remembered or restore object that is no longer inside the frame", function()
		-- upvalues: createService (upval), TraversalModule (upval), ExpectFunction (upval)
		local Service = createService()
		local Frame = Instance.new("Frame")
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local Frame2 = Instance.new("Frame")
		Frame2.Parent = nil
		local Frame3 = Instance.new("Frame")
		Frame3.Parent = Frame
		TraversalModule.redirectOnEntry(Service, Frame, {
			targets = function()
				-- upvalues: Frame3 (copy)
				return { Frame3 }
			end,
			restore = function()
				-- upvalues: Frame2 (copy)
				return Frame2
			end
		})
		local BehaviorOfResult = Service:behaviorOf(Frame)
		BehaviorOfResult.onDescendantFocusChanged(Frame1)
		Frame1.Parent = nil
		ExpectFunction(BehaviorOfResult.getTargets()).toEqual({ Frame3 })
	end)
	ItFunction("keeps the remembered selection after the selection leaves", function()
		-- upvalues: createService (upval), TraversalModule (upval), ExpectFunction (upval)
		local Service = createService()
		local Frame = Instance.new("Frame")
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		TraversalModule.redirectOnEntry(Service, Frame, {
			targets = function()
				return {}
			end
		})
		local BehaviorOfResult = Service:behaviorOf(Frame)
		BehaviorOfResult.onDescendantFocusChanged(Frame1)
		BehaviorOfResult.onDescendantFocusChanged(nil)
		ExpectFunction(BehaviorOfResult.getTargets()).toEqual({ Frame1 })
	end)
	ItFunction("a remembered selection that was destroyed no longer redirects", function()
		-- upvalues: createService (upval), TraversalModule (upval), ExpectFunction (upval)
		local Service = createService()
		local Frame = Instance.new("Frame")
		Frame.Parent = nil
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		TraversalModule.redirectOnEntry(Service, Frame, {
			targets = function()
				return {}
			end
		})
		local BehaviorOfResult = Service:behaviorOf(Frame)
		BehaviorOfResult.onDescendantFocusChanged(Frame1)
		BehaviorOfResult.onDescendantFocusChanged(nil)
		Frame1:Destroy()
		ExpectFunction(BehaviorOfResult.getTargets()).toEqual({})
	end)
	ItFunction("the release deregisters once", function()
		-- upvalues: createService (upval), TraversalModule (upval), ExpectFunction (upval)
		local Service = createService()
		local Frame = Instance.new("Frame")
		Frame.Parent = nil
		local RedirectOnEntryResult: () -> () = TraversalModule.redirectOnEntry(Service, Frame, {
			targets = function()
				return {}
			end
		})
		RedirectOnEntryResult()
		RedirectOnEntryResult()
		ExpectFunction(Service:behaviorOf(Frame)).toBeNil()
		ExpectFunction(Service:deregisterCount()).toBe(1)
	end)
end)