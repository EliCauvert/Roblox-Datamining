local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(script.Parent.App, function()
	return function()
		return nil
	end
end)
local ReducedMotion = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), ReducedMotion (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	local function Probe()
		-- upvalues: RequireActualResult (copy), ReducedMotion (upval)
		ReducedMotion = RequireActualResult.Hooks.usePreferences().reducedMotion
		
		return nil
	end
	
	return (setmetatable({
		FoundationProvider = function(p1)
			-- upvalues: TypedReactModule (copy), RequireActualResult (copy), Probe (copy)
			return TypedReactModule.createElement(RequireActualResult.FoundationProvider, p1, {
				App = TypedReactModule.createElement(TypedReactModule.Fragment, nil, p1.children),
				Probe = TypedReactModule.createElement(Probe)
			})
		end
	}, { __index = RequireActualResult }))
end)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ReducedMotion1 = UserGameSettings.ReducedMotion
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), UserGameSettings (copy), ReducedMotion1 (copy)
	ReactTestingLibraryModule.cleanup()
	UserGameSettings.ReducedMotion = ReducedMotion1
end)
ItFunction("SHOULD pass the user's reduced motion setting to Foundation under the app root (Root)", function()
	-- upvalues: Callback (copy), UserGameSettings (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), UniversalAppRootModule (copy), ExpectFunction (copy), ReducedMotion (ref)
	Callback()
	UserGameSettings.ReducedMotion = true
	ReactTestingLibraryModule.render(TypedReactModule.createElement(UniversalAppRootModule, { app = {} }))
	ExpectFunction(ReducedMotion).toBe(true)
	ReactTestingLibraryModule.cleanup()
	UserGameSettings.ReducedMotion = false
	task.wait()
	ReactTestingLibraryModule.render(TypedReactModule.createElement(UniversalAppRootModule, { app = {} }))
	ExpectFunction(ReducedMotion).toBe(false)
end)