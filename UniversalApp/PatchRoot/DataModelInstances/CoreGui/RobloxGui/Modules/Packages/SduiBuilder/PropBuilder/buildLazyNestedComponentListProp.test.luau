local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	kind = { value = { shared = { component_type = "TILE" } } }
}
local config1 = {
	kind = { value = { shared = { component_type = "CARD" } } }
}
local FnResult = Jest.fn()
Jest.mock(SduiBuilder.SduiClientBindingBuilder, function()
	-- upvalues: FnResult (copy)
	return { buildConfigForComponent = FnResult }
end)
local FnResult1 = Jest.fn()
local FnResult2 = Jest.fn()
Jest.mock(SduiBuilder.PropBuilder.SduiPropUtilities, function()
	-- upvalues: FnResult1 (copy), FnResult2 (copy)
	return {
		generateDynamicBindingPropValue = FnResult1,
		generateConditionalPropValue = FnResult2,
		resolveBindingPathValue = function(p1, List, _, Callback)
			local CallbackResult = Callback(p1)
			
			for _, value in List do
				if CallbackResult == nil or typeof(CallbackResult) ~= "table" then
					return nil
				end
				CallbackResult = CallbackResult[value]
			end
			return CallbackResult
		end,
		isComponentVisible = function(p2, p3): boolean
			return p2.componentFilterSignal == nil or p2.componentFilterSignal(p3).data ~= true
		end,
		resolveTemplate = function(p2, p3, p4)
			local HasGetTemplateForRobloxComponent: boolean = typeof(p3) == "table" and p3.getTemplateForRobloxComponent ~= nil
			local v1 = if HasGetTemplateForRobloxComponent then nil else p3
			local v2 = if HasGetTemplateForRobloxComponent then p3 else p4
			
			if v1 ~= nil then
				return v1
			end
			if p2 == nil then
				error("Missing roblox_component")
			end
			local TemplateForRobloxComponent = v2.getTemplateForRobloxComponent(p2)
			
			if TemplateForRobloxComponent == nil then
				error(`Could not find template for roblox_component {p2}`)
			end
			return TemplateForRobloxComponent
		end,
		resolveTemplateFromData = function(p5, p6)
			if p5.inline_component ~= nil then
				return p5.inline_component
			end
			if p5.roblox_component == nil then
				error("Missing roblox_component")
			end
			local TemplateForRobloxComponent = p6.getTemplateForRobloxComponent(p5.roblox_component)
			
			if TemplateForRobloxComponent == nil then
				error(`Could not find template for roblox_component {p5.roblox_component}`)
			end
			return TemplateForRobloxComponent
		end
	}
end)
local FnResult3 = Jest.fn()
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: FnResult3 (copy)
	return { reportError = FnResult3 }
end)
local BuildLazyNestedComponentListPropModule = require(script.Parent.buildLazyNestedComponentListProp)
local SduiInputDataMergeModule = require(SduiBuilder.Response.SduiInputDataMerge)
local SignalsModule = require(Parent.Signals)
local FnResult4 = Jest.fn()
local FnResult5 = Jest.fn()
local config2 = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = FnResult4,
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = FnResult5
}

local function tablesReachableFrom(Key, p5): number
	-- upvalues: tablesReachableFrom (copy)
	if typeof(Key) ~= "table" or p5[Key] then
		return 0
	end
	p5[Key] = true
	local Total = 1
	
	for i, value in Key do
		Total += tablesReachableFrom(i, p5) + tablesReachableFrom(value, p5)
	end
	return Total
end

DescribeFunction("buildLazyNestedComponentListProp", function()
	-- upvalues: BeforeEachFunction (copy), FnResult (copy), FnResult4 (copy), FnResult1 (copy), FnResult2 (copy), FnResult3 (copy), AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), ExpectFunction (copy), BuildLazyNestedComponentListPropModule (copy), config2 (copy), config (copy), PropResultCategory (copy), config1 (copy), FnResult5 (copy), SduiMockUtilitiesModule (copy), SignalsModule (copy), SduiInputDataMergeModule (copy), tablesReachableFrom (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult (upval), FnResult4 (upval), FnResult1 (upval), FnResult2 (upval), FnResult3 (upval)
		FnResult.mockReset()
		FnResult4.mockReset()
		FnResult1.mockReset()
		FnResult2.mockReset()
		FnResult3.mockReset()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("array_map", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), DescribeFunction (upval), FnResult4 (upval), config (upval), FnResult (upval), FnResult1 (upval), PropResultCategory (upval), config1 (upval)
		ItFunction("SHOULD error when templateData.roblox_component is nil", function()
			-- upvalues: ExpectFunction (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval)
			local config = { binding_path = "items" }
			ExpectFunction(function()
				-- upvalues: BuildLazyNestedComponentListPropModule (upval), config (copy), config2 (upval)
				local t = {}
				local t1 = {}
				BuildLazyNestedComponentListPropModule("array_map", config, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: t1 (copy)
					return t1
				end, config2, nil)
			end).toThrow("Missing roblox_component")
		end)
		DescribeFunction("per-item roblox_component resolution", function()
			-- upvalues: ItFunction (upval), FnResult4 (upval), config (upval), FnResult (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval), config1 (upval)
			ItFunction("SHOULD use default template for all items when no entry has roblox_component", function()
				-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
				FnResult4.mockReturnValue(config)
				FnResult.mockReturnValue({ componentType = "TILE" })
				local config1 = {
					roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
					binding_path = "cards"
				}
				local config3 = { cards = { { id = 1 }, { id = 2 } } }
				local Callback = nil
				FnResult1.mockImplementation(function(_, _, _, _, p6)
					-- upvalues: Callback (ref), config3 (copy)
					Callback = p6
					
					return function()
						-- upvalues: Callback (upval), config3 (upval)
						return { data = Callback(config3.cards, false) }
					end
				end)
				local t = {}
				local ArrayMap, ArrayMap2 = BuildLazyNestedComponentListPropModule("array_map", config1, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: config3 (copy)
					return config3
				end, config2, nil)
				ExpectFunction(ArrayMap2).toBe(PropResultCategory.PropSignal)
				local Data = ArrayMap(false).data
				ExpectFunction(#Data).toBe(2)
				ExpectFunction(Data[1].componentType).toBe("TILE")
				ExpectFunction(Data[2].componentType).toBe("TILE")
				ExpectFunction(FnResult4).toHaveBeenCalledWith("ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE")
				ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
			end)
			ItFunction("SHOULD resolve template per entry when entry has roblox_component", function()
				-- upvalues: FnResult4 (upval), config (upval), config1 (upval), FnResult (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
				FnResult4.mockImplementation(function(p6)
					-- upvalues: config (upval), config1 (upval)
					return if p6 == "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE" then config elseif p6 == "ROBLOX_COMPONENT_TYPE_GAME_TILE" then config1 else nil
				end)
				local Count = 0
				FnResult.mockImplementation(function()
					-- upvalues: Count (ref)
					Count += 1
					
					return if Count == 1 then { componentType = "TILE" } else { componentType = "CARD" }
				end)
				local config3 = {
					roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
					binding_path = "cards"
				}
				local config4 = {
					cards = {
						{
							roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
							id = 1
						},
						{
							roblox_component = "ROBLOX_COMPONENT_TYPE_GAME_TILE",
							id = 2
						}
					}
				}
				local Callback = nil
				FnResult1.mockImplementation(function(_, _, _, _, p6)
					-- upvalues: Callback (ref), config4 (copy)
					Callback = p6
					
					return function()
						-- upvalues: Callback (upval), config4 (upval)
						return { data = Callback(config4.cards, false) }
					end
				end)
				local t = {}
				local ArrayMap, ArrayMap2 = BuildLazyNestedComponentListPropModule("array_map", config3, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: config4 (copy)
					return config4
				end, config2, nil)
				ExpectFunction(ArrayMap2).toBe(PropResultCategory.PropSignal)
				local Data = ArrayMap(false).data
				ExpectFunction(#Data).toBe(2)
				ExpectFunction(Data[1].componentType).toBe("TILE")
				ExpectFunction(Data[2].componentType).toBe("CARD")
				ExpectFunction(FnResult4).toHaveBeenCalledWith("ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE")
				ExpectFunction(FnResult4).toHaveBeenCalledWith("ROBLOX_COMPONENT_TYPE_GAME_TILE")
				ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
			end)
		end)
	end)
	DescribeFunction("item_list", function()
		-- upvalues: ItFunction (upval), FnResult4 (upval), config (upval), config1 (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval), FnResult5 (upval), SduiMockUtilitiesModule (upval)
		ItFunction("SHOULD build list of components from items", function()
			-- upvalues: FnResult4 (upval), config (upval), config1 (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
			FnResult4.mockImplementation(function(p6)
				-- upvalues: config (upval), config1 (upval)
				return if p6 == "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE" then config elseif p6 == "ROBLOX_COMPONENT_TYPE_GAME_TILE" then config1 else nil
			end)
			FnResult.mockImplementation(function(p6)
				-- upvalues: config (upval), config1 (upval)
				return if p6 == config then { componentType = "TILE", props = {} } elseif p6 == config1 then { componentType = "CARD", props = {} } else {}
			end)
			local t = {}
			local t1 = {}
			local ItemList, ItemList2 = BuildLazyNestedComponentListPropModule("item_list", {
				items = {
					{
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					{ roblox_component = "ROBLOX_COMPONENT_TYPE_GAME_TILE" }
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config2, nil)
			ExpectFunction((typeof(ItemList))).toBe("function")
			ExpectFunction(ItemList2).toBe(PropResultCategory.PropSignal)
			local ItemListResult = ItemList(false)
			ExpectFunction(#ItemListResult.data).toBe(2)
			ExpectFunction(ItemListResult.data[1].componentType).toBe("TILE")
			ExpectFunction(ItemListResult.data[2].componentType).toBe("CARD")
		end)
		ItFunction("SHOULD resolve translation inputs via resolveLocalizedLiteral for item_list items", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), FnResult5 (upval), SduiMockUtilitiesModule (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
			local List = {}
			FnResult4.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Callback)
				-- upvalues: List (copy)
				table.insert(List, if typeof(Callback) == "function" then Callback(false) else Callback)
				
				return { componentType = "CELL" }
			end)
			local config1 = {
				namespace = "Feature.GameDetails",
				key = "Label.Genre",
				mapKey = "abc123"
			}
			FnResult5.mockReturnValue("Genre")
			local t = {}
			local t1 = {}
			BuildLazyNestedComponentListPropModule("item_list", {
				items = {
					{
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
						inputs = {
							label_text = SduiMockUtilitiesModule.createMockInputForNestedComponent("translation", config1),
							value_text = SduiMockUtilitiesModule.createMockInputForNestedComponent("literal", "Action")
						}
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config2, nil)(false)
			ExpectFunction(FnResult5).toHaveBeenCalledWith(config1, config2)
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1].label_text).toBe("Genre")
			ExpectFunction(List[1].value_text).toBe("Action")
		end)
	end)
	DescribeFunction("conditional", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), SduiMockUtilitiesModule (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
		ItFunction("SHOULD handle conditional type", function()
			-- upvalues: FnResult2 (upval), SduiMockUtilitiesModule (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
			local Data = {
				items = {
					{
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
						inputs = {
							title = { kind = { type = "literal", value = "Item Title" } }
						}
					}
				}
			}
			FnResult2.mockReturnValue(function()
				-- upvalues: Data (copy)
				return { data = Data }
			end)
			local LazyNestedComponentListProp = SduiMockUtilitiesModule.createMockConditionalPropValue({
				(SduiMockUtilitiesModule.createMockIsNullConditionOption("nullField", { type = "item_list", value = Data }))
			}, "LazyNestedComponentListProp")
			local Success, Result = pcall(function()
				-- upvalues: BuildLazyNestedComponentListPropModule (upval), LazyNestedComponentListProp (copy), config2 (upval)
				local t = {}
				local config = { data = { name = "Test" } }
				
				return BuildLazyNestedComponentListPropModule(LazyNestedComponentListProp.kind.type, LazyNestedComponentListProp.kind.value, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: config (copy)
					return config
				end, config2)
			end)
			ExpectFunction(Success).toBe(true)
			ExpectFunction((typeof(Result))).toBe("function")
			ExpectFunction(Result(false).data).toBe(Data)
		end)
	end)
	DescribeFunction("ordered_template_data", function()
		-- upvalues: ItFunction (upval), FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval), SignalsModule (upval), config1 (upval), FnResult3 (upval), SduiInputDataMergeModule (upval), tablesReachableFrom (upval)
		ItFunction("SHOULD build components using only template_data_map when entry_map_path is omitted", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
			FnResult4.mockReturnValue(config)
			FnResult.mockReturnValue({ componentType = "TILE" })
			local t = {}
			local t1 = {}
			local OrderedTemplateData, OrderedTemplateData2 = BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_order = {
					kind = { type = "literal", value = { items = { "item_a" } } }
				},
				template_data_map = {
					item_a = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config2, nil)
			ExpectFunction(OrderedTemplateData2).toBe(PropResultCategory.PropSignal)
			local OrderedTemplateDataResult = OrderedTemplateData(false)
			ExpectFunction(#OrderedTemplateDataResult.data).toBe(1)
			ExpectFunction(OrderedTemplateDataResult.data[1].componentType).toBe("TILE")
		end)
		ItFunction("SHOULD give an entry with no inputs a plain slice (no computed), and one with inputs a computed", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), SignalsModule (upval), ExpectFunction (upval)
			FnResult4.mockReturnValue(config)
			local List = {}
			FnResult.mockImplementation(function(_, p6)
				-- upvalues: List (copy)
				table.insert(List, p6)
				
				return { componentType = "TILE" }
			end)
			local config1 = {
				title = "T",
				entry_map = {
					plain = { input_data = { kind = { value = { fromFeed = 1 } } } }
				}
			}
			local t = {}
			local OrderedTemplateData = BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_map_path = "entry_map",
				entry_order = {
					kind = {
						type = "literal",
						value = { items = { "plain", "mapped" } }
					}
				},
				template_data_map = {
					plain = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					mapped = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
						inputs = {
							label = { kind = { type = "binding_path", value = "title" } }
						}
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config1 (copy)
				return config1
			end, config2, nil)
			local Count = 0
			local CreateComputedFunction = SignalsModule.createComputed
			
			function SignalsModule.createComputed(...)
				-- upvalues: Count (ref), CreateComputedFunction (copy)
				Count += 1
				
				return CreateComputedFunction(...)
			end
			
			local Success, Result = pcall(function()
				-- upvalues: ExpectFunction (upval), OrderedTemplateData (copy)
				ExpectFunction(#OrderedTemplateData(false).data).toBe(2)
			end)
			SignalsModule.createComputed = CreateComputedFunction
			
			if not Success then
				error(Result)
			end
			ExpectFunction(Count).toBe(1)
			ExpectFunction(List[1](false)).toEqual({ fromFeed = 1 })
			ExpectFunction(List[1](false)).toBe(List[1](false))
			ExpectFunction(List[2](false).label).toBe("T")
		end)
		ItFunction("SHOULD build heterogeneous components in order", function()
			-- upvalues: FnResult4 (upval), config (upval), config1 (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
			FnResult4.mockImplementation(function(p6)
				-- upvalues: config (upval), config1 (upval)
				return if p6 == "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE" then config elseif p6 == "ROBLOX_COMPONENT_TYPE_GAME_TILE" then config1 else nil
			end)
			FnResult.mockImplementation(function(p6)
				-- upvalues: config (upval), config1 (upval)
				return if p6 == config then { componentType = "TILE" } elseif p6 == config1 then { componentType = "CARD" } else {}
			end)
			local config3 = {
				entry_order = { "attribution", "description" },
				entry_map = {}
			}
			local t = {}
			local OrderedTemplateData, OrderedTemplateData2 = BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_map_path = "entry_map",
				entry_order = { kind = { type = "binding_path", value = "entry_order" } },
				template_data_map = {
					attribution = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					description = { roblox_component = "ROBLOX_COMPONENT_TYPE_GAME_TILE" }
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config3 (copy)
				return config3
			end, config2, nil)
			ExpectFunction(OrderedTemplateData2).toBe(PropResultCategory.PropSignal)
			local OrderedTemplateDataResult = OrderedTemplateData(false)
			ExpectFunction(#OrderedTemplateDataResult.data).toBe(2)
			ExpectFunction(OrderedTemplateDataResult.data[1].componentType).toBe("TILE")
			ExpectFunction(OrderedTemplateDataResult.data[2].componentType).toBe("CARD")
			ExpectFunction(FnResult4).toHaveBeenCalledWith("ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE")
			ExpectFunction(FnResult4).toHaveBeenCalledWith("ROBLOX_COMPONENT_TYPE_GAME_TILE")
			ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		end)
		ItFunction("SHOULD skip entry and report error when buildConfigForComponent fails", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval), FnResult3 (upval)
			FnResult4.mockReturnValue(config)
			local Count = 0
			FnResult.mockImplementation(function()
				-- upvalues: Count (ref)
				Count += 1
				
				if Count == 1 then
					error("internal error")
				end
				return { componentType = "TILE" }
			end)
			local config1 = { entry_order = { "item_a", "item_b" }, entry_map = {} }
			local t = {}
			local OrderedTemplateData, OrderedTemplateData2 = BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_map_path = "entry_map",
				entry_order = { kind = { type = "binding_path", value = "entry_order" } },
				template_data_map = {
					item_a = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					item_b = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config1 (copy)
				return config1
			end, config2, nil)
			ExpectFunction(OrderedTemplateData2).toBe(PropResultCategory.PropSignal)
			local OrderedTemplateDataResult = OrderedTemplateData(false)
			ExpectFunction(#OrderedTemplateDataResult.data).toBe(1)
			ExpectFunction(OrderedTemplateDataResult.data[1].componentType).toBe("TILE")
			ExpectFunction(FnResult3).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult3).toHaveBeenCalledWith(ExpectFunction.anything(), ExpectFunction.objectContaining({
				message = ExpectFunction.stringContaining("Failed to build ordered_template_data entry")
			}), ExpectFunction.anything())
		end)
		ItFunction("SHOULD unwrap FeedEntry.input_data and merge into inputDataSlice", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
			FnResult4.mockReturnValue(config)
			local Callback = nil
			FnResult.mockImplementation(function(_, p6)
				-- upvalues: Callback (ref)
				Callback = p6
				
				return { componentType = "TILE" }
			end)
			local config1 = {
				entry_order = { "attribution" },
				entry_map = {
					attribution = {
						input_data = {
							kind = {
								value = { universe_id = "12345", creator_key = "User_678" }
							}
						}
					}
				}
			}
			local t = {}
			BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_map_path = "entry_map",
				entry_order = { kind = { type = "binding_path", value = "entry_order" } },
				template_data_map = {
					attribution = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config1 (copy)
				return config1
			end, config2, nil)(false)
			ExpectFunction(Callback).never.toBeNil()
			local CallbackResult = Callback(false)
			ExpectFunction(CallbackResult.universe_id).toBe("12345")
			ExpectFunction(CallbackResult.creator_key).toBe("User_678")
		end)
		ItFunction("SHOULD keep unchanged entries' configs across a paginate and rebuild a changed entry", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), SignalsModule (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), SduiInputDataMergeModule (upval), ExpectFunction (upval)
			FnResult4.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Slice)
				return { componentType = "TILE", slice = Slice }
			end)
			
			local function entry(Title)
				return { input_data = { kind = { value = { title = Title } } } }
			end
			
			local config1 = {
				entry_map_path = "entry_map",
				entry_order = { kind = { type = "binding_path", value = "entry_order" } },
				template_data_map = {
					first = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					second = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					third = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					}
				}
			}
			local Signal, Signal2 = SignalsModule.createSignal({
				entry_order = { "first", "second" },
				entry_map = { first = entry("first"), second = entry("second") }
			})
			local t = {}
			local OrderedTemplateData = BuildLazyNestedComponentListPropModule("ordered_template_data", config1, function()
				-- upvalues: t (copy)
				return t
			end, Signal, config2, nil)
			local Data = OrderedTemplateData(false).data
			Signal2(SduiInputDataMergeModule.merge(Signal(false), {
				entry_order = { "third" },
				entry_map = { second = entry("second2"), third = entry("third") }
			}))
			local Data1 = OrderedTemplateData(false).data
			ExpectFunction(#Data1).toBe(3)
			ExpectFunction(Data1[1]).toBe(Data[1])
			ExpectFunction(Data1[2]).never.toBe(Data[2])
			ExpectFunction(Data1[2].slice(false).title).toBe("second2")
			ExpectFunction(Data1[3].slice(false).title).toBe("third")
			ExpectFunction(FnResult).toHaveBeenCalledTimes(4)
		end)
		ItFunction("SHOULD keep one table per entry for the slice of an entry with no inputs", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), tablesReachableFrom (upval)
			FnResult4.mockReturnValue(config)
			local List = {}
			FnResult.mockImplementation(function(_, p6)
				-- upvalues: List (copy)
				table.insert(List, p6)
				
				return { componentType = "TILE" }
			end)
			local Items = {}
			local Template_data_map = {}
			
			for i = 1, 5 do
				Items[i] = `e{i}`
				Template_data_map[`e{i}`] = {
					roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
				}
			end
			local t = {}
			local t1 = {}
			ExpectFunction(#BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_order = { kind = { type = "literal", value = { items = Items } } },
				template_data_map = Template_data_map
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config2, nil)(false).data).toBe(5)
			local t2 = {}
			local Total = 0
			
			for i1 = 1, #List do
				Total += tablesReachableFrom(List[i1](false), t2)
			end
			ExpectFunction(Total).toBe(5)
		end)
		ItFunction("SHOULD exclude components where componentFilterSignal returns true", function()
			-- upvalues: FnResult4 (upval), config (upval), FnResult (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
			FnResult4.mockReturnValue(config)
			local Count = 0
			FnResult.mockImplementation(function()
				-- upvalues: Count (ref)
				Count += 1
				
				return if Count == 1 then {
					componentType = "TILE",
					componentFilterSignal = function()
						return { data = true }
					end
				} else { componentType = "CARD" }
			end)
			local config1 = { entry_order = { "item_a", "item_b" }, entry_map = {} }
			local t = {}
			local OrderedTemplateData, OrderedTemplateData2 = BuildLazyNestedComponentListPropModule("ordered_template_data", {
				entry_map_path = "entry_map",
				entry_order = { kind = { type = "binding_path", value = "entry_order" } },
				template_data_map = {
					item_a = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					},
					item_b = {
						roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE"
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config1 (copy)
				return config1
			end, config2, nil)
			ExpectFunction(OrderedTemplateData2).toBe(PropResultCategory.PropSignal)
			local OrderedTemplateDataResult = OrderedTemplateData(false)
			ExpectFunction(#OrderedTemplateDataResult.data).toBe(1)
			ExpectFunction(OrderedTemplateDataResult.data[1].componentType).toBe("CARD")
		end)
	end)
	DescribeFunction("inline_component (FFlagSduiInlineNestedComponentSchema)", function()
		-- upvalues: SduiMockUtilitiesModule (upval), DescribeFunction (upval), ItFunction (upval), FnResult (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), FnResult4 (upval)
		local INLINETYPE = SduiMockUtilitiesModule.createMockInlineComponent("INLINE_TYPE")
		DescribeFunction("array_map", function()
			-- upvalues: ItFunction (upval), FnResult (upval), INLINETYPE (copy), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), FnResult4 (upval)
			ItFunction("SHOULD use inline_component as the default template when set", function()
				-- upvalues: FnResult (upval), INLINETYPE (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval), FnResult4 (upval)
				FnResult.mockReturnValue({ componentType = "INLINE" })
				local config = { binding_path = "items", inline_component = INLINETYPE }
				local config1 = { items = { { id = 1 }, { id = 2 } } }
				local Callback = nil
				FnResult1.mockImplementation(function(_, _, _, _, p6)
					-- upvalues: Callback (ref), config1 (copy)
					Callback = p6
					
					return function()
						-- upvalues: Callback (upval), config1 (upval)
						return { data = Callback(config1.items, false) }
					end
				end)
				local t = {}
				ExpectFunction(#BuildLazyNestedComponentListPropModule("array_map", config, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: config1 (copy)
					return config1
				end, config2, nil)(false).data).toBe(2)
				ExpectFunction(FnResult4).never.toHaveBeenCalled()
				ExpectFunction(FnResult.mock.calls[1][1]).toBe(INLINETYPE)
			end)
		end)
		DescribeFunction("scope semantics", function()
			-- upvalues: DescribeFunction (upval), ItFunction (upval), FnResult (upval), INLINETYPE (copy), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
			DescribeFunction("array_map", function()
				-- upvalues: ItFunction (upval), FnResult (upval), INLINETYPE (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
				ItFunction("SHOULD merge entry over parent inputData and override hydration for inline default", function()
					-- upvalues: FnResult (upval), INLINETYPE (upval), FnResult1 (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
					FnResult.mockReturnValue({ componentType = "INLINE" })
					local config = { binding_path = "items", inline_component = INLINETYPE }
					local config1 = {
						universe_id = "u1",
						items = { { name = "A", id = 1 }, { name = "B", id = 2 } }
					}
					
					local function v111()
						-- upvalues: config1 (copy)
						return config1
					end
					
					local config3 = { someAlias = { entity = "value" } }
					
					local function v113()
						-- upvalues: config3 (copy)
						return config3
					end
					
					local Callback = nil
					FnResult1.mockImplementation(function(_, _, _, Callback1, p6)
						-- upvalues: Callback (ref)
						Callback = p6
						
						return function()
							-- upvalues: Callback (upval), Callback1 (copy)
							return { data = Callback(Callback1().items, false) }
						end
					end)
					BuildLazyNestedComponentListPropModule("array_map", config, v113, v111, config2, nil)(false)
					local Call = FnResult.mock.calls[1]
					local Call1 = FnResult.mock.calls[2]
					ExpectFunction(Call[6]).toBe(v113)
					ExpectFunction(Call1[6]).toBe(v113)
					local v3 = Call[2](false)
					ExpectFunction(v3.universe_id).toBe("u1")
					ExpectFunction(v3.name).toBe("A")
					ExpectFunction(v3.id).toBe(1)
					local v4 = Call1[2](false)
					ExpectFunction(v4.universe_id).toBe("u1")
					ExpectFunction(v4.name).toBe("B")
					ExpectFunction(v4.id).toBe(2)
				end)
			end)
			DescribeFunction("ordered_template_data", function()
				-- upvalues: ItFunction (upval), FnResult (upval), INLINETYPE (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
				ItFunction("SHOULD merge feedEntry.input_data over parent inputData with hydration override", function()
					-- upvalues: FnResult (upval), INLINETYPE (upval), BuildLazyNestedComponentListPropModule (upval), config2 (upval), ExpectFunction (upval)
					FnResult.mockReturnValue({ componentType = "INLINE" })
					local config = {
						universe_id = "u1",
						score = 0,
						feed_entries = {
							item_a = {
								input_data = { kind = { value = { score = 100, label = "top" } } }
							}
						}
					}
					
					local function v119()
						-- upvalues: config (copy)
						return config
					end
					
					local config1 = { alias = { x = 1 } }
					
					local function v121()
						-- upvalues: config1 (copy)
						return config1
					end
					
					BuildLazyNestedComponentListPropModule("ordered_template_data", {
						entry_map_path = "feed_entries",
						entry_order = {
							kind = { type = "literal", value = { items = { "item_a" } } }
						},
						template_data_map = { item_a = { inline_component = INLINETYPE } }
					}, v121, v119, config2, nil)(false)
					local Call = FnResult.mock.calls[1]
					ExpectFunction(Call[6]).toBe(v121)
					local v3 = Call[2](false)
					ExpectFunction(v3.universe_id).toBe("u1")
					ExpectFunction(v3.score).toBe(100)
					ExpectFunction(v3.label).toBe("top")
				end)
			end)
		end)
	end)
end)