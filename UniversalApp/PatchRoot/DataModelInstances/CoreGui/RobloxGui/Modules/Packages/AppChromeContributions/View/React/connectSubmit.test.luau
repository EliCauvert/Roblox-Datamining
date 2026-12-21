local JestGlobalsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ConnectSubmitModule = require(script.Parent.connectSubmit)

local function fakeTextBox()
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	
	return {
		Text = "cat",
		released = 0,
		Focused = BindableEvent2.Event,
		FocusLost = BindableEvent.Event,
		ReturnPressedFromOnScreenKeyboard = BindableEvent1.Event,
		ReleaseFocus = function(p1)
			p1.released += 1
		end
	}, BindableEvent, BindableEvent1, BindableEvent2
end

local function setup(p1)
	-- upvalues: fakeTextBox (copy), ConnectSubmitModule (copy)
	local FakeTextBoxResult, FakeTextBoxResult2, FakeTextBoxResult3, FakeTextBoxResult4 = fakeTextBox()
	local List = {}
	
	return FakeTextBoxResult, FakeTextBoxResult2, FakeTextBoxResult3, List, ConnectSubmitModule(FakeTextBoxResult, function(p2)
		-- upvalues: List (copy)
		table.insert(List, p2)
	end, function()
		-- upvalues: p1 (copy)
		return p1
	end), FakeTextBoxResult4
end

DescribeFunction("connectSubmit", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("SHOULD confirm the text on a focus loss with Enter when the last input is not touch", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Keyboard2, _, Keyboard4 = setup("Keyboard")
		Keyboard2:Fire(true, nil)
		task.wait()
		ExpectFunction(Keyboard4).toEqual({ "cat" })
	end)
	ItFunction("SHOULD NOT confirm a focus loss with Enter when the last input is touch", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Touch2, _, Touch4 = setup("Touch")
		Touch2:Fire(true, nil)
		task.wait()
		ExpectFunction(Touch4).toEqual({})
	end)
	ItFunction("SHOULD NOT confirm a focus loss without Enter", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Keyboard2, _, Keyboard4 = setup("Keyboard")
		Keyboard2:Fire(false, nil)
		task.wait()
		ExpectFunction(Keyboard4).toEqual({})
	end)
	ItFunction("SHOULD release focus and confirm on the on-screen keyboard's Return", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Touch, _, Touch3, Touch4 = setup("Touch")
		Touch3:Fire()
		task.wait()
		ExpectFunction(Touch.released).toBe(1)
		ExpectFunction(Touch4).toEqual({ "cat" })
	end)
	ItFunction("SHOULD confirm nothing after the disconnect", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Keyboard2, Keyboard3, Keyboard4, Keyboard5 = setup("Keyboard")
		Keyboard5()
		Keyboard2:Fire(true, nil)
		Keyboard3:Fire()
		task.wait()
		ExpectFunction(Keyboard4).toEqual({})
	end)
	ItFunction("SHOULD confirm one Return once when it fires both the on-screen Return and the focus loss with Enter", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Gamepad2, Gamepad3, Gamepad4 = setup("Gamepad")
		Gamepad3:Fire()
		Gamepad2:Fire(true, nil)
		task.wait()
		ExpectFunction(Gamepad4).toEqual({ "cat" })
	end)
	ItFunction("SHOULD confirm again after the box is focused again", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Keyboard2, _, Keyboard4, _, Keyboard6 = setup("Keyboard")
		Keyboard2:Fire(true, nil)
		Keyboard6:Fire()
		Keyboard2:Fire(true, nil)
		task.wait()
		ExpectFunction(Keyboard4).toEqual({ "cat", "cat" })
	end)
end)