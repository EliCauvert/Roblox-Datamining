local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetEstimatedListHeightModule = require(Parent.SduiRenderer.getEstimatedListHeight)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(Name, p1)
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy)
	GetSduiNodeDefinitionsModule().register(Name, function()
		-- upvalues: InputsMappingFunction (upval), Name (copy), p1 (copy)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = Name,
					viewModel = function()
						return {
							rowHeight = function(): number
								return 42
							end,
							estimatedListHeight = function(): number
								return 43
							end
						}
					end
				},
				estimatedListHeight = if p1 then function(p2)
					return p2.rowHeight()
				end else nil,
				nodeProps = { footer = "footerSlot" },
				renderedInputs = function()
					return {}
				end
			})
		}
	end)
end

local function build(p1, ComponentType, p2)
	-- upvalues: ChildNodeFunction (copy), SignalsModule (copy)
	local Footer = {
		componentType = "Card",
		props = {},
		analyticsContext = {}
	}
	
	return ChildNodeFunction(p1, (SignalsModule.createSignal({
		config = {
			componentType = ComponentType,
			props = {},
			nestedComponentConfigs = if p2 then { footer = Footer } else nil,
			analyticsContext = {}
		},
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		debugName = ComponentType
	})))(false)
end

DescribeFunction("getEstimatedListHeight", function()
	-- upvalues: Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), CreateViewModelParentModule (copy), ItFunction (copy), ExpectFunction (copy), GetEstimatedListHeightModule (copy), build (copy)
	local function setUp()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval)
		Callback()
		GetSduiNodeDefinitionsModule().register("Card", function()
			return {}
		end)
		local Name = "Declares"
		local v1 = true
		GetSduiNodeDefinitionsModule().register("Declares", function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), v1 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function()
							return {
								rowHeight = function(): number
									return 42
								end,
								estimatedListHeight = function(): number
									return 43
								end
							}
						end
					},
					estimatedListHeight = if v1 then function(p1)
						return p1.rowHeight()
					end else nil,
					nodeProps = { footer = "footerSlot" },
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		local Name1 = "Silent"
		local v2 = false
		GetSduiNodeDefinitionsModule().register("Silent", function()
			-- upvalues: InputsMappingFunction (upval), Name1 (copy), v2 (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name1,
						viewModel = function()
							return {
								rowHeight = function(): number
									return 42
								end,
								estimatedListHeight = function(): number
									return 43
								end
							}
						end
					},
					estimatedListHeight = if v2 then function(p1)
						return p1.rowHeight()
					end else nil,
					nodeProps = { footer = "footerSlot" },
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
		
		return CreateViewModelParentModule()
	end
	
	ItFunction("SHOULD give the estimate the node's registration declares, and nil once its slot is filled", function()
		-- upvalues: setUp (copy), ExpectFunction (upval), GetEstimatedListHeightModule (upval), build (upval)
		local SetUpResult, SetUpResult2 = setUp()
		ExpectFunction(GetEstimatedListHeightModule(build(SetUpResult, "Declares", false), false)).toBe(42)
		ExpectFunction(GetEstimatedListHeightModule(build(SetUpResult, "Declares", true), false)).toBeNil()
		SetUpResult2()
	end)
	ItFunction("SHOULD give nil for a type whose registration declares no estimate, whatever its ViewModel holds, and for a missing node", function()
		-- upvalues: setUp (copy), ExpectFunction (upval), GetEstimatedListHeightModule (upval), build (upval)
		local SetUpResult, SetUpResult2 = setUp()
		ExpectFunction(GetEstimatedListHeightModule(build(SetUpResult, "Silent", false), false)).toBeNil()
		ExpectFunction(GetEstimatedListHeightModule(nil, false)).toBeNil()
		SetUpResult2()
	end)
end)