local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local FilterPillModule = require(Components.FilterPill)
local GameFiltersSheetRoutesModule = require(Components.Parent.Generated.GameFiltersSheetRoutes)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function filterModel(FilterDisplayName, SelectedOptionDisplayName)
	return {
		defaultOptionId = "default",
		filterId = FilterDisplayName,
		filterType = FilterDisplayName,
		filterDisplayName = FilterDisplayName,
		selectedOptionId = SelectedOptionDisplayName,
		selectedOptionDisplayName = SelectedOptionDisplayName,
		filterOptions = {
			{ optionId = "a", optionDisplayName = "A" },
			{ optionId = "b", optionDisplayName = "B" }
		}
	}
end

local function menuFormOf(p1)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), filterModel (copy), Jest (copy), FilterPillModule (copy), GetCompositionLayoutModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagDisableLuaAppConsoleScale = false
	local _, CallbackResult2 = Callback(p1, { flags = DefaultHostFlagsModuleResult })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ShouldUsePeekView = ViewModelParentModule.createChild(FilterPillModule.definition, (SignalsModule.createSignal({
		impressionStamp = nil,
		index = 1,
		filter = filterModel("one", "a"),
		onFilterApplied = Jest.fn(),
		onChipChanged = Jest.fn(),
		sendFilterClick = Jest.fn()
	})))(false).shouldUsePeekView(false)
	local Breakpoint = GetCompositionLayoutModule().getBreakpoint(false)
	ViewModelParentModule2()
	CallbackResult2.destroy()
	
	return ShouldUsePeekView, Breakpoint
end

local function build(X, p1)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), Jest (copy), SignalsModule (copy), filterModel (copy), FilterPillModule (copy)
	local CallbackResult, CallbackResult2 = Callback(if X then { viewport = Vector2.new(X, 800) } else nil)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local FnResult = Jest.fn()
	local FnResult1 = Jest.fn()
	
	return ViewModelParentModule.createChild(FilterPillModule.definition, (SignalsModule.createSignal({
		impressionStamp = nil,
		index = 1,
		filter = filterModel("one", p1 or "a"),
		onFilterApplied = FnResult,
		onChipChanged = Jest.fn(),
		sendFilterClick = FnResult1
	})))(false), CallbackResult, FnResult, FnResult1, function()
		-- upvalues: ViewModelParentModule2 (copy), CallbackResult2 (copy)
		ViewModelParentModule2()
		CallbackResult2.destroy()
	end
end

local function _(p1)
	local List = {}
	
	for _, call in p1.mock.calls do
		table.insert(List, call[1])
	end
	return List
end

