local Parent = script:FindFirstAncestor("AppFocus").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateFocusManagerModule = require(script.Parent.createFocusManager)
local CreateHoldGestureModule = require(script.Parent.createHoldGesture)
local GetButtonHoldStoreFunction = require(script.Parent.createButtonHoldStore).getButtonHoldStore
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function fakeEvent()
	local List = {}
	
	return {
		Connect = function(_, Value)
			-- upvalues: List (copy)
			table.insert(List, Value)
			
			return {
				Disconnect = function()
					-- upvalues: List (upval), Value (copy)
					table.remove(List, table.find(List, Value))
				end
			}
		end,
		Fire = function(_, ...)
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value(...)
			end
		end
	}
end

ItFunction("SHOULD complete a key, touch and mouse hold once each and swallow only the press that ends it", function()
	-- upvalues: Callback (copy), Jest (copy), CreateFocusManagerModule (copy), fakeEvent (copy), CreateHoldGestureModule (copy), ExpectFunction (copy), GetButtonHoldStoreFunction (copy)
	local CallbackResult = Callback()
	local v1 = nil
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({
		holdOnTarget = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
			
			return function()
				-- upvalues: v1 (upval)
				v1 = nil
			end
		end
	})
	local FakeEventResult = fakeEvent()
	local Target = {
		TouchLongPress = fakeEvent(),
		InputBegan = fakeEvent(),
		InputEnded = fakeEvent(),
		GetPropertyChangedSignal = function()
			-- upvalues: FakeEventResult (copy)
			return FakeEventResult
		end
	}
	local FnResult = Jest.fn()
	local HoldGestureModule = CreateHoldGestureModule({
		action = "HoldToPlay",
		hasTouch = true,
		hasMouse = true,
		suppressPressFrom = "intent",
		target = Target,
		onHold = FnResult
	})
	ExpectFunction(v1).toBeNil()
	HoldGestureModule.setSelected(true)
	ExpectFunction(v1.action).toBe("HoldToPlay")
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false)).toEqual({})
	v1.onHoldChanged(0)
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false).HoldToPlay).never.toBe(nil)
	ExpectFunction(HoldGestureModule.consumePress()).toBe(false)
	v1.onIntent()
	v1.onComplete()
	ExpectFunction(FnResult).toHaveBeenCalledWith("Key")
	v1.onHoldChanged(nil)
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false)).toEqual({})
	ExpectFunction(HoldGestureModule.consumePress()).toBe(true)
	CallbackResult.advance(0)
	ExpectFunction(HoldGestureModule.consumePress()).toBe(false)
	HoldGestureModule.setSelected(false)
	ExpectFunction(v1).toBeNil()
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Change)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith("Touch")
	ExpectFunction(HoldGestureModule.consumePress()).toBe(true)
	ExpectFunction(HoldGestureModule.consumePress()).toBe(false)
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
	FakeEventResult:Fire()
	ExpectFunction(HoldGestureModule.consumePress()).toBe(false)
	local config = { UserInputType = Enum.UserInputType.MouseButton1 }
	Target.InputBegan:Fire(config)
	CallbackResult.advance(0.5)
	Target.InputEnded:Fire(config)
	CallbackResult.advance(1)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
	Target.InputBegan:Fire(config)
	CallbackResult.advance(0.8)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(4)
	ExpectFunction(FnResult).toHaveBeenLastCalledWith("Mouse")
	HoldGestureModule.stop()
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(4)
	local HoldGestureModule1 = CreateHoldGestureModule({
		action = "HoldToPlay",
		eventName = "HoldToAddFriend",
		suppressPressFrom = "complete",
		target = Target,
		keyCodes = { Enum.KeyCode.ButtonX },
		onHold = function() end
	})
	HoldGestureModule1.setSelected(true)
	ExpectFunction(v1.action).toBe("HoldToPlay")
	ExpectFunction(v1.eventName).toBe("HoldToAddFriend")
	v1.onHoldChanged(0)
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false).HoldToPlay).toBeNil()
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false).HoldToAddFriend).never.toBeNil()
	v1.onHoldChanged(nil)
	ExpectFunction(GetButtonHoldStoreFunction().getHolds(false)).toEqual({})
	HoldGestureModule1.stop()
end)
ItFunction("SHOULD cost a keys-only tile at most lua-apps' 2 effects and 2 connections, and arm once per selection", function()
	-- upvalues: Callback (copy), Jest (copy), CreateFocusManagerModule (copy), CountNodesModule (copy), CreateHoldGestureModule (copy), ExpectFunction (copy)
	Callback()
	local Count = 0
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({
		holdOnTarget = function()
			-- upvalues: Count (ref)
			Count += 1
			
			return function() end
		end
	})
	local Count1 = 0
	local Target = {
		TouchLongPress = {
			Connect = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
				
				return { Disconnect = function() end }
			end
		},
		InputBegan = {
			Connect = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
				
				return { Disconnect = function() end }
			end
		},
		InputEnded = {
			Connect = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
				
				return { Disconnect = function() end }
			end
		},
		GetPropertyChangedSignal = function()
			-- upvalues: Count1 (ref)
			return {
				Connect = function()
					-- upvalues: Count1 (upval)
					Count1 += 1
					
					return { Disconnect = function() end }
				end
			}
		end
	}
	local v1 = nil
	ExpectFunction(CountNodesModule(function()
		-- upvalues: v1 (ref), CreateHoldGestureModule (upval), Target (copy)
		v1 = CreateHoldGestureModule({
			action = "HoldToPlay",
			suppressPressFrom = "intent",
			target = Target,
			onHold = function() end
		})
	end).effects).toBeLessThanOrEqual(2)
	ExpectFunction(Count1).toBeLessThanOrEqual(2)
	ExpectFunction(Count).toBe(0)
	v1.setSelected(true)
	v1.setSelected(true)
	ExpectFunction(Count).toBeLessThanOrEqual(1)
end)
ItFunction("SHOULD run a touch hold once per long press, whatever GuiState does between its states", function()
	-- upvalues: Callback (copy), Jest (copy), CreateFocusManagerModule (copy), fakeEvent (copy), CreateHoldGestureModule (copy), ExpectFunction (copy)
	Callback()
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({
		holdOnTarget = function()
			return function() end
		end
	})
	local FakeEventResult = fakeEvent()
	local Target = {
		TouchLongPress = fakeEvent(),
		InputBegan = fakeEvent(),
		InputEnded = fakeEvent(),
		GetPropertyChangedSignal = function()
			-- upvalues: FakeEventResult (copy)
			return FakeEventResult
		end
	}
	local FnResult = Jest.fn()
	local HoldGestureModule = CreateHoldGestureModule({
		action = "HoldToPlay",
		hasTouch = true,
		hasMouse = false,
		suppressPressFrom = "intent",
		target = Target,
		onHold = FnResult
	})
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
	FakeEventResult:Fire()
	Target.TouchLongPress:Fire({}, Enum.UserInputState.Change)
	Target.TouchLongPress:Fire({}, Enum.UserInputState.End)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(HoldGestureModule.consumePress()).toBe(true)
	HoldGestureModule.stop()
end)