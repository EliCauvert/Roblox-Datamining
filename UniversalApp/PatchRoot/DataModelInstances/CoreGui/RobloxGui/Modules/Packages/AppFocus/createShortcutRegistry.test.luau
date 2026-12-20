local Parent = script:FindFirstAncestor("AppFocus").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local CreateShortcutRegistryModule = require(script.Parent.createShortcutRegistry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect

local function fakeBinder()
	local t = {}
	
	return {
		bind = function(Key, Handler, KeyCodes)
			-- upvalues: t (copy)
			t[Key] = { handler = Handler, keyCodes = KeyCodes }
		end,
		unbind = function(Key)
			-- upvalues: t (copy)
			t[Key] = nil
		end,
		press = function(Value)
			-- upvalues: t (copy)
			for i, value in t do
				if table.find(value.keyCodes, Value) then
					return value.handler(i, Enum.UserInputState.Begin, { KeyCode = Value })
				end
			end
			return nil
		end
	}
end

DescribeFunction("createShortcutRegistry", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), fakeBinder (copy), CreateShortcutRegistryModule (copy), ExpectFunction (copy), ActionMapModule (copy)
	ItFunction("runs, sinks, respects text entry and `when`, refuses Back, lists labelled shortcuts", function()
		-- upvalues: SignalsModule (upval), fakeBinder (upval), CreateShortcutRegistryModule (upval), ExpectFunction (upval), ActionMapModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal(true)
		local FakeBinderResult = fakeBinder()
		local ShortcutRegistryModule = CreateShortcutRegistryModule(FakeBinderResult, Signal)
		local Count = 0
		local RegisterResult: () -> () = ShortcutRegistryModule.register({
			id = "rose.open",
			action = "Search",
			label = "Feature.Rose.Open",
			when = Signal1,
			activate = function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end
		})
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("Search", "Gamepad")[1])).toBe(Enum.ContextActionResult.Sink)
		Signal2(true)
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("Search", "Keyboard")[1])).toBe(Enum.ContextActionResult.Pass)
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("Search", "Gamepad")[1])).toBe(Enum.ContextActionResult.Sink)
		Signal2_1(false)
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("Search", "Gamepad")[1])).toBe(Enum.ContextActionResult.Pass)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(#ShortcutRegistryModule.getShortcuts(false)).toBe(0)
		Signal2_1(true)
		ExpectFunction(ShortcutRegistryModule.getShortcuts(false)[1].id).toBe("rose.open")
		ExpectFunction(function()
			-- upvalues: ShortcutRegistryModule (copy)
			ShortcutRegistryModule.register({
				id = "x",
				action = "NavigateBack",
				activate = function(): boolean
					return true
				end
			})
		end).toThrow()
		RegisterResult()
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("Search", "Gamepad")[1])).toBe(nil)
	end)
	ItFunction("runs a gamepad-key shortcut while a text box is focused", function()
		-- upvalues: fakeBinder (upval), CreateShortcutRegistryModule (upval), ExpectFunction (upval), ActionMapModule (upval)
		local FakeBinderResult = fakeBinder()
		local ShortcutRegistryModule = CreateShortcutRegistryModule(FakeBinderResult, function(): boolean
			return true
		end)
		local Count = 0
		ShortcutRegistryModule.register({
			id = "dpad.open",
			action = "TabForward",
			activate = function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end
		})
		ExpectFunction(FakeBinderResult.press(ActionMapModule.bindings("TabForward", "Gamepad")[1])).toBe(Enum.ContextActionResult.Sink)
		ExpectFunction(Count).toBe(1)
	end)
end)