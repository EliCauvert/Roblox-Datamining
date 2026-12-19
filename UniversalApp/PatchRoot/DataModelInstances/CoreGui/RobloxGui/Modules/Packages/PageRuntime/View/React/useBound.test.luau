local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UseBoundModule = require(script.Parent.useBound)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("SHOULD return an inert nil binding for an absent bound prop", function()
	-- upvalues: UseBoundModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ExpectFunction (copy)
	local v1 = nil
	ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: UseBoundModule (upval), v1 (ref)
		v1 = UseBoundModule(nil)
		
		return nil
	end))
	ExpectFunction(v1:getValue()).toBeNil()
	ReactTestingLibraryModule.cleanup()
end)