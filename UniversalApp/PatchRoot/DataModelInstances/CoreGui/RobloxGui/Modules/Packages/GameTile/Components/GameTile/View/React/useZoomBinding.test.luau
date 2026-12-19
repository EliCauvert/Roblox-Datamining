local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UseZoomBindingModule = require(script.Parent.useZoomBinding)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
JestGlobalsModule.afterEach(function()
	-- upvalues: Jest (copy), ReactTestingLibraryModule (copy)
	Jest.restoreAllMocks()
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("useZoomBinding", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), Jest (copy), UseZoomBindingModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD mount with at most the 2 effects of lua-apps' ZoomAnimatedFrame", function()
		-- upvalues: TypedReactModule (upval), Jest (upval), UseZoomBindingModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local UseEffectFunction = TypedReactModule.useEffect
		local Count = 0
		Jest.spyOn(TypedReactModule, "useEffect").mockImplementation(function(...)
			-- upvalues: Count (ref), UseEffectFunction (copy)
			Count += 1
			
			return UseEffectFunction(...)
		end)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseZoomBindingModule (upval)
			UseZoomBindingModule(true, false)
			
			return nil
		end))
		ExpectFunction(Count).toBeLessThanOrEqual(2)
	end)
end)