local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local HeaderActionsModule = require(Parent.AppChromeContributions.Generated.HeaderActions)
local CreateFunction = require(Parent.AppChromeContributions.headerWidgets).create
local CreateViewModelsModule = require(Parent.AppChromeContributions.createViewModels)
local HeaderBarWidgetsModule = require(Parent.AppChromeContributions.View.React.headerBarWidgets)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
local IconName = FoundationModule.Enums.IconName
local config = {
	search = {
		testId = "--topbar-button-search",
		icon = IconName.MagnifyingGlass
	},
	buyRobux = { testId = "--topbar-button-robux", icon = IconName.Robux },
	notifications = {
		testId = "--foundation-icon-button",
		icon = IconName.Bell
	}
}

local function icon(): string
	return "icon"
end

local function wide(): string
	return "inline"
end

local Display = nil

local function render(Action, Icon, XOffset, p1)
	-- upvalues: Callback (copy), Display (ref), ShellTestStructureModule (copy), CreateAppShellModule (copy), List (copy), CreateViewModelParentModule (copy), CreateViewModelsModule (copy), icon (copy), TypedReactModule (copy), HeaderBarWidgetsModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback()
	Display = CallbackResult2
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	table.insert(List, AppShellModule.destroy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	table.insert(List, ViewModelParentModule2)
	local Key = AppShellModule.active(false).activePage.key
	local Element = TypedReactModule.createElement(HeaderBarWidgetsModule((CreateViewModelsModule({
		viewModelParent = ViewModelParentModule,
		shell = AppShellModule,
		activeHeaderKey = function()
			-- upvalues: Key (copy)
			return Key
		end,
		barVisibleOf = function()
			return function(): boolean
				return true
			end
		end,
		declaredActionsOf = function()
			return function()
				return { "userInfo", "search", "notifications", "buyRobux" }
			end
		end,
		headerFitOf = function()
			-- upvalues: Icon (copy), icon (upval)
			return { formOf = Icon or icon }
		end,
		headerRatioOf = function()
			return function(): number
				return 1
			end
		end
	}))).HeaderBarAction, {
		entryKey = "entry",
		action = Action,
		headerKey = p1 or Key,
		form = Icon or icon,
		shell = AppShellModule
	})
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { scale = 1 } }, {
		Row = TypedReactModule.createElement("Frame", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 100),
			BackgroundTransparency = 1,
			[TypedReactModule.Tag] = "data-testid=WidgetRow"
		}, {
			Layout = TypedReactModule.createElement("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal }),
			Action = if XOffset then TypedReactModule.createElement("Frame", {
				Size = UDim2.new(0, XOffset, 1, 0),
				BackgroundTransparency = 1,
				[TypedReactModule.Tag] = "data-testid=WidgetSlot"
			}, { Widget = Element }) else Element
		})
	}))
end

DescribeFunction("headerBarWidgets HeaderBarAction", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), List (copy), config (copy), ItFunction (copy), render (copy), ExpectFunction (copy), Callback1 (copy), HeaderActionsModule (copy), icon (copy), CreateFunction (copy), Display (ref), CreateFoundationChromeMetricsModule (copy), wide (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (upval)
		ReactTestingLibraryModule.cleanup()
		
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	
	for i, value in config do
		ItFunction(`draws {i} as a circular {value.icon} IconButton, testId {value.testId}, no visible badge`, function()
			-- upvalues: render (upval), i (copy), value (copy), ExpectFunction (upval), Callback1 (upval)
			local RenderResult = render(i)
			local ByTestId = RenderResult.getByTestId(value.testId)
			ExpectFunction(RenderResult.getByTestId(`{value.testId}--icon`).Text).toBe(value.icon)
			ExpectFunction(ByTestId.Selectable).toBe(true)
			Callback1(function()
				-- upvalues: RenderResult (copy), value (upval), ExpectFunction (upval), ByTestId (copy)
				local ByTestId1 = RenderResult.getByTestId(`{value.testId}--corner-radius`)
				ExpectFunction(ByTestId.AbsoluteSize.Y > 0).toBe(true)
				ExpectFunction(ByTestId.AbsoluteSize.Y <= ByTestId1.CornerRadius.Offset * 2).toBe(true)
			end)
			local FoundationStatusIndicator = RenderResult.queryByTestId("--foundation-status-indicator")
			
			if i == "notifications" or i == "buyRobux" then
				ExpectFunction(FoundationStatusIndicator).never.toBeNil()
				ExpectFunction(FoundationStatusIndicator.Visible).toBe(false)
				
				return
			else
				ExpectFunction(FoundationStatusIndicator).toBeNil()
			end
		end)
	end
	ItFunction("draws search from its header key's widgets.search", function()
		-- upvalues: ExpectFunction (upval), render (upval), config (upval), ReactTestingLibraryModule (upval)
		ExpectFunction(render("search").queryByTestId(config.search.testId)).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render("search", nil, nil, "no-such-header").queryByTestId(config.search.testId)).toBeNil()
	end)
	
	for _, value1 in HeaderActionsModule do
		if value1 ~= "userInfo" then
			ItFunction(`draws {value1}'s icon form at the width the header fit counts`, function()
				-- upvalues: render (upval), value1 (copy), icon (upval), CreateFunction (upval), Display (upval), CreateFoundationChromeMetricsModule (upval), Callback1 (upval), ExpectFunction (upval)
				local RenderResult = render(value1, icon)
				local FormsOfResult = CreateFunction({ display = Display }).formsOf(value1, false)
				local Min = if FormsOfResult then FormsOfResult[#FormsOfResult].min else CreateFoundationChromeMetricsModule(Display).headerRow.iconButton(false)
				Callback1(function()
					-- upvalues: ExpectFunction (upval), RenderResult (copy), Min (copy)
					ExpectFunction(RenderResult.getByTestId("WidgetRow").AbsoluteSize.X).toBe(Min)
				end)
			end)
		end
	end
	ItFunction("draws search's inline form at its frame's width", function()
		-- upvalues: render (upval), wide (upval), Callback1 (upval), ExpectFunction (upval)
		local Search = render("search", wide, 520)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Search (copy)
			ExpectFunction(Search.getByTestId("WidgetSlot").AbsoluteSize.X).toBe(520)
			ExpectFunction(Search.getByTestId("WidgetRow").AbsoluteSize.X).toBe(520)
		end)
	end)
end)