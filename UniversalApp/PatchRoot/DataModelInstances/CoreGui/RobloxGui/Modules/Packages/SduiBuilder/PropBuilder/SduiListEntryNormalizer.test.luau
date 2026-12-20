local Parent = script:FindFirstAncestor("SduiBuilder").Parent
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
local SduiListEntryNormalizerModule = require(script.Parent.SduiListEntryNormalizer)
local FnResult = Jest.fn()

local function _()
	-- upvalues: FnResult (copy), Jest (copy)
	return {
		appPage = "TestPage",
		debugName = "TestNormalizer",
		getTemplateForRobloxComponent = FnResult,
		getPropBuilder = Jest.fn(),
		resolveLocalizedLiteral = Jest.fn()
	}
end

local config = { kind = { value = { shared = {} } } }
local config1 = { kind = { value = { shared = {} } } }
local Inline_component = {
	kind = { type = "view", value = { props = {}, shared = {} } }
}
DescribeFunction("SduiListEntryNormalizer", function()
	-- upvalues: BeforeEachFunction (copy), FnResult (copy), AfterAllFunction (copy), Jest (copy), ItFunction (copy), config1 (copy), SduiListEntryNormalizerModule (copy), Inline_component (copy), ExpectFunction (copy), DescribeFunction (copy), config (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult (upval)
		FnResult.mockReset()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD retain the selected RCT through row, override, default, and inline selection", function()
		-- upvalues: FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Inline_component (upval), Jest (upval), ExpectFunction (upval)
		FnResult.mockImplementation(function(p1)
			-- upvalues: config1 (upval)
			return if p1 == "Missing" then nil else config1
		end)
		local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({
			{ identifier = "row", roblox_component = "Row" },
			{ identifier = "override", roblox_component = "Missing" },
			{ identifier = "default", roblox_component = "Missing" },
			{
				identifier = "inline",
				roblox_component = "Row",
				inline_component = Inline_component
			}
		}, { roblox_component = "Default" }, { override = { roblox_component = "Override" } }, {
			appPage = "TestPage",
			debugName = "TestNormalizer",
			getTemplateForRobloxComponent = FnResult,
			getPropBuilder = Jest.fn(),
			resolveLocalizedLiteral = Jest.fn()
		})
		ExpectFunction(NormalizeBoundDataResult[1].robloxComponent).toBe("Row")
		ExpectFunction(NormalizeBoundDataResult[2].robloxComponent).toBe("Override")
		ExpectFunction(NormalizeBoundDataResult[3].robloxComponent).toBe("Default")
		ExpectFunction(NormalizeBoundDataResult[4].robloxComponent).toBeNil()
		ExpectFunction(NormalizeBoundDataResult[4].template).toBe(Inline_component)
	end)
	DescribeFunction("normalizeLiteralItems", function()
		-- upvalues: ItFunction (upval), FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval), Inline_component (upval)
		ItFunction("SHOULD produce one Entry per Item with sourceMode literal", function()
			-- upvalues: FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config1)
			local NormalizeLiteralItemsResult = SduiListEntryNormalizerModule.normalizeLiteralItems({
				{ identifier = "a", roblox_component = "Tile" },
				{ identifier = "b", roblox_component = "Tile" }
			}, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(#NormalizeLiteralItemsResult).toBe(2)
			ExpectFunction(NormalizeLiteralItemsResult[1].identifier).toBe("a")
			ExpectFunction(NormalizeLiteralItemsResult[1].sourceMode).toBe("literal")
			ExpectFunction(NormalizeLiteralItemsResult[2].identifier).toBe("b")
			ExpectFunction(NormalizeLiteralItemsResult[2].sourceMode).toBe("literal")
		end)
		ItFunction("SHOULD pick item's roblox_component template when present", function()
			-- upvalues: FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config1)
			local NormalizeLiteralItemsResult = SduiListEntryNormalizerModule.normalizeLiteralItems({ { identifier = "a", roblox_component = "SpecialTile" } }, { roblox_component = "DefaultTile" }, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(NormalizeLiteralItemsResult[1].template).toBe(config1)
			ExpectFunction(NormalizeLiteralItemsResult[1].isInline).toBe(false)
			ExpectFunction(FnResult).toHaveBeenCalledWith("SpecialTile")
		end)
		ItFunction("SHOULD prefer item.inline_component over roblox_component", function()
			-- upvalues: SduiListEntryNormalizerModule (upval), Inline_component (upval), FnResult (upval), Jest (upval), ExpectFunction (upval)
			local NormalizeLiteralItemsResult = SduiListEntryNormalizerModule.normalizeLiteralItems({
				{
					identifier = "a",
					roblox_component = "ShouldNotUse",
					inline_component = Inline_component
				}
			}, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(NormalizeLiteralItemsResult[1].template).toBe(Inline_component)
			ExpectFunction(NormalizeLiteralItemsResult[1].isInline).toBe(true)
			ExpectFunction(FnResult).never.toHaveBeenCalled()
		end)
	end)
	DescribeFunction("normalizeBoundData", function()
		-- upvalues: ItFunction (upval), FnResult (upval), config (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval), config1 (upval)
		ItFunction("SHOULD treat an array-like table as a list of rows", function()
			-- upvalues: FnResult (upval), config (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config)
			local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({ { game_id = "1" }, { game_id = "2" } }, { roblox_component = "GameTile" }, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(#NormalizeBoundDataResult).toBe(2)
			ExpectFunction(NormalizeBoundDataResult[1].sourceMode).toBe("data")
			ExpectFunction(NormalizeBoundDataResult[1].item.game_id).toBe("1")
		end)
		ItFunction("SHOULD treat a map-like table with the key as identifier", function()
			-- upvalues: FnResult (upval), config (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config)
			local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({
				attribution = { title = "Creator" },
				description = { text = "A game" }
			}, { roblox_component = "FeedEntry" }, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(#NormalizeBoundDataResult).toBe(2)
			local List = {
				NormalizeBoundDataResult[1].identifier,
				NormalizeBoundDataResult[2].identifier
			}
			table.sort(List)
			ExpectFunction(List[1]).toBe("attribution")
			ExpectFunction(List[2]).toBe("description")
		end)
		ItFunction("SHOULD pick row.roblox_component when present (overrides default)", function()
			-- upvalues: FnResult (upval), config1 (upval), config (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockImplementation(function(p1)
				-- upvalues: config1 (upval), config (upval)
				return if p1 == "SpecialTile" then config1 elseif p1 == "DefaultTile" then config else nil
			end)
			local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({
				{ game_id = "1" },
				{ game_id = "2", roblox_component = "SpecialTile" }
			}, { roblox_component = "DefaultTile" }, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(NormalizeBoundDataResult[1].template).toBe(config)
			ExpectFunction(NormalizeBoundDataResult[2].template).toBe(config1)
		end)
		ItFunction("SHOULD assign defaultItem.inputs to every entry regardless of row contents", function()
			-- upvalues: FnResult (upval), config (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config)
			local Inputs = { theme = {} }
			local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({
				{ game_id = "1", inputs = { label = "shouldBeIgnored" } },
				{ game_id = "2" }
			}, { roblox_component = "Tile", inputs = Inputs }, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(NormalizeBoundDataResult[1].inputs).toBe(Inputs)
			ExpectFunction(NormalizeBoundDataResult[2].inputs).toBe(Inputs)
		end)
	end)
	DescribeFunction("sortRankProp propagation", function()
		-- upvalues: ItFunction (upval), FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Jest (upval), ExpectFunction (upval)
		local Sort_rank = {
			descriptor = { name = "Int32Prop" },
			kind = { type = "literal", value = 7 }
		}
		local Sort_rank1 = {
			descriptor = { name = "Int32Prop" },
			kind = { type = "literal", value = 99 }
		}
		local Sort_rank2 = {
			descriptor = { name = "Int32Prop" },
			kind = { type = "literal", value = 42 }
		}
		ItFunction("SHOULD propagate default_item.sort_rank to bound array rows", function()
			-- upvalues: FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Sort_rank1 (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config1)
			local NormalizeBoundDataResult = SduiListEntryNormalizerModule.normalizeBoundData({ { game_pass_id = "1" }, { game_pass_id = "2" } }, { roblox_component = "Tile", sort_rank = Sort_rank1 }, nil, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(NormalizeBoundDataResult[1].sortRankProp).toBe(Sort_rank1)
			ExpectFunction(NormalizeBoundDataResult[2].sortRankProp).toBe(Sort_rank1)
		end)
		ItFunction("SHOULD let row sort_rank win over override and default", function()
			-- upvalues: FnResult (upval), config1 (upval), SduiListEntryNormalizerModule (upval), Sort_rank (copy), Sort_rank1 (copy), Sort_rank2 (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue(config1)
			ExpectFunction(SduiListEntryNormalizerModule.normalizeBoundData({ a = { sort_rank = Sort_rank } }, { roblox_component = "Tile", sort_rank = Sort_rank1 }, {
				a = { roblox_component = "Tile", sort_rank = Sort_rank2 }
			}, {
				appPage = "TestPage",
				debugName = "TestNormalizer",
				getTemplateForRobloxComponent = FnResult,
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			})[1].sortRankProp).toBe(Sort_rank)
		end)
	end)
end)