local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
Jest.mock(script.Parent.App, function()
	return function()
		return nil
	end
end)
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy)
	return (setmetatable({
		FoundationProvider = function()
			error("seeded provider throw")
		end
	}, { __index = Jest.requireActual(Parent.Foundation) }))
end)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("SHOULD catch, blank and report a throw in the FoundationProvider under the root boundary", function()
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), UniversalAppRootModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	ExpectFunction(#ReactTestingLibraryModule.render(TypedReactModule.createElement(UniversalAppRootModule, { app = {} })).container:GetChildren()).toBe(0)
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("seeded provider throw")
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("[LuaAppRootErrorBoundary]")
end)