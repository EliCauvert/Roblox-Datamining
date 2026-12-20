local Parent = script:FindFirstAncestor("Adaptivity").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("useFoundationPreferences", function()
	-- upvalues: ItFunction (copy), Callback (copy), UseFoundationPreferencesModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep one table while its three inputs are unchanged, and a new one when one changes", function()
		-- upvalues: Callback (upval), UseFoundationPreferencesModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local List = {}
		
		local function Probe(_)
			-- upvalues: UseFoundationPreferencesModule (upval), List (copy)
			table.insert(List, (UseFoundationPreferencesModule()))
			
			return nil
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(Probe, { tick = 1 })).rerender(TypedReactModule.createElement(Probe, { tick = 2 }))
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2]).toBe(List[1])
		ReactTestingLibraryModule.act(function()
			-- upvalues: CallbackResult2 (copy)
			CallbackResult2.setTokenScale(1.5)
			task.wait()
		end)
		local Entry = List[#List]
		ExpectFunction(Entry).never.toBe(List[1])
		ExpectFunction(Entry.scale).toBe(1.5)
		ExpectFunction(Entry.preferredTextSize).toBe(List[1].preferredTextSize)
		ExpectFunction(Entry.reducedMotion).toBe(List[1].reducedMotion)
	end)
end)