local GameFilterMenu = script:FindFirstAncestor("GameFilterMenu")
local Parent = GameFilterMenu.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local GameFilterMenuDefinitionModule = require(GameFilterMenu.Generated.GameFilterMenuDefinition)
local FilterMenuSheet = require(Parent.GameFilters.Generated.GameFiltersSheetRoutes).FilterMenuSheet
local GameFilterMenuViewModelModule = require(script.Parent.GameFilterMenuViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function create(SelectedOptionId)
	-- upvalues: Callback (copy), FilterMenuSheet (copy), CreatePageFunction (copy), GameFilterMenuDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), GameFilterMenuViewModelModule (copy)
	Callback()
	FilterMenuSheet.attach({
		filter = {
			filterId = "device",
			filterType = "device",
			filterDisplayName = "Device",
			defaultOptionId = "all",
			filterOptions = {
				{ optionId = "all", optionDisplayName = "All" },
				{ optionId = "phone", optionDisplayName = "Phone" }
			},
			selectedOptionId = SelectedOptionId
		},
		apply = function() end,
		close = function() end,
		onSheetGone = function() end
	})("entry-filter")
	
	return (CreatePageViewModelModule({
		entryKey = "entry-filter",
		resource = CreatePageFunction({
			definition = GameFilterMenuDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = GameFilterMenuViewModelModule,
		routeParameters = {}
	}))
end

DescribeFunction("GameFilterMenu ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy)
	ItFunction("SHOULD open a filter with no selection on its default option with Apply off", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create(nil)
		local MenuResult = CreateResult.menu(false)
		ExpectFunction(MenuResult.selectedOptionId(false)).toBe("all")
		ExpectFunction(MenuResult.isApplyEnabled(false)).toBe(false)
		MenuResult.onSelectedOptionChanged("phone")
		ExpectFunction(CreateResult.menu(false).isApplyEnabled(false)).toBe(true)
		MenuResult.onSelectedOptionChanged("all")
		ExpectFunction(CreateResult.menu(false).isApplyEnabled(false)).toBe(false)
	end)
	ItFunction("SHOULD enable Apply only while the draft differs from the selection the menu opened with", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local Phone = create("phone")
		local MenuResult = Phone.menu(false)
		ExpectFunction(MenuResult.isApplyEnabled(false)).toBe(false)
		MenuResult.onSelectedOptionChanged("all")
		ExpectFunction(Phone.menu(false).isApplyEnabled(false)).toBe(true)
		MenuResult.onSelectedOptionChanged("phone")
		ExpectFunction(Phone.menu(false).isApplyEnabled(false)).toBe(false)
	end)
end)