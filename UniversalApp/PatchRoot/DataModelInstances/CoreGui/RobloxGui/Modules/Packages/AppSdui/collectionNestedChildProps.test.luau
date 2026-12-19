local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local SduiComponentRegistrationsModule = require(AppSdui.Generated.SduiComponentRegistrations)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function installRegistered()
	-- upvalues: Callback (copy), GetInputStoreModule (copy), InstallTestEnvironmentModule (copy), SduiComponentRegistrationsModule (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	GetInputStoreModule()
	InstallTestEnvironmentModule()
	SduiComponentRegistrationsModule()
	
	local function Inputs(_)
		return nil
	end
	
	GetSduiNodeDefinitionsModule().register("CollectionProbe", function()
		-- upvalues: InputsMappingFunction (upval), Inputs (ref)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "CollectionProbe",
					viewModel = function(p1)
						-- upvalues: Inputs (upval)
						Inputs = p1.inputs
						
						return {}
					end
				},
				renderedInputs = function(p1, p2)
					return table.clone(p1.props(p2))
				end
			})
		}
	end)
	
	return function()
		-- upvalues: Inputs (ref)
		return Inputs(false)
	end
end

local function inputsOf(Config)
	return {
		debugName = "root",
		config = Config,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
	}
end

local function probe()
	return {
		componentType = "CollectionProbe",
		props = {},
		analyticsContext = {}
	}
end

ItFunction("SHOULD give the option selector's collection child its position, as it changes", function()
	-- upvalues: installRegistered (copy), probe (copy), SignalsModule (copy), inputsOf (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), ExpectFunction (copy)
	local InstallRegisteredResult = installRegistered()
	
	local function configWith(Index, SelectionOrderBase, StartRow)
		-- upvalues: probe (upval)
		return {
			componentType = "OptionSelectorCollection",
			props = {
				index = Index,
				selectionOrderBase = SelectionOrderBase,
				startRow = StartRow
			},
			nestedComponentConfigs = { collectionComponent = probe() },
			analyticsContext = {}
		}
	end
	
	local Signal, Signal2 = SignalsModule.createSignal((inputsOf((configWith(2, 10, 5)))))
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	ChildNodeFunction(ViewModelParentModule, Signal)(false).nested("collectionComponent", false)
	ExpectFunction(InstallRegisteredResult().index).toBe(2)
	ExpectFunction(InstallRegisteredResult().selectionOrderBase).toBe(10)
	ExpectFunction(InstallRegisteredResult().startRow).toBe(5)
	Signal2((inputsOf((configWith(3, 20, 8)))))
	ExpectFunction(InstallRegisteredResult().index).toBe(3)
	ExpectFunction(InstallRegisteredResult().selectionOrderBase).toBe(20)
	ExpectFunction(InstallRegisteredResult().startRow).toBe(8)
	ViewModelParentModule2()
end)
ItFunction("SHOULD give the grid's focus actions the grid's container frame, as it changes", function()
	-- upvalues: installRegistered (copy), CollectionItemSizeModule (copy), probe (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), inputsOf (copy), ExpectFunction (copy)
	local InstallRegisteredResult = installRegistered()
	local config = {
		componentType = "CollectionGrid",
		props = {
			index = 1,
			items = {},
			collectionItemSize = CollectionItemSizeModule.Small,
			itemHeightFromWidth = UDim.new(1, 0)
		},
		nestedComponentConfigs = { focusNavActionsComponent = probe() },
		analyticsContext = {}
	}
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ComponentResult = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config)))))(false).component(false)
	ComponentResult.focusNavActions(false)
	ExpectFunction(InstallRegisteredResult().guiObject).toBeNil()
	local Frame = Instance.new("Frame")
	ComponentResult.grid(false).containerRef(false)(Frame)
	ExpectFunction(InstallRegisteredResult().guiObject).toBe(Frame)
	local Frame1 = Instance.new("Frame")
	ComponentResult.grid(false).containerRef(false)(Frame1)
	ExpectFunction(InstallRegisteredResult().guiObject).toBe(Frame1)
	ViewModelParentModule2()
	Frame:Destroy()
	Frame1:Destroy()
end)