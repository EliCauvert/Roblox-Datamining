local Parent = script:FindFirstAncestor("Adaptivity").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateReducedMotionModule = require(script.Parent.createReducedMotion)
DescribeFunction("createReducedMotion", function()
	-- upvalues: ItFunction (copy), CreateReducedMotionModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("follows ReducedMotion until cleanup", function()
		-- upvalues: CreateReducedMotionModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		local BindableEvent = Instance.new("BindableEvent")
		local config = {
			ReducedMotion = false,
			GetPropertyChangedSignal = function()
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event
			end
		}
		local ReducedMotionModule, ReducedMotionModule2 = CreateReducedMotionModule(config)
		ExpectFunction(ReducedMotionModule(false)).toBe(false)
		config.ReducedMotion = true
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(ReducedMotionModule(false)).toBe(true)
		ReducedMotionModule2()
		config.ReducedMotion = false
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(ReducedMotionModule(false)).toBe(true)
	end)
end)