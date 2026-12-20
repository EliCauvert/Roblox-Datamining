local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local CatalogModule = require(Parent.RoseChrome.catalog)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RoseSideSheetFooterModule = require(script.Parent.RoseSideSheetFooter)
local RoseSideSheetViewModule = require(script.Parent.RoseSideSheetView)
local MakeRoseSideSheetViewModelModule = require(script.Parent.makeRoseSideSheetViewModel)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function _(Sheet)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Sheet = Sheet }))
end

DescribeFunction("RoseSideSheetView", function()
	-- upvalues: ItFunction (copy), MakeRoseSideSheetViewModelModule (copy), TypedReactModule (copy), RoseSideSheetViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), ExpectFunction (copy), CatalogModule (copy), Callback (copy), RoseSideSheetFooterModule (copy)
	ItFunction("draws the header, the controls grid and the rows as Figma F1-F3", function()
		-- upvalues: MakeRoseSideSheetViewModelModule (upval), TypedReactModule (upval), RoseSideSheetViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), ExpectFunction (upval), CatalogModule (upval), Callback (upval)
		local List = {}
		local RoseSideSheetViewModelModule = MakeRoseSideSheetViewModelModule()
		
		function RoseSideSheetViewModelModule.onActivate(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Sheet = TypedReactModule.createElement(RoseSideSheetViewModule, { viewModel = RoseSideSheetViewModelModule })
		}))
		ExpectFunction(RenderResult.getByTestId("HeaderTitle").Text).toBe(CatalogModule.experience.name)
		
		for _, control in CatalogModule.controls do
			local ByTestId = RenderResult.getByTestId(control.id)
			ExpectFunction(ByTestId.Parent).toBe(RenderResult.getByTestId("Controls"))
			ExpectFunction(ByTestId:FindFirstChild("Circle"):HasTag("size-1400")).toBe(true)
		end
		local RowsByTestId = RenderResult.getByTestId("Rows")
		
		for i, row in CatalogModule.rows do
			local ByTestId = RenderResult.getByTestId(row.id)
			ExpectFunction(ByTestId.Parent).toBe(RowsByTestId)
			ExpectFunction(ByTestId:HasTag("size-full-1000")).toBe(true)
			ExpectFunction(ByTestId.LayoutOrder).toBe(i)
		end
		ExpectFunction(CatalogModule.rows[#CatalogModule.rows].id).toBe("debugSettings")
		Callback(RenderResult.getByTestId("chartsSheet"))
		Callback(RenderResult.getByTestId(CatalogModule.controls[1].id))
		ExpectFunction(List).toEqual({ "chartsSheet", CatalogModule.controls[1].id })
	end)
	ItFunction("draws the footer as the Leave and Respawn buttons in one row, Leave first", function()
		-- upvalues: TypedReactModule (upval), RoseSideSheetFooterModule (upval), MakeRoseSideSheetViewModelModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), CatalogModule (upval), ExpectFunction (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Sheet = TypedReactModule.createElement(RoseSideSheetFooterModule, { viewModel = MakeRoseSideSheetViewModelModule() })
		}))
		local ByTestId = RenderResult.getByTestId(CatalogModule.footer.leave.id)
		local ByTestId1 = RenderResult.getByTestId(CatalogModule.footer.respawn.id)
		ExpectFunction(ByTestId.Parent).toBe(ByTestId1.Parent)
		ExpectFunction(ByTestId.LayoutOrder).toBeLessThan(ByTestId1.LayoutOrder)
	end)
end)