local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local RevealTextModule = require(Components.RevealText)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function mount(RevealInterval, Callback1)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), RevealTextModule (copy)
	local CallbackResult = Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	
	return CallbackResult, ViewModelParentModule.createChild(RevealTextModule.definition, function(p1)
		-- upvalues: Callback1 (copy), RevealInterval (copy)
		local T = if Callback1 == nil then {} else Callback1(p1)
		
		return {
			debugName = "Reveal",
			sduiContext = {
				dataUpdatedTimestamp = 0,
				appPage = T.sduiPage or "Home",
				dependencies = {}
			},
			analyticsContext = {},
			componentConfig = {
				componentType = "RevealText",
				props = {},
				analyticsContext = {}
			},
			layoutOrder = T.layoutOrder,
			text = T.text or "one two three",
			revealInterval = RevealInterval
		}
	end)(false), ViewModelParentModule2
end

DescribeFunction("RevealText", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("SHOULD reveal one frame per interval", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult, MountResult2, MountResult3 = mount(1)
		ExpectFunction(MountResult2.text(false)).toBe("one")
		MountResult.advance(1.1)
		ExpectFunction(MountResult2.text(false)).toBe("one two")
		MountResult.advance(1)
		ExpectFunction(MountResult2.text(false)).toBe("one two three")
		MountResult.advance(5)
		ExpectFunction(MountResult2.text(false)).toBe("one two three")
		MountResult3()
	end)
	ItFunction("SHOULD show the whole text at once with an interval of 0", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2, MountResult3 = mount(0)
		ExpectFunction(MountResult2.text(false)).toBe("one two three")
		MountResult3()
	end)
	ItFunction("SHOULD keep its frame and timer when an input other than the text, delimiter or interval changes", function()
		-- upvalues: SignalsModule (upval), mount (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({})
		local MountResult, MountResult2, MountResult3 = mount(1, Signal)
		MountResult.advance(1.1)
		ExpectFunction(MountResult2.text(false)).toBe("one two")
		Signal2({ layoutOrder = 4, sduiPage = "Search" })
		ExpectFunction(MountResult2.text(false)).toBe("one two")
		MountResult.advance(1)
		ExpectFunction(MountResult2.text(false)).toBe("one two three")
		MountResult3()
	end)
	ItFunction("SHOULD start again from the first frame when the text changes", function()
		-- upvalues: SignalsModule (upval), mount (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({})
		local MountResult, MountResult2, MountResult3 = mount(1, Signal)
		MountResult.advance(2.1)
		Signal2({ text = "four five" })
		ExpectFunction(MountResult2.text(false)).toBe("four")
		MountResult.advance(1)
		ExpectFunction(MountResult2.text(false)).toBe("four five")
		MountResult3()
	end)
	ItFunction("SHOULD give the View the whole text for its sizer and the inputs, not a props table for Foundation", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2, MountResult3 = mount(1)
		ExpectFunction(MountResult2.fullText(false)).toBe("one two three")
		ExpectFunction(MountResult2.inputs(false).text).toBe("one two three")
		MountResult3()
	end)
end)