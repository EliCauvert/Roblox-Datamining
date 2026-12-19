local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ReactResult = TooltipModule.react()
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function anchorLayoutOrder(p1)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List (copy), TooltipModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	Callback()
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local v1 = nil
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Tooltip = TypedReactModule.createElement(ReactResult, {
			viewModel = ViewModelParentModule.createChild(TooltipModule.definition, function()
				-- upvalues: p1 (copy)
				return p1
			end)(),
			children = TypedReactModule.createElement("Frame", {
				ref = function(p2)
					-- upvalues: v1 (ref)
					if p2 then
						v1 = p2
					end
				end
			})
		})
	}))
	
	return v1.Parent.LayoutOrder
end

DescribeFunction("Tooltip layoutOrder", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), anchorLayoutOrder (copy)
	ItFunction("SHOULD sort its anchor at the given layout order in a parent list", function()
		-- upvalues: ExpectFunction (upval), anchorLayoutOrder (upval)
		ExpectFunction((anchorLayoutOrder({ title = "T", layoutOrder = 7 }))).toBe(7)
	end)
	ItFunction("SHOULD leave the anchor at the default order when none is given", function()
		-- upvalues: ExpectFunction (upval), anchorLayoutOrder (upval)
		ExpectFunction((anchorLayoutOrder({ title = "T" }))).toBe(0)
	end)
end)