DescribeFunction("FilterPill ViewModel", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy), GameFiltersSheetRoutesModule (copy), TokenScaleAtPreferenceModule (copy), menuFormOf (copy), Callback (copy), CreateViewModelParentModule (copy), Jest (copy), SignalsModule (copy), filterModel (copy), FilterPillModule (copy)
	ItFunction("SHOULD send openDropdown when the menu opens, and closeDropdown when it closes without a pick", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, _, _, BuildResult4, BuildResult5 = build()
		local ScrollFrame = Instance.new("ScrollingFrame")
		BuildResult.onMenuScroller(ScrollFrame)
		BuildResult.onMenuScroller(ScrollFrame)
		BuildResult.onMenuScroller(nil)
		local List = {}
		
		for _, call in BuildResult4.mock.calls do
			table.insert(List, call[1])
		end
		ExpectFunction(List).toEqual({ "openDropdown", "closeDropdown" })
		BuildResult5()
	end)
	ItFunction("SHOULD not send closeDropdown after a pick", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, _, _, BuildResult4, BuildResult5 = build()
		BuildResult.onMenuScroller(Instance.new("ScrollingFrame"))
		BuildResult.onDropdownItemChanged("b")
		BuildResult.onMenuScroller(nil)
		local List = {}
		
		for _, call in BuildResult4.mock.calls do
			table.insert(List, call[1])
		end
		ExpectFunction(List).toEqual({ "openDropdown", "apply" })
		BuildResult5()
	end)
	ItFunction("SHOULD open one Sheet with the filter and callbacks, ignore a press while it is open, and open again after", function()
		-- upvalues: build (upval), ExpectFunction (upval), GameFiltersSheetRoutesModule (upval)
		local BuildResult, BuildResult2, BuildResult3, BuildResult4, BuildResult5 = build(500)
		BuildResult.onOpenSheetMenu()
		BuildResult.onOpenSheetMenu()
		local List = {}
		
		for _, call in BuildResult2.calls do
			if call.method == "showSheet" then
				table.insert(List, call)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].arguments[1].route).toBe(GameFiltersSheetRoutesModule.Routes.FilterMenuSheet)
		local Argument = List[1].arguments[3]
		local Argument1 = List[1].arguments[4]
		ExpectFunction(Argument1.filter.filterId).toBe("one")
		ExpectFunction(BuildResult.isHighlighted(false)).toBe(true)
		Argument1.apply("b")
		Argument1.onSheetGone("b")
		ExpectFunction(BuildResult3).toHaveBeenCalledWith("one", "b")
		local List1 = {}
		
		for _, call1 in BuildResult4.mock.calls do
			table.insert(List1, call1[1])
		end
		ExpectFunction(List1).toEqual({ "openPeekView", "apply" })
		Argument.onDismissed("parent")
		ExpectFunction(BuildResult.isHighlighted(false)).toBe(false)
		BuildResult.onOpenSheetMenu()
		local Count = 0
		
		for _, call2 in BuildResult2.calls do
			if call2.method == "showSheet" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(2)
		BuildResult5()
	end)
	ItFunction("SHOULD keep an open Dropdown across a resize to Small, and a Sheet across a resize past it", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, BuildResult2, _, _, BuildResult5 = build(1000)
		local DisplayStore = BuildResult2.getDisplayStore()
		ExpectFunction(BuildResult.shouldUsePeekView(false)).toBe(false)
		BuildResult.onMenuScroller(Instance.new("ScrollingFrame"))
		DisplayStore.setViewportSize(Vector2.new(500, 800))
		ExpectFunction(BuildResult.shouldUsePeekView(false)).toBe(false)
		BuildResult.onMenuScroller(nil)
		ExpectFunction(BuildResult.shouldUsePeekView(false)).toBe(true)
		BuildResult.onOpenSheetMenu()
		DisplayStore.setViewportSize(Vector2.new(1000, 800))
		ExpectFunction(BuildResult.shouldUsePeekView(false)).toBe(true)
		local Argument = nil
		
		for _, call in BuildResult2.calls do
			if call.method == "showSheet" then
				Argument = call.arguments[3]
			end
		end
		Argument.onDismissed("parent")
		ExpectFunction(BuildResult.shouldUsePeekView(false)).toBe(false)
		BuildResult5()
	end)
	ItFunction("SHOULD send closePeekView with the draft when the Sheet is gone without an Apply", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, BuildResult2, _, BuildResult4, BuildResult5 = build(500)
		BuildResult.onOpenSheetMenu()
		local Argument = nil
		
		for _, call in BuildResult2.calls do
			if call.method == "showSheet" then
				Argument = call.arguments[4]
			end
		end
		Argument.onSheetGone("b")
		ExpectFunction(BuildResult4).toHaveBeenLastCalledWith("closePeekView", "one", "a", "b", nil, nil, true)
		BuildResult5()
	end)
	ItFunction("SHOULD pick the Sheet or the Popover by the design-space breakpoint, not the pixel width", function()
		-- upvalues: TokenScaleAtPreferenceModule (upval), menuFormOf (upval), ExpectFunction (upval)
		local MenuFormOfResult, MenuFormOfResult2 = menuFormOf({
			device = "Console",
			viewport = Vector2.new(533 * TokenScaleAtPreferenceModule(1.5), 600)
		})
		ExpectFunction(MenuFormOfResult2).toBe("Small")
		ExpectFunction(MenuFormOfResult).toBe(true)
		local MenuFormOfResult1, MenuFormOfResult2_1 = menuFormOf({ viewport = Vector2.new(800, 600) })
		ExpectFunction(MenuFormOfResult2_1).never.toBe("Small")
		ExpectFunction(MenuFormOfResult1).toBe(false)
	end)
	ItFunction("SHOULD apply a Dropdown pick of another option, and ignore a pick of the selected one", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), Jest (upval), SignalsModule (upval), filterModel (upval), FilterPillModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local v1 = ViewModelParentModule.createChild(FilterPillModule.definition, (SignalsModule.createSignal({
			impressionStamp = nil,
			index = 1,
			filter = filterModel("one", "a"),
			onFilterApplied = FnResult,
			onChipChanged = Jest.fn(),
			sendFilterClick = FnResult1
		})))(false)
		ExpectFunction(v1.dropdownItems(false)).toEqual({ { id = "a", text = "A" }, { id = "b", text = "B" } })
		ExpectFunction(v1.dropdownValue(false)).toBe("a")
		v1.onDropdownItemChanged("a")
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		v1.onDropdownItemChanged("b")
		ExpectFunction(FnResult).toHaveBeenCalledWith("one", "b")
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ViewModelParentModule2()
		CallbackResult2.destroy()
	end)
	ItFunction("SHOULD cap the dropdown at the viewport less 24 on each side (LayoutCore.menuMaxHeight)", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), filterModel (upval), Jest (upval), FilterPillModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1280, 800) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v1 = ViewModelParentModule.createChild(FilterPillModule.definition, (SignalsModule.createSignal({
			impressionStamp = nil,
			index = 1,
			filter = filterModel("one", "a"),
			onFilterApplied = Jest.fn(),
			onChipChanged = Jest.fn(),
			sendFilterClick = Jest.fn()
		})))(false)
		ExpectFunction(v1.dropdownMaxHeight(false)).toBe(752)
		CallbackResult2.setViewportSize(Vector2.new(1280, 400))
		ExpectFunction(v1.dropdownMaxHeight(false)).toBe(352)
		ViewModelParentModule2()
		CallbackResult2.destroy()
	end)
end)