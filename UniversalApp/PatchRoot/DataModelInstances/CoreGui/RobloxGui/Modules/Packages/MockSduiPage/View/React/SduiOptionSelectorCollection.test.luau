local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CollectionService = game:GetService("CollectionService")
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local PromiseModule = require(Parent.Promise)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local t = {}

local function Probe(p1)
	-- upvalues: t (ref), TypedReactModule (copy), FoundationModule (copy)
	t[p1.testId] = p1
	
	return TypedReactModule.createElement(FoundationModule.View, { testId = p1.testId, Size = UDim2.fromOffset(10, 10) })
end

local function registerProbes()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy)
	GetSduiNodeDefinitionsModule().register("Button", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("Button", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
	GetSduiNodeDefinitionsModule().register("View", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
end

local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)

local function _(p1)
	-- upvalues: Callback (copy), Parent (copy), registerProbes (copy)
	local CallbackResult = Callback(p1)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	registerProbes()
	
	return CallbackResult
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (ref), t (ref)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	List = {}
	t = {}
end)

local function option(Text)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "Button",
		props = { text = Text, testId = `option-{Text}` },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local function render(FnResult, FnResult1, OptionsData)
	-- upvalues: Callback (copy), Parent (copy), registerProbes (copy), option (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), List (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local _ = Callback({ viewport = Vector2.new(800, 600) })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	registerProbes()
	local SduiContext = {
		appPage = "Games",
		dependencies = { logger = { reportError = FnResult1 } }
	}
	local Props = {
		selectedOption = "all",
		placeholderTransitionDurationSeconds = 0,
		onOptionActivated = FnResult,
		optionItemConfigs = { option("all"), (option("horror")) },
		optionsData = OptionsData
	}
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ChildNodeResult = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
		debugName = "options",
		config = {
			__isClientBinding = true,
			componentType = "OptionSelectorCollection",
			props = Props,
			nestedComponentConfigs = {
				collectionComponent = {
					__isClientBinding = true,
					componentType = "View",
					props = { testId = "collection" }
				},
				placeholderCollectionComponent = {
					__isClientBinding = true,
					componentType = "View",
					props = { testId = "placeholder" }
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 1 },
				ancestorAnalyticsData = {}
			}
		},
		sduiContext = SduiContext
	})))
	table.insert(List, ViewModelParentModule2)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiNodeModule, { node = ChildNodeResult(false) })))
end

local OptionsData = { { id = "all" }, { id = "horror" } }

local _ = function()
	-- upvalues: t (ref)
	return { t["option-all"].isChecked, t["option-horror"].isChecked }
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy), t (ref)
	ReactTestingLibraryModule.act(function()
		-- upvalues: t (upval), p1 (copy)
		t[p1].onActivated()
	end)
end

local _ = function(Parent, Tag): boolean
	-- upvalues: CollectionService (copy)
	local Parent1 = Parent
	while Parent1 do
		if CollectionService:HasTag(Parent1, Tag) then
			return true
		end
		Parent1 = Parent1.Parent
	end
	return false
end

DescribeFunction("SduiOptionSelectorCollection", function()
	-- upvalues: ItFunction (copy), Jest (copy), render (copy), OptionsData (copy), ExpectFunction (copy), t (ref), ReactTestingLibraryModule (copy), CollectionService (copy), PromiseModule (copy)
	ItFunction("SHOULD run nothing for the selected option and keep the selection when the action declines", function()
		-- upvalues: Jest (upval), render (upval), OptionsData (upval), ExpectFunction (upval), t (upval), ReactTestingLibraryModule (upval)
		local FnResult = Jest.fn(function()
			return nil
		end)
		local RenderResult = render(FnResult, Jest.fn(), OptionsData)
		ExpectFunction({ t["option-all"].isChecked, t["option-horror"].isChecked }).toEqual({ true, false })
		local v1 = "option-all"
		ReactTestingLibraryModule.act(function()
			-- upvalues: t (upval), v1 (copy)
			t[v1].onActivated()
		end)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		local v2 = "option-horror"
		ReactTestingLibraryModule.act(function()
			-- upvalues: t (upval), v2 (copy)
			t[v2].onActivated()
		end)
		ExpectFunction(FnResult).toHaveBeenCalledWith(nil, nil, { selectedOption = "horror" })
		ExpectFunction({ t["option-all"].isChecked, t["option-horror"].isChecked }).toEqual({ true, false })
		ExpectFunction(RenderResult.queryByTestId("collection")).never.toBeNil()
	end)
	ItFunction("SHOULD tag each option with its anchorTag, none when empty", function()
		-- upvalues: render (upval), Jest (upval), ExpectFunction (upval), CollectionService (upval)
		local RenderResult = render(Jest.fn(), Jest.fn(), {
			{ id = "all", anchorTag = "tag-a" },
			{ id = "horror", anchorTag = "" }
		})
		local OptionAllByTestId = RenderResult.getByTestId("option-all")
		local Flag = nil
		while OptionAllByTestId do
			if not CollectionService:HasTag(OptionAllByTestId, "tag-a") then
				OptionAllByTestId = OptionAllByTestId.Parent
				continue
			end
			Flag = true
			ExpectFunction(Flag).toBe(true)
			local OptionHorrorByTestId = RenderResult.getByTestId("option-horror")
			local Flag1 = nil
			while OptionHorrorByTestId do
				if not CollectionService:HasTag(OptionHorrorByTestId, "tag-a") then
					OptionHorrorByTestId = OptionHorrorByTestId.Parent
					continue
				end
				Flag1 = true
				ExpectFunction(Flag1).toBe(false)
				
				return
			end
			Flag1 = false
		end
		Flag = false
	end)
	ItFunction("SHOULD hold the pressed option pending, with the placeholder, until its refresh settles", function()
		-- upvalues: render (upval), PromiseModule (upval), Jest (upval), OptionsData (upval), ReactTestingLibraryModule (upval), t (upval), ExpectFunction (upval)
		local Callback = nil
		local RenderResult = render(function()
			-- upvalues: PromiseModule (upval), Callback (ref)
			return PromiseModule.new(function(p1)
				-- upvalues: Callback (upval)
				Callback = p1
			end)
		end, Jest.fn(), OptionsData)
		local v1 = "option-horror"
		ReactTestingLibraryModule.act(function()
			-- upvalues: t (upval), v1 (copy)
			t[v1].onActivated()
		end)
		ExpectFunction({ t["option-all"].isChecked, t["option-horror"].isChecked }).toEqual({ false, true })
		ExpectFunction(RenderResult.queryByTestId("placeholder")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("collection")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Callback (ref)
			Callback()
		end)
		ExpectFunction({ t["option-all"].isChecked, t["option-horror"].isChecked }).toEqual({ true, false })
		ExpectFunction(RenderResult.queryByTestId("collection")).never.toBeNil()
	end)
	ItFunction("SHOULD report InvalidProps and draw no options without optionsData", function()
		-- upvalues: Jest (upval), render (upval), ExpectFunction (upval), t (upval)
		local FnResult = Jest.fn()
		render(Jest.fn(), FnResult, nil)
		ExpectFunction(t["option-all"]).toBeNil()
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidProps", {
			componentType = "OptionSelectorCollection",
			message = "Missing optionsData prop",
			propName = "optionsData"
		}, "Games")
	end)
end)