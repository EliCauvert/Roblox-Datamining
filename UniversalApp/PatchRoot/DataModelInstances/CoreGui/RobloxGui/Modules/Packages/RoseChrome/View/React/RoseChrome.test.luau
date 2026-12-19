local Parent = script:FindFirstAncestor("RoseChrome").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CatalogModule = require(Parent.RoseChrome.catalog)
local CreateRoseChromeViewModelModule = require(Parent.RoseChrome.createRoseChromeViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RoseChromeModule = require(Parent.RoseChrome.View.React.RoseChrome)

local function everyItem()
	-- upvalues: CatalogModule (copy)
	local List = { CatalogModule.footer.leave, CatalogModule.footer.respawn }
	
	for _, value in {
		CatalogModule.pill,
		CatalogModule.disabledTopBar,
		CatalogModule.controls,
		CatalogModule.rows
	} do
		for _, value1 in value do
			table.insert(List, value1)
		end
	end
	return List
end

local function _(Text: string): boolean
	return string.match(Text, "^rbx%a+://") ~= nil
end

DescribeFunction("RoseChrome", function()
	-- upvalues: ItFunction (copy), everyItem (copy), ExpectFunction (copy), FoundationModule (copy), CatalogModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), RoseChromeModule (copy), CreateRoseChromeViewModelModule (copy)
	ItFunction("uses a Foundation IconName or an image id for every element", function()
		-- upvalues: everyItem (upval), ExpectFunction (upval), FoundationModule (upval), CatalogModule (upval)
		for _, value in everyItem() do
			if value.icon ~= nil and string.match(value.icon, "^rbx%a+://") == nil then
				ExpectFunction(FoundationModule.Enums.IconName[value.icon]).toBeDefined()
			end
		end
		ExpectFunction(string.match(CatalogModule.experience.icon, "^rbx%a+://") ~= nil).toBe(true)
	end)
	ItFunction("draws only the tilt button that opens the side panel, and none of the disabled top bar items", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), RoseChromeModule (upval), CreateRoseChromeViewModelModule (upval), ExpectFunction (upval), CatalogModule (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Chrome = TypedReactModule.createElement(RoseChromeModule, { viewModel = CreateRoseChromeViewModelModule() })
		}))
		ExpectFunction(#CatalogModule.pill).toBe(1)
		ExpectFunction(RenderResult.getByTestId("menu")).toBeDefined()
		
		for _, value in CatalogModule.disabledTopBar do
			ExpectFunction(RenderResult.queryByTestId(value.id)).toBeNil()
		end
		for _, value1 in { "TopRight", "RightSide", "TopLeftStubs", "health" } do
			ExpectFunction(RenderResult.queryByTestId(value1)).toBeNil()
		end
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("reports the Pill as the one keep-out area while mounted, and removes it on unmount", function()
		-- upvalues: CreateRoseChromeViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), RoseChromeModule (upval), ExpectFunction (upval)
		local List = {}
		local List1 = {}
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		
		function RoseChromeViewModelModule.reportKeepOutArea(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		function RoseChromeViewModelModule.removeKeepOutArea(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end
		
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Chrome = TypedReactModule.createElement(RoseChromeModule, { viewModel = RoseChromeViewModelModule })
		}))
		table.sort(List)
		ExpectFunction(List).toEqual({ "Pill" })
		ExpectFunction(List1).toEqual({})
		RenderResult.unmount()
		table.sort(List1)
		ExpectFunction(List1).toEqual({ "Pill" })
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("lays out on its first frame: a re-render changes no element, and the pill is placed by scale", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), RoseChromeModule (upval), CreateRoseChromeViewModelModule (upval), CatalogModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function chrome()
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), RoseChromeModule (upval), CreateRoseChromeViewModelModule (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Chrome = TypedReactModule.createElement(RoseChromeModule, { viewModel = CreateRoseChromeViewModelModule() })
			})
		end
		
		local Ids = { "RoseChrome", "TopLeft", "Pill", "PillTray" }
		
		for _, value in CatalogModule.pill do
			table.insert(Ids, value.id)
		end
		local function snapshot(Callback)
			-- upvalues: Ids (copy)
			local List = {}
			
			for _, id in Ids do
				local CallbackResult = Callback(id)
				table.insert(List, `{id} {CallbackResult.Position} {CallbackResult.Size} {CallbackResult.AnchorPoint} {CallbackResult.AutomaticSize.Name}`)
			end
			return List
		end
		
		local RenderResult = ReactTestingLibraryModule.render(chrome())
		local SnapshotResult = snapshot(RenderResult.getByTestId)
		RenderResult.rerender(chrome())
		ExpectFunction((snapshot(RenderResult.getByTestId))).toEqual(SnapshotResult)
		local Position = RenderResult.getByTestId("TopLeft").Position
		ExpectFunction(Position.X.Offset).toBe(0)
		ExpectFunction(Position.Y.Offset).toBe(0)
		ReactTestingLibraryModule.cleanup()
	end)
end)