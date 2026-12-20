local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local t = {}
local t1 = {}
local t2 = {}

local function stub(Name, p1)
	-- upvalues: t (copy), t2 (copy), t1 (copy)
	local config = {
		name = Name,
		key = function()
			-- upvalues: Name (copy)
			return Name
		end,
		viewModel = function(p2)
			-- upvalues: t (upval), Name (copy), t2 (upval), t1 (upval)
			t[Name] = p2.inputs
			
			if t2[Name] then
				p2.defaultFocus({ self = true })
			end
			local t3 = {}
			t1[Name] = t3
			
			return t3
		end
	}
	
	return {
		definition = if p1 then function()
			-- upvalues: config (copy)
			return config
		end else config
	}
end

Jest.mock(Components.SduiVariableItemWidthCarousel, function()
	-- upvalues: stub (copy)
	return (stub("OptionRowStub"))
end)
Jest.mock(Parent.SduiSharedContent.Components.PlaceholderWrapper, function()
	-- upvalues: stub (copy)
	return (stub("PlaceholderWrapperStub"))
end)
local OptionSelectorCollectionModule = require(Components.OptionSelectorCollection)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
DescribeFunction("OptionSelectorCollection getCollection", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), PromiseModule (copy), OptionSelectorCollectionModule (copy), ExpectFunction (copy), t (copy)
	ItFunction("SHOULD give the collection node, not while a pressed option is pending, and again once it settles", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), PromiseModule (upval), OptionSelectorCollectionModule (upval), ExpectFunction (upval), t (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local CollectionComponent = { componentType = "CollectionGrid" }
		local v1 = nil
		local config = {
			index = 1,
			selectedOption = "one",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 7, collectionPosition = 1 }
			},
			componentConfig = {
				componentType = "OptionSelectorCollection",
				props = {},
				analyticsContext = {}
			},
			optionItemConfigs = {
				{
					componentType = "Chip",
					props = {},
					analyticsContext = {}
				}
			},
			optionsData = { { id = "two" } },
			collectionComponent = CollectionComponent,
			onOptionActivated = function()
				-- upvalues: PromiseModule (upval), v1 (ref)
				return PromiseModule.new(function(p1)
					-- upvalues: v1 (upval)
					v1 = p1
				end)
			end
		}
		local v2 = ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, function()
			-- upvalues: config (copy)
			return config
		end)(false)
		
		local function current()
			-- upvalues: v2 (copy)
			return v2.getCollection(false)
		end
		
		ExpectFunction(current()).toBe(CollectionComponent)
		t.OptionRowStub(false).items[1].props.onActivated()
		ExpectFunction(current()).toBeNil()
		local Callback1: () -> () = v1
		assert(Callback1, "the refresh was requested")
		Callback1()
		PromiseModule.delay(0):await()
		ExpectFunction(current()).toBe(CollectionComponent)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("OptionSelectorCollection placeholder collection", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), PromiseModule (copy), OptionSelectorCollectionModule (copy), ExpectFunction (copy), t (copy)
	ItFunction("SHOULD give the placeholder collection in place of the real one while an option's refresh is pending", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), PromiseModule (upval), OptionSelectorCollectionModule (upval), ExpectFunction (upval), t (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local CollectionComponent = { componentType = "CollectionGrid" }
		local PlaceholderCollectionComponent = { componentType = "CollectionGrid", isPlaceholder = true }
		local config = {
			index = 1,
			selectedOption = "one",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 7, collectionPosition = 1 }
			},
			componentConfig = {
				componentType = "OptionSelectorCollection",
				props = {},
				analyticsContext = {}
			},
			optionItemConfigs = {
				{
					componentType = "Chip",
					props = {},
					analyticsContext = {}
				}
			},
			optionsData = { { id = "two" } },
			collectionComponent = CollectionComponent,
			placeholderCollectionComponent = PlaceholderCollectionComponent,
			onOptionActivated = function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.new(function() end)
			end
		}
		local v1 = ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, function()
			-- upvalues: config (copy)
			return config
		end)(false)
		ExpectFunction(v1.getCollection(false)).toBe(CollectionComponent)
		t.OptionRowStub(false).items[1].props.onActivated()
		ExpectFunction(v1.getCollection(false)).toBe(PlaceholderCollectionComponent)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("OptionSelectorCollection default focus", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), t2 (copy), CreateViewModelParentModule (copy), PromiseModule (copy), OptionSelectorCollectionModule (copy), ExpectFunction (copy), t1 (copy)
	ItFunction("SHOULD hand default focus to the option row, which declares a target", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), t2 (upval), CreateViewModelParentModule (upval), PromiseModule (upval), OptionSelectorCollectionModule (upval), ExpectFunction (upval), t1 (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		t2.OptionRowStub = true
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			rootKey = "app",
			defaultFocusRef = function() end
		})
		local config = {
			index = 1,
			selectedOption = "one",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 7, collectionPosition = 1 }
			},
			componentConfig = {
				componentType = "OptionSelectorCollection",
				props = {},
				analyticsContext = {}
			},
			optionItemConfigs = {
				{
					componentType = "Chip",
					props = {},
					analyticsContext = {}
				}
			},
			optionsData = { { id = "two" } },
			collectionComponent = { componentType = "CollectionGrid" },
			onOptionActivated = function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.new(function() end)
			end
		}
		local v1 = ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, function()
			-- upvalues: config (copy)
			return config
		end)(false)
		ViewModelParentModule.defaultFocus({
			target = function()
				-- upvalues: v1 (copy)
				return v1
			end
		})
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(t1.OptionRowStub)
		t2.OptionRowStub = nil
		ViewModelParentModule2()
	end)
end)
DescribeFunction("OptionSelectorCollection pending option across a pooled detach", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), SignalsModule (copy), CreateViewModelParentModule (copy), PromiseModule (copy), OptionSelectorCollectionModule (copy), t (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep the pending option over a detach and attach, and clear it when the selected option changes", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), PromiseModule (upval), OptionSelectorCollectionModule (upval), t (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app", attached = Signal })
		local CollectionComponent = { componentType = "CollectionGrid" }
		local Signal1, Signal2_1 = SignalsModule.createSignal({
			index = 1,
			selectedOption = "one",
			sduiContext = {
				appPage = "Home",
				dataUpdatedTimestamp = 0,
				dependencies = {
					logger = {
						reportError = function() end,
						reportCounter = function() end
					}
				}
			},
			analyticsContext = {
				analyticsData = { collectionId = 7, collectionPosition = 1 }
			},
			componentConfig = {
				componentType = "OptionSelectorCollection",
				props = {},
				analyticsContext = {}
			},
			optionItemConfigs = {
				{
					componentType = "Chip",
					props = {},
					analyticsContext = {}
				}
			},
			optionsData = { { id = "two" } },
			collectionComponent = CollectionComponent,
			onOptionActivated = function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.new(function() end)
			end
		})
		local v1 = ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, Signal1)(false)
		t.OptionRowStub(false).items[1].props.onActivated()
		ExpectFunction(v1.getCollection(false)).toBeNil()
		Signal2(false)
		Signal2(true)
		ExpectFunction(v1.getCollection(false)).toBeNil()
		local Copy = table.clone(Signal1(false))
		Copy.selectedOption = "two"
		Signal2_1(Copy)
		ExpectFunction(v1.getCollection(false)).toBe(CollectionComponent)
		ViewModelParentModule2()
	end)
end)