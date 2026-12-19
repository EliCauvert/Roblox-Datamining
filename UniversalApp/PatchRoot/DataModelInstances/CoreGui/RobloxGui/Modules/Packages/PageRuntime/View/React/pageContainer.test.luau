local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ViewModelTreeModule = require(Parent.PageRuntime.ViewModelTree)
local PageContainerModule = require(Parent.PageRuntime.View.React.pageContainer)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function FOCUS_REF(_) end

DescribeFunction("pageContainer", function()
	-- upvalues: Callback (copy), FOCUS_REF (copy), ViewModelTreeModule (copy), SignalsModule (copy), PageContainerModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ExpectFunction (copy), ItFunction (copy)
	local function renderedInput(p1)
		-- upvalues: Callback (upval), FOCUS_REF (upval), ViewModelTreeModule (upval), SignalsModule (upval), PageContainerModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModel = {}
		ViewModelTreeModule.setDefaultFocusRef(ViewModel, SignalsModule.createComputed(function()
			-- upvalues: FOCUS_REF (copy)
			return FOCUS_REF
		end))
		local List = {}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(PageContainerModule(function()
			-- upvalues: List (copy)
			return function(p2)
				-- upvalues: List (upval)
				table.insert(List, p2)
				
				return nil
			end
		end, p1), { resource = nil, viewModel = ViewModel }))
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].viewModel).toBe(ViewModel)
		
		return List[1]
	end
	
	ItFunction("SHOULD hand the View the ViewModel's default-focus ref", function()
		-- upvalues: ExpectFunction (upval), renderedInput (copy), FOCUS_REF (upval)
		ExpectFunction(renderedInput().defaultFocusRef).toBe(FOCUS_REF)
	end)
	ItFunction("SHOULD hand a View that is no focus target the ViewModel only", function()
		-- upvalues: ExpectFunction (upval), renderedInput (copy)
		ExpectFunction(renderedInput({ isFocusTarget = false }).defaultFocusRef).toBeNil()
	end)
end)