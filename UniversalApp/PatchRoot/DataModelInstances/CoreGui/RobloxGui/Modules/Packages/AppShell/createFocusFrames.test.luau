local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CreateFocusFramesModule = require(script.Parent.createFocusFrames)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _(Name, Parent, Selectable)
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.Selectable = Selectable
	Frame.Parent = Parent
	
	return Frame
end

DescribeFunction("createFocusFrames: hasControl", function()
	-- upvalues: ItFunction (copy), CreateFocusFramesModule (copy), List (copy), SignalsModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("follows the registered default's Selectable controls", function()
		-- upvalues: CreateFocusFramesModule (upval), List (upval), SignalsModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		local FocusFramesModule = CreateFocusFramesModule()
		local Body = Instance.new("Frame")
		Body.Name = "Body"
		Body.Selectable = false
		Body.Parent = nil
		table.insert(List, function()
			-- upvalues: Body (copy)
			Body:Destroy()
		end)
		local List1 = {}
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: FocusFramesModule (copy)
			return FocusFramesModule.hasControl("dialog", p1)
		end)
		table.insert(List, (SignalsModule.createEffect(function(p1)
			-- upvalues: List1 (copy), Computed (copy)
			table.insert(List1, Computed(p1))
		end)))
		local Dialog: () -> () = FocusFramesModule.setDefault("dialog", Body)
		ExpectFunction(FocusFramesModule.hasControl("dialog", false)).toBe(false)
		local Action = Instance.new("Frame")
		Action.Name = "Action"
		Action.Selectable = true
		Action.Parent = Body
		DeliverSignalsModule()
		ExpectFunction(FocusFramesModule.hasControl("dialog", false)).toBe(true)
		Action:Destroy()
		DeliverSignalsModule()
		ExpectFunction(FocusFramesModule.hasControl("dialog", false)).toBe(false)
		ExpectFunction(List1).toEqual({ false, true, false })
		local Late = Instance.new("Frame")
		Late.Name = "Late"
		Late.Selectable = true
		Late.Parent = Body
		DeliverSignalsModule()
		Dialog()
		ExpectFunction(FocusFramesModule.hasControl("dialog", false)).toBe(false)
		ExpectFunction(List1).toEqual({
			false,
			true,
			false,
			true,
			false
		})
	end)
	ItFunction("is true at once for a default registered with a control", function()
		-- upvalues: CreateFocusFramesModule (upval), List (upval), ExpectFunction (upval)
		local FocusFramesModule = CreateFocusFramesModule()
		local Body = Instance.new("Frame")
		Body.Name = "Body"
		Body.Selectable = false
		Body.Parent = nil
		table.insert(List, function()
			-- upvalues: Body (copy)
			Body:Destroy()
		end)
		local Action = Instance.new("Frame")
		Action.Name = "Action"
		Action.Selectable = true
		Action.Parent = Body
		FocusFramesModule.setDefault("dialog", Body)
		ExpectFunction(FocusFramesModule.hasControl("dialog", false)).toBe(true)
		ExpectFunction(FocusFramesModule.hasControl("other", false)).toBe(false)
	end)
	ItFunction("reads an entry's shown getter until it is released", function()
		-- upvalues: CreateFocusFramesModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FocusFramesModule = CreateFocusFramesModule()
		local Signal, Signal2 = SignalsModule.createSignal(false)
		ExpectFunction(FocusFramesModule.shown("page", false)).toBe(false)
		local Page: () -> () = FocusFramesModule.setShown("page", Signal)
		ExpectFunction(FocusFramesModule.shown("page", false)).toBe(false)
		Signal2(true)
		ExpectFunction(FocusFramesModule.shown("page", false)).toBe(true)
		Page()
		ExpectFunction(FocusFramesModule.shown("page", false)).toBe(false)
	end)
end)