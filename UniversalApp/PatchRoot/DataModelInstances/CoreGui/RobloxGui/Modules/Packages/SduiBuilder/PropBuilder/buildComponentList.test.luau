local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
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
local FnResult = Jest.fn()
Jest.mock(SduiBuilder.SduiClientBindingBuilder, function()
	-- upvalues: Jest (copy), SduiBuilder (copy), CryoModule (copy), FnResult (copy)
	return CryoModule.Dictionary.join(Jest.requireActual(SduiBuilder.SduiClientBindingBuilder), { buildConfigForComponent = FnResult })
end)
local FnResult1 = Jest.fn()
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: FnResult1 (copy)
	return { reportError = FnResult1 }
end)
local BuildComponentListModule = require(script.Parent.buildComponentList)
local SduiInputDataMergeModule = require(SduiBuilder.Response.SduiInputDataMerge)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)

local function _(p1)
	return function(_)
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	kind = { value = { shared = { component_type = "TILE" } } }
}
local FnResult2 = Jest.fn()

local _ = function(ConfigKey)
	-- upvalues: FnResult2 (copy), GetPropBuilderModule (copy), Jest (copy)
	return {
		appPage = "TestPage",
		debugName = "TestComponent",
		configKey = ConfigKey,
		getTemplateForRobloxComponent = FnResult2,
		getPropBuilder = GetPropBuilderModule,
		resolveLocalizedLiteral = Jest.fn()
	}
end

local function callBuilder(p1)
	-- upvalues: BuildComponentListModule (copy), FnResult2 (copy), GetPropBuilderModule (copy), Jest (copy)
	local Dbs = p1.dbs or {}
	local InputData = p1.inputData or {}
	
	return (BuildComponentListModule("component_list", {
		source = { type = p1.type, value = p1.value },
		default_item = p1.default_item,
		ordered_identifiers = p1.ordered_identifiers
	}, function(_)
		-- upvalues: Dbs (copy)
		return Dbs
	end, function(_)
		-- upvalues: InputData (copy)
		return InputData
	end, {
		appPage = "TestPage",
		debugName = "TestComponent",
		configKey = p1.configKey,
		getTemplateForRobloxComponent = FnResult2,
		getPropBuilder = GetPropBuilderModule,
		resolveLocalizedLiteral = Jest.fn()
	}, nil))
end

DescribeFunction("buildComponentList", function()
	-- upvalues: BeforeEachFunction (copy), FnResult (copy), FnResult2 (copy), FnResult1 (copy), AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), config (copy), callBuilder (copy), ExpectFunction (copy), BuildComponentListModule (copy), GetPropBuilderModule (copy), SignalsModule (copy), SduiInputDataMergeModule (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult (upval), FnResult2 (upval), FnResult1 (upval)
		FnResult.mockReset()
		FnResult2.mockReset()
		FnResult1.mockReset()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("literal source", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval), FnResult1 (upval)
		ItFunction("SHOULD build components from inline literal items", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockReturnValueOnce({ componentType = "tile1" }).mockReturnValueOnce({ componentType = "tile2" })
			ExpectFunction(#callBuilder({
				type = "literal",
				value = {
					items = {
						{ identifier = "a", roblox_component = "Tile" },
						{ identifier = "b", roblox_component = "Tile" }
					}
				}
			})(false).data).toBe(2)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		end)
		ItFunction("SHOULD filter invisible items", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockReturnValueOnce({ componentType = "visible" }).mockReturnValueOnce({
				componentType = "hidden",
				componentFilterSignal = function()
					return { data = true }
				end
			})
			ExpectFunction(#callBuilder({
				type = "literal",
				value = {
					items = {
						{ identifier = "a", roblox_component = "Tile" },
						{ identifier = "b", roblox_component = "Tile" }
					}
				}
			})(false).data).toBe(1)
		end)
		ItFunction("SHOULD report error when no template is found", function()
			-- upvalues: FnResult2 (upval), callBuilder (upval), ExpectFunction (upval), FnResult1 (upval)
			FnResult2.mockReturnValue(nil)
			ExpectFunction(#callBuilder({
				type = "literal",
				value = { items = { { identifier = "orphan" } } }
			})(false).data).toBe(0)
			ExpectFunction(FnResult1).toHaveBeenCalled()
		end)
	end)
	DescribeFunction("binding_path source", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
		ItFunction("SHOULD build items from data resolved via the binding path", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockReturnValue({ componentType = "game" })
			ExpectFunction(#callBuilder({
				type = "binding_path",
				value = "games",
				default_item = { roblox_component = "GameTile" },
				inputData = { games = { { id = "1" }, { id = "2" } } }
			})(false).data).toBe(2)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		end)
	end)
	DescribeFunction("ordered_identifiers", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
		ItFunction("SHOULD reorder literal items by a literal ordered_identifiers", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockReturnValue({ componentType = "tile" })
			ExpectFunction(#callBuilder({
				type = "literal",
				value = {
					items = {
						{ identifier = "c", roblox_component = "Tile" },
						{ identifier = "a", roblox_component = "Tile" },
						{ identifier = "b", roblox_component = "Tile" }
					}
				},
				ordered_identifiers = {
					descriptor = { name = "StringArrayProp" },
					kind = { type = "literal", value = { items = { "a", "b", "c" } } }
				}
			})(false).data).toBe(3)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
		end)
	end)
	DescribeFunction("Item.sort_rank", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
		ItFunction("SHOULD sort literal items ascending by literal sort_rank", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockReturnValue({ componentType = "tile" })
			ExpectFunction(#callBuilder({
				type = "literal",
				value = {
					items = {
						{
							identifier = "c",
							roblox_component = "Tile",
							sort_rank = {
								descriptor = { name = "Int32Prop" },
								kind = { type = "literal", value = 3 }
							}
						},
						{
							identifier = "a",
							roblox_component = "Tile",
							sort_rank = {
								descriptor = { name = "Int32Prop" },
								kind = { type = "literal", value = 1 }
							}
						},
						{
							identifier = "b",
							roblox_component = "Tile",
							sort_rank = {
								descriptor = { name = "Int32Prop" },
								kind = { type = "literal", value = 2 }
							}
						}
					}
				}
			})(false).data).toBe(3)
		end)
	end)
	DescribeFunction("composition of ordered_identifiers and sort_rank", function()
		-- upvalues: FnResult2 (upval), FnResult (upval), ItFunction (upval), callBuilder (upval), ExpectFunction (upval)
		local function setupIdentifiedTemplates()
			-- upvalues: FnResult2 (upval), FnResult (upval)
			local t = {}
			FnResult2.mockImplementation(function(_id)
				-- upvalues: t (copy)
				if t[_id] == nil then
					t[_id] = { _id = _id, kind = { value = { shared = {} } } }
				end
				return t[_id]
			end)
			FnResult.mockImplementation(function(p1)
				return { _id = p1._id }
			end)
			
			return t
		end
		
		local function literalInt32Prop(Value)
			return {
				descriptor = { name = "Int32Prop" },
				kind = { type = "literal", value = Value }
			}
		end
		
		ItFunction("SHOULD let sort_rank refine within the ordered_identifiers base order", function()
			-- upvalues: setupIdentifiedTemplates (copy), callBuilder (upval), literalInt32Prop (copy), ExpectFunction (upval)
			setupIdentifiedTemplates()
			local Data = callBuilder({
				type = "literal",
				value = {
					items = {
						{ identifier = "a", roblox_component = "A" },
						{ identifier = "b", roblox_component = "B" },
						{
							identifier = "c",
							roblox_component = "C",
							sort_rank = literalInt32Prop(1)
						}
					}
				},
				ordered_identifiers = {
					descriptor = { name = "StringArrayProp" },
					kind = { type = "literal", value = { items = { "a", "b", "c" } } }
				}
			})(false).data
			ExpectFunction(#Data).toBe(3)
			ExpectFunction(Data[1]._id).toBe("C")
			ExpectFunction(Data[2]._id).toBe("A")
			ExpectFunction(Data[3]._id).toBe("B")
		end)
	end)
	DescribeFunction("pagination reuse for binding_path source", function()
		-- upvalues: FnResult2 (upval), FnResult (upval), BuildComponentListModule (upval), GetPropBuilderModule (upval), Jest (upval), ItFunction (upval), SignalsModule (upval), ExpectFunction (upval), SduiInputDataMergeModule (upval), config (upval)
		local function setupIdentityConfigs()
			-- upvalues: FnResult2 (upval), FnResult (upval)
			FnResult2.mockImplementation(function(_id)
				return { _id = _id, kind = { value = { shared = {} } } }
			end)
			FnResult.mockImplementation(function(p1)
				return { _template_id = p1._id }
			end)
		end
		
		local function buildBindingPathSignal(p1)
			-- upvalues: BuildComponentListModule (upval), FnResult2 (upval), GetPropBuilderModule (upval), Jest (upval)
			local t = {}
			
			return (BuildComponentListModule("component_list", {
				source = { type = "binding_path", value = p1.bindingPath },
				default_item = p1.default_item,
				ordered_identifiers = p1.ordered_identifiers
			}, function(_)
				-- upvalues: t (copy)
				return t
			end, p1.inputData, {
				appPage = "TestPage",
				debugName = "TestComponent",
				configKey = nil,
				getTemplateForRobloxComponent = FnResult2,
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			}, nil))
		end
		
		ItFunction("SHOULD reuse configs across renders when no sort layer is active", function()
			-- upvalues: setupIdentityConfigs (copy), SignalsModule (upval), buildBindingPathSignal (copy), ExpectFunction (upval), FnResult (upval), SduiInputDataMergeModule (upval)
			setupIdentityConfigs()
			local Signal, Signal2 = SignalsModule.createSignal({ games = { { id = "1" }, { id = "2" } } })
			local BindingPathSignal = buildBindingPathSignal({
				bindingPath = "games",
				default_item = { roblox_component = "GameTile" },
				inputData = Signal
			})
			local BindingPathSignalResult = BindingPathSignal(false)
			ExpectFunction(#BindingPathSignalResult.data).toBe(2)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
			Signal2(SduiInputDataMergeModule.merge(Signal(false), { games = { { id = "3" } } }))
			local BindingPathSignalResult1 = BindingPathSignal(false)
			ExpectFunction(#BindingPathSignalResult1.data).toBe(3)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
			ExpectFunction(BindingPathSignalResult1.data[1]).toBe(BindingPathSignalResult.data[1])
			ExpectFunction(BindingPathSignalResult1.data[2]).toBe(BindingPathSignalResult.data[2])
		end)
		
		local function _()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Slice)
				return { slice = Slice }
			end)
		end
		
		ItFunction("SHOULD show a map row's new fields WHEN a paginate changes the row in a list with no sort layer", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), SignalsModule (upval), buildBindingPathSignal (copy), SduiInputDataMergeModule (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Slice)
				return { slice = Slice }
			end)
			local Signal, Signal2 = SignalsModule.createSignal({
				games = { alpha = { name = "old" }, beta = { name = "same" } }
			})
			local BindingPathSignal = buildBindingPathSignal({
				bindingPath = "games",
				default_item = { roblox_component = "GameTile" },
				inputData = Signal
			})
			
			local function _(List, Name)
				for _, value in List do
					if value.slice(false).name == Name then
						return value
					end
				end
				return nil
			end
			
			local Data = BindingPathSignal(false).data
			Signal2(SduiInputDataMergeModule.merge(Signal(false), { games = { alpha = { name = "new" } } }))
			local Data1 = BindingPathSignal(false).data
			local v1 = nil
			
			for _, value in Data1 do
				if value.slice(false).name == "new" then
					v1 = value
					break
				end
			end
			ExpectFunction(v1).never.toBeNil()
			local v2 = nil
			
			for _, value1 in Data1 do
				if value1.slice(false).name == "old" then
					v2 = value1
					break
				end
			end
			ExpectFunction(v2).toBeNil()
			local v3 = nil
			
			for _, value2 in Data1 do
				if value2.slice(false).name == "same" then
					v3 = value2
					break
				end
			end
			local ToBeFunction: (any) -> () = ExpectFunction(v3).toBe
			local v4 = nil
			
			for _, entry in Data do
				if entry.slice(false).name == "same" then
					v4 = entry
					break
				end
			end
			ToBeFunction(v4)
		end)
		ItFunction("SHOULD rebuild only the changed row across repeated paginates WHEN no sort layer is active", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), SignalsModule (upval), buildBindingPathSignal (copy), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Slice)
				return { slice = Slice }
			end)
			local config1 = { name = "A" }
			local config2 = { name = "B2" }
			local Signal, Signal2 = SignalsModule.createSignal({ games = { config1, { name = "B" } } })
			local BindingPathSignal = buildBindingPathSignal({
				bindingPath = "games",
				default_item = { roblox_component = "GameTile" },
				inputData = Signal
			})
			local Data = BindingPathSignal(false).data
			Signal2({ games = { config1, config2 } })
			local Data1 = BindingPathSignal(false).data
			Signal2({ games = { config1, config2, { name = "C" } } })
			local Data2 = BindingPathSignal(false).data
			ExpectFunction(#Data2).toBe(3)
			ExpectFunction(Data1[1]).toBe(Data[1])
			ExpectFunction(Data1[2]).never.toBe(Data[2])
			ExpectFunction(Data2[1]).toBe(Data[1])
			ExpectFunction(Data2[2]).toBe(Data1[2])
		end)
		ItFunction("SHOULD keep an unchanged row's config and rebuild a changed one WHEN a sorted list paginates", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), SignalsModule (upval), buildBindingPathSignal (copy), SduiInputDataMergeModule (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Slice)
				return { slice = Slice }
			end)
			local Signal, Signal2 = SignalsModule.createSignal({
				games = { alpha = { name = "A" }, beta = { name = "B" } }
			})
			local BindingPathSignal = buildBindingPathSignal({
				bindingPath = "games",
				default_item = { roblox_component = "GameTile" },
				ordered_identifiers = {
					descriptor = { name = "StringArrayProp" },
					kind = {
						type = "literal",
						value = { items = { "beta", "alpha" } }
					}
				},
				inputData = Signal
			})
			local Data = BindingPathSignal(false).data
			Signal2(SduiInputDataMergeModule.merge(Signal(false), { games = { beta = { name = "B2" } } }))
			local Data1 = BindingPathSignal(false).data
			ExpectFunction(#Data1).toBe(2)
			ExpectFunction(Data1[2]).toBe(Data[2])
			ExpectFunction(Data1[1]).never.toBe(Data[1])
			ExpectFunction(Data1[1].slice(false).name).toBe("B2")
		end)
	end)
	DescribeFunction("filtered entries for binding_path source", function()
		-- upvalues: BeforeEachFunction (upval), SignalsModule (upval), FnResult2 (upval), config (upval), FnResult (upval), BuildComponentListModule (upval), GetPropBuilderModule (upval), Jest (upval), ItFunction (upval), ExpectFunction (upval)
		local Callback1 = nil
		local Callback = nil
		local v5 = nil
		local Callback2 = nil
		local ComponentList = nil
		BeforeEachFunction(function()
			-- upvalues: Callback1 (ref), Callback (ref), SignalsModule (upval), v5 (ref), Callback2 (ref), FnResult2 (upval), config (upval), FnResult (upval), ComponentList (ref), BuildComponentListModule (upval), GetPropBuilderModule (upval), Jest (upval)
			Callback1, Callback = SignalsModule.createSignal({})
			v5, Callback2 = SignalsModule.createSignal({ games = {} })
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function(_, Callback)
				-- upvalues: Callback1 (upval)
				local Id = Callback(false).id
				
				return {
					id = Id,
					componentFilterSignal = function(p1)
						-- upvalues: Callback1 (upval), Id (copy)
						return { data = Callback1(p1)[Id] == true }
					end
				}
			end)
			local t = {}
			ComponentList = BuildComponentListModule("component_list", {
				source = { type = "binding_path", value = "games" },
				default_item = { roblox_component = "GameTile" }
			}, function(_)
				-- upvalues: t (copy)
				return t
			end, v5, {
				appPage = "TestPage",
				debugName = "TestComponent",
				configKey = nil,
				getTemplateForRobloxComponent = FnResult2,
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			}, nil)
		end)
		
		local function rows(...)
			local List = {}
			
			for _, Id in { ... } do
				table.insert(List, { id = Id })
			end
			return List
		end
		
		local function hide(...)
			-- upvalues: Callback (ref)
			local t = {}
			
			for _, value in { ... } do
				t[value] = true
			end
			Callback(t)
		end
		
		local function _()
			-- upvalues: ComponentList (ref)
			local Ids = {}
			
			for _, entry in ComponentList(false).data do
				table.insert(Ids, entry.id)
			end
			return Ids
		end
		
		ItFunction("SHOULD show the remaining entries WHEN entries are filtered one after another", function()
			-- upvalues: Callback2 (ref), rows (copy), ComponentList (ref), hide (copy), ExpectFunction (upval)
			Callback2({ games = rows("a", "b", "c", "d", "e") })
			ComponentList(false)
			hide("b")
			local Ids = {}
			
			for _, entry in ComponentList(false).data do
				table.insert(Ids, entry.id)
			end
			ExpectFunction(Ids).toEqual({ "a", "c", "d", "e" })
			hide("b", "d")
			local Ids1 = {}
			
			for _, entry1 in ComponentList(false).data do
				table.insert(Ids1, entry1.id)
			end
			ExpectFunction(Ids1).toEqual({ "a", "c", "e" })
			hide("b", "d", "a")
			local Ids2 = {}
			
			for _, entry2 in ComponentList(false).data do
				table.insert(Ids2, entry2.id)
			end
			ExpectFunction(Ids2).toEqual({ "c", "e" })
		end)
		ItFunction("SHOULD put an entry back in its place WHEN it is no longer filtered", function()
			-- upvalues: Callback2 (ref), rows (copy), ComponentList (ref), hide (copy), ExpectFunction (upval)
			Callback2({ games = rows("a", "b", "c") })
			local Data = ComponentList(false).data
			hide("b")
			local Ids = {}
			
			for _, entry in ComponentList(false).data do
				table.insert(Ids, entry.id)
			end
			ExpectFunction(Ids).toEqual({ "a", "c" })
			hide()
			local Data1 = ComponentList(false).data
			local Ids1 = {}
			
			for _, entry1 in ComponentList(false).data do
				table.insert(Ids1, entry1.id)
			end
			ExpectFunction(Ids1).toEqual({ "a", "b", "c" })
			ExpectFunction(Data1[1]).toBe(Data[1])
			ExpectFunction(Data1[2]).never.toBe(Data[2])
			ExpectFunction(Data1[3]).toBe(Data[3])
		end)
	end)
	DescribeFunction("unknown kind", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), callBuilder (upval)
		ItFunction("SHOULD error on unknown source kind", function()
			-- upvalues: ExpectFunction (upval), callBuilder (upval)
			ExpectFunction(function()
				-- upvalues: callBuilder (upval)
				callBuilder({ type = "conditional", value = {} })
			end).toThrow()
		end)
	end)
	DescribeFunction("pool source", function()
		-- upvalues: BuildComponentListModule (upval), FnResult2 (upval), GetPropBuilderModule (upval), Jest (upval), ItFunction (upval), ExpectFunction (upval), FnResult (upval), config (upval)
		local function inputDataWithCells(p1)
			local config = {
				_section = {
					cells = function(_)
						-- upvalues: p1 (copy)
						return p1
					end
				}
			}
			
			return function(_)
				-- upvalues: config (copy)
				return config
			end
		end
		
		local function callPool(p1)
			-- upvalues: BuildComponentListModule (upval), FnResult2 (upval), GetPropBuilderModule (upval), Jest (upval)
			local t = {}
			
			return (BuildComponentListModule("component_list", {
				source = { type = "pool", value = true },
				default_item = p1.default_item,
				ordered_identifiers = p1.ordered_identifiers
			}, function(_)
				-- upvalues: t (copy)
				return t
			end, p1.inputData, {
				appPage = "TestPage",
				debugName = "TestComponent",
				configKey = nil,
				getTemplateForRobloxComponent = FnResult2,
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			}, nil))
		end
		
		ItFunction("SHOULD return empty when parent inputData has no _section namespace", function()
			-- upvalues: callPool (copy), ExpectFunction (upval), FnResult (upval)
			local t = {}
			ExpectFunction(#callPool({
				inputData = function(_)
					-- upvalues: t (copy)
					return t
				end,
				default_item = { roblox_component = "GameTile" }
			})(false).data).toBe(0)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(0)
		end)
		ItFunction("SHOULD emit a mixed configs+blanks list in row-major order", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callPool (copy), inputDataWithCells (copy), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function()
				return { componentType = "tile" }
			end)
			local Data = callPool({
				inputData = inputDataWithCells({
					{
						realIndex = 1,
						item = { universe_id = "1" },
						spanOverride = { colSpan = 2, rowSpan = 1 }
					},
					{},
					{ realIndex = 2, item = { universe_id = "2" } },
					{ realIndex = 3, item = { universe_id = "3" } }
				}),
				default_item = { roblox_component = "GameTile" }
			})(false).data
			ExpectFunction(#Data).toBe(4)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(3)
			ExpectFunction(Data[1].isBlank).toBeUndefined()
			ExpectFunction(Data[1].realIndex).toBe(1)
			ExpectFunction(Data[1].spanOverride).toEqual({ colSpan = 2, rowSpan = 1 })
			ExpectFunction(Data[2].isBlank).toBe(true)
			ExpectFunction(Data[3].isBlank).toBeUndefined()
			ExpectFunction(Data[3].realIndex).toBe(2)
			ExpectFunction(Data[3].spanOverride).toBeUndefined()
			ExpectFunction(Data[4].isBlank).toBeUndefined()
			ExpectFunction(Data[4].realIndex).toBe(3)
		end)
		ItFunction("SHOULD preserve deferred-stub metatables when stitching realIndex/spanOverride", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), BuildComponentListModule (upval), inputDataWithCells (copy), GetPropBuilderModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function()
				-- upvalues: FnResult (upval)
				local Calls = FnResult.mock.calls
				Calls[#Calls][7].template = "materialized"
			end)
			local t = {}
			local Data = BuildComponentListModule("component_list", {
				defer_item_build = true,
				source = { type = "pool", value = true },
				default_item = { roblox_component = "GameTile" }
			}, function(_)
				-- upvalues: t (copy)
				return t
			end, inputDataWithCells({
				{
					realIndex = 1,
					item = { universe_id = "1" },
					spanOverride = { colSpan = 2, rowSpan = 1 }
				},
				{},
				{ realIndex = 2, item = { universe_id = "2" } }
			}), {
				appPage = "TestPage",
				debugName = "TestComponent",
				configKey = nil,
				getTemplateForRobloxComponent = FnResult2,
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			}, nil)(false).data
			ExpectFunction(#Data).toBe(3)
			ExpectFunction(Data[2].isBlank).toBe(true)
			ExpectFunction(Data[1].realIndex).toBe(1)
			ExpectFunction(Data[1].spanOverride).toEqual({ colSpan = 2, rowSpan = 1 })
			ExpectFunction(Data[1].isBlank).toBe(false)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(0)
			ExpectFunction(Data[1].template).toBe("materialized")
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
	end)
	DescribeFunction("implicit feed-layout detection (non-pool sections)", function()
		-- upvalues: ItFunction (upval), FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
		ItFunction("SHOULD write per-section startRowGetter when any section has multi-row", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function()
				return { componentType = "section" }
			end)
			local Data = callBuilder({
				type = "binding_path",
				value = "sections",
				configKey = "FeedLayoutTest_Accumulator",
				default_item = { roblox_component = "CollectionGrid" },
				inputData = {
					sections = {
						{ identifier = "a", max_visible_rows = 2 },
						{ identifier = "b", max_visible_rows = 3 },
						{ identifier = "c", max_visible_rows = 1 }
					}
				}
			})(false).data
			ExpectFunction(#Data).toBe(3)
			ExpectFunction(Data[1].startRowGetter(false)).toBe(1)
			ExpectFunction(Data[2].startRowGetter(false)).toBe(3)
			ExpectFunction(Data[3].startRowGetter(false)).toBe(6)
			ExpectFunction(Data[1]._requiresDataBinding).toBe(true)
		end)
		ItFunction("SHOULD NOT write startRowGetter when every section is single-row", function()
			-- upvalues: FnResult2 (upval), config (upval), FnResult (upval), callBuilder (upval), ExpectFunction (upval)
			FnResult2.mockReturnValue(config)
			FnResult.mockImplementation(function()
				return { componentType = "section" }
			end)
			local Data = callBuilder({
				type = "binding_path",
				value = "sections",
				configKey = "FeedLayoutTest_AllSingleRow",
				default_item = { roblox_component = "Carousel" },
				inputData = {
					sections = {
						{ identifier = "a" },
						{ identifier = "b", max_visible_rows = 1 },
						{ identifier = "c" }
					}
				}
			})(false).data
			ExpectFunction(#Data).toBe(3)
			ExpectFunction(Data[1].startRowGetter).toBeUndefined()
			ExpectFunction(Data[2].startRowGetter).toBeUndefined()
			ExpectFunction(Data[3].startRowGetter).toBeUndefined()
			ExpectFunction(Data[1]._requiresDataBinding).toBeUndefined()
		end)
	end)
end)