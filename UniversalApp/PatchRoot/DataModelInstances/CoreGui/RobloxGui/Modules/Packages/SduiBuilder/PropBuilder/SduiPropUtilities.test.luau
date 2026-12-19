local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JoinFunction = require(Parent.TypedCryo.TypedCryo).Dictionary.join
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
local SignalsModule = require(Parent.Signals)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local CreateDataHydrationMockModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.createDataHydrationMock)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	Color = {
		Primary = Color3.new(1, 0, 0),
		Secondary = Color3.new(0, 1, 0)
	},
	Typography = { Body = { FontSize = 14, Font = Enum.Font.Gotham } }
}
Jest.mock(Parent.DesignTokens.getStore, function()
	-- upvalues: Jest (copy), config (copy)
	return Jest.fn(function()
		-- upvalues: config (upval)
		return {
			getTokens = function()
				-- upvalues: config (upval)
				return config
			end
		}
	end)
end)
local t = {}

local function getOrCreatePageScopeSignal(ConfigKey, p1)
	-- upvalues: t (copy), SignalsModule (copy)
	if not t[ConfigKey] then
		t[ConfigKey] = {}
	end
	if not t[ConfigKey][p1] then
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		t[ConfigKey][p1] = { get = Signal, set = Signal2 }
	end
	return t[ConfigKey][p1]
end

local _ = function(p1, p2)
	-- upvalues: getOrCreatePageScopeSignal (copy)
	return getOrCreatePageScopeSignal(p1, p2).get
end

local _ = function(p1, p2)
	-- upvalues: getOrCreatePageScopeSignal (copy)
	return getOrCreatePageScopeSignal(p1, p2).get(false)
end

local _ = function(p1, p2, p3)
	-- upvalues: getOrCreatePageScopeSignal (copy)
	getOrCreatePageScopeSignal(p1, p2).set(p3)
end

local _ = function(Key)
	-- upvalues: t (copy)
	if t[Key] then
		for _, value in t[Key] do
			value.set(nil)
		end
		t[Key] = nil
	end
end

local TestBadge = SignalsModule.createSignal({
	name = "Test Badge",
	description = "Badge Description",
	awardedDate = "2024-01-01"
})
local Ready = SignalsModule.createSignal("Ready")
JestGlobalsModule.beforeEach(function()
	-- upvalues: CreateDataHydrationMockModule (copy), Jest (copy), TestBadge (copy), Ready (copy)
	CreateDataHydrationMockModule.installDataHydrationMock(function()
		-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), TestBadge (upval), Ready (upval)
		return CreateDataHydrationMockModule.createDataHydrationMock({
			Badges = {
				getBadgeInfoStore = Jest.fn(function()
					-- upvalues: Jest (upval), TestBadge (upval), Ready (upval)
					return {
						getBadgeInfo = Jest.fn(function()
							-- upvalues: TestBadge (upval), Ready (upval)
							return { data = TestBadge, status = Ready }
						end)
					}
				end)
			}
		})
	end)
end)
local Tbl = {}
local Callback2 = nil
local Callback1 = nil

local _ = function()
	-- upvalues: Tbl (copy), Callback2 (ref), Callback1 (ref)
	table.clear(Tbl)
	Callback2 = nil
	Callback1 = nil
end

local function mockGetDataObjectSignal(p1, p2, p3, p4)
	-- upvalues: Callback1 (ref), TestBadge (copy), Ready (copy)
	return if Callback1 then Callback1(p1, p2, p3, p4) else { data = TestBadge, status = Ready }
end

local function mockGetFieldValue(p1, List, p2, p3, p4)
	-- upvalues: Tbl (copy), Callback2 (ref), Callback1 (ref), TestBadge (copy), Ready (copy)
	table.insert(Tbl, {
		p1,
		List,
		p2,
		p3,
		p4
	})
	
	if Callback2 then
		return Callback2(p1, List, p2, p3, p4)
	end
	local t = {}
	
	if not (if Callback1 then Callback1(p1, t, p2, p4) else { data = TestBadge, status = Ready }) then
		error(`No available data object for {p1} {table.concat(List, ".")} for id: {p2}`)
	end
	local TestBadgeResult = TestBadge(p3)
	
	if not TestBadgeResult then
		return nil, Ready(p3)
	end
	local TestBadgeResult1 = TestBadgeResult
	
	for i = 2, #List do
		if type(TestBadgeResult1) ~= "table" then
			return nil, Ready(p3)
		end
		TestBadgeResult1 = TestBadgeResult1[List[i]]
	end
	return TestBadgeResult1, Ready(p3)
end

local config1 = {
	screenWidth = 1920,
	screenHeight = 1080,
	isPortrait = false,
	isSpatial = false,
	lastInput = "MouseAndKeyboard",
	preferredInput = "MouseAndKeyboard"
}

local function mockIsClientContentType(p5): boolean
	return p5 == "responsive" or p5 == "clientPageScope"
end

local function mockGetFieldValueForClientContentType(p5, Entry, p6, p7)
	-- upvalues: config1 (copy), getOrCreatePageScopeSignal (copy)
	if p5 == "responsive" and #Entry == 2 then
		return config1[Entry[2]]
	elseif p5 ~= "clientPageScope" then
		return nil
	else
		local ConfigKey = if p7 then p7.configKey else nil
		
		if ConfigKey and #Entry >= 2 then
			return getOrCreatePageScopeSignal(ConfigKey, Entry[2]).get(p6), nil
		else
			return nil
		end
	end
end

Jest.mock(SduiBuilder.SduiDataBinder, function()
	-- upvalues: mockGetFieldValue (copy), mockGetDataObjectSignal (copy), mockIsClientContentType (copy), mockGetFieldValueForClientContentType (copy)
	return {
		getFieldValue = mockGetFieldValue,
		getDataObjectSignal = mockGetDataObjectSignal,
		isClientContentType = mockIsClientContentType,
		getFieldValueForClientContentType = mockGetFieldValueForClientContentType
	}
end)
local FnResult = Jest.fn()
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: FnResult (copy)
	return { reportError = FnResult }
end)
local FnResult1 = Jest.fn(function(p5: number, _): string
	return if p5 >= 1000000 then string.format("%.0fM", p5 / 1000000) elseif p5 >= 1000 then string.format("%.1fK", p5 / 1000) else tostring(p5)
end)
local FnResult2 = Jest.fn(function(p5, _): string
	return (tostring(p5))
end)
Jest.mock(Parent.Localization.NumberLocalization, function()
	-- upvalues: FnResult1 (copy), FnResult2 (copy)
	return { abbreviate = FnResult1, localize = FnResult2 }
end)
local SduiPropUtilitiesModule = require(script.Parent.SduiPropUtilities)
local Tbl1 = {
	appPage = "TestPage",
	debugName = "TestComponent",
	configKey = nil,
	currentComponentType = nil,
	currentParserName = nil,
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}
local Copy = table.clone(Tbl1)
Copy.configKey = "test_page_123"
DescribeFunction("SduiPropUtils", function()
	-- upvalues: BeforeEachFunction (copy), Jest (copy), AfterAllFunction (copy), DescribeFunction (copy), ItFunction (copy), SduiPropUtilitiesModule (copy), ExpectFunction (copy), Tbl1 (copy), FnResult (copy), config (copy), DataStatus (copy), FnResult2 (copy), SduiMockUtilitiesModule (copy), JoinFunction (copy), PropResultCategory (copy), Callback2 (ref), Tbl (copy), Callback1 (ref), SignalsModule (copy), t (copy), getOrCreatePageScopeSignal (copy), Copy (copy)
	BeforeEachFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("generateStaticPropValue", function()
		-- upvalues: ItFunction (upval), SduiPropUtilitiesModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD return the literal value when no propParser is provided", function()
			-- upvalues: SduiPropUtilitiesModule (upval), ExpectFunction (upval)
			ExpectFunction((SduiPropUtilitiesModule.generateStaticPropValue("test value"))).toBe("test value")
		end)
	end)
	DescribeFunction("generateDynamicBindingPropValue", function()
		-- upvalues: ItFunction (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), FnResult (upval)
		ItFunction("SHOULD resolve value from inputData", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local t = {}
			local config = { user = { name = "Alice" } }
			local UserName = SduiPropUtilitiesModule.generateDynamicBindingPropValue("user.name", function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, function()
				-- upvalues: config (copy)
				return config
			end)
			ExpectFunction((typeof(UserName))).toBe("function")
			ExpectFunction(UserName(false).data).toBe("Alice")
		end)
		ItFunction("SHOULD resolve value from hydration source", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local config = { badge = { contentType = "badge", id = "123" } }
			local t = {}
			local BadgeName = SduiPropUtilitiesModule.generateDynamicBindingPropValue("badge.name", function()
				-- upvalues: config (copy)
				return config
			end, Tbl1, function()
				-- upvalues: t (copy)
				return t
			end)
			ExpectFunction((typeof(BadgeName))).toBe("function")
			ExpectFunction(BadgeName(false).data).toBe("Test Badge")
		end)
		ItFunction("SHOULD return nil and report error when binding source not found for hydration data", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), FnResult (upval)
			local t = {}
			local t1 = {}
			local UniverseField = SduiPropUtilitiesModule.generateDynamicBindingPropValue("universe.field", function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, function()
				-- upvalues: t1 (copy)
				return t1
			end)
			ExpectFunction((typeof(UniverseField))).toBe("function")
			ExpectFunction(UniverseField(false).data).toBeNil()
			ExpectFunction(FnResult).toHaveBeenCalled()
		end)
	end)
	DescribeFunction("generateTokenBindingPropValue", function()
		-- upvalues: ItFunction (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), config (upval)
		ItFunction("SHOULD resolve token value from path", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), config (upval)
			local ColorPrimary = SduiPropUtilitiesModule.generateTokenBindingPropValue("Color.Primary", Tbl1)
			ExpectFunction((typeof(ColorPrimary))).toBe("function")
			ExpectFunction(ColorPrimary(false).data).toBe(config.Color.Primary)
		end)
	end)
	DescribeFunction("generateFormatStringPropValue", function()
		-- upvalues: ItFunction (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), DescribeFunction (upval), DataStatus (upval), FnResult (upval), FnResult2 (upval)
		ItFunction("SHOULD substitute literal args into format string", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local t = {}
			local t1 = {}
			local FormatStringPropValue = SduiPropUtilitiesModule.generateFormatStringPropValue({
				str = "Hello {name}!",
				args = { name = { kind = { type = "literal", value = "World" } } }
			}, function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, function()
				-- upvalues: t1 (copy)
				return t1
			end)
			ExpectFunction((typeof(FormatStringPropValue))).toBe("function")
			ExpectFunction(FormatStringPropValue(false).data).toBe("Hello World!")
		end)
		ItFunction("SHOULD resolve binding_path args from hydration source", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local config = { badge = { contentType = "badge", id = "123" } }
			local t = {}
			local FormatStringPropValue = SduiPropUtilitiesModule.generateFormatStringPropValue({
				str = "Badge: {badgeName}",
				args = {
					badgeName = { kind = { type = "binding_path", value = "badge.name" } }
				}
			}, function()
				-- upvalues: config (copy)
				return config
			end, Tbl1, function()
				-- upvalues: t (copy)
				return t
			end)
			ExpectFunction((typeof(FormatStringPropValue))).toBe("function")
			ExpectFunction(FormatStringPropValue(false).data).toBe("Badge: Test Badge")
		end)
		ItFunction("SHOULD return nil when binding_path arg is unavailable", function()
			-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local t = {}
			local t1 = {}
			local FormatStringPropValue = SduiPropUtilitiesModule.generateFormatStringPropValue({
				str = "Badge: {badgeName}",
				args = {
					badgeName = {
						kind = { type = "binding_path", value = "missing.field" }
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, function()
				-- upvalues: t1 (copy)
				return t1
			end)
			ExpectFunction((typeof(FormatStringPropValue))).toBe("function")
			ExpectFunction(FormatStringPropValue(false).data).toBeNil()
		end)
		DescribeFunction("with formatters", function()
			-- upvalues: ItFunction (upval), Tbl1 (upval), SduiPropUtilitiesModule (upval), ExpectFunction (upval), DataStatus (upval), FnResult (upval), FnResult2 (upval)
			for _, value in { "literal", "binding_path" } do
				ItFunction(`SHOULD attribute a {value} formatter failure to its owning node`, function()
					-- upvalues: Tbl1 (upval), SduiPropUtilitiesModule (upval), value (copy), ExpectFunction (upval), DataStatus (upval), FnResult (upval)
					local Copy = table.clone(Tbl1)
					Copy.errorContext = {
						fullName = "Home.Feed.Title",
						rctPath = "Feed.Title",
						templateId = "title-template"
					}
					local t = {}
					local config = { value = "invalid" }
					ExpectFunction(SduiPropUtilitiesModule.generateFormatStringPropValue({
						str = "{v}",
						args = {
							v = {
								kind = {
									type = value,
									value = if value == "literal" then "invalid" else "value"
								},
								formatter = { type = "TYPE_NUMBER_LOCALIZE" }
							}
						}
					}, function()
						-- upvalues: t (copy)
						return t
					end, Copy, function()
						-- upvalues: config (copy)
						return config
					end)(false).status).toBe(DataStatus.Failed)
					ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
					local CallEntry = FnResult.mock.calls[1][2]
					
					for _, value1 in { "fullName", "rctPath", "templateId" } do
						ExpectFunction(CallEntry[value1]).toBe(Copy.errorContext[value1])
					end
				end)
			end
			ItFunction("SHOULD apply numberLocalize for thousands grouping", function()
				-- upvalues: SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), FnResult2 (upval)
				local t = {}
				local t1 = {}
				local FormatStringPropValue = SduiPropUtilitiesModule.generateFormatStringPropValue({
					str = "{count} total",
					args = {
						count = {
							kind = { type = "literal", value = 1234567 },
							formatter = { type = "TYPE_NUMBER_LOCALIZE" }
						}
					}
				}, function()
					-- upvalues: t (copy)
					return t
				end, Tbl1, function()
					-- upvalues: t1 (copy)
					return t1
				end)
				ExpectFunction((typeof(FormatStringPropValue))).toBe("function")
				ExpectFunction((typeof(FormatStringPropValue(false).data))).toBe("string")
				ExpectFunction(FnResult2).toHaveBeenCalledWith(1234567, ExpectFunction.any("string"))
			end)
			ItFunction("SHOULD fail for type mismatches and invalid configs", function()
				-- upvalues: FnResult (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), DataStatus (upval)
				for _, value in {
					{
						label = "number formatter on string",
						args = {
							v = {
								kind = { type = "literal", value = "str" },
								formatter = { type = "TYPE_NUMBER_ABBREVIATE" }
							}
						}
					},
					{
						label = "date formatter on string",
						args = {
							v = {
								kind = { type = "literal", value = "str" },
								formatter = {
									type = "TYPE_DATE_FORMAT",
									config = { type = "date_config", value = { pattern = "ll" } }
								}
							}
						}
					},
					{
						label = "TYPE_INVALID",
						args = {
							v = {
								kind = { type = "literal", value = 42 },
								formatter = { type = "TYPE_INVALID" }
							}
						}
					},
					{
						label = "no type set",
						args = {
							v = { kind = { type = "literal", value = 42 }, formatter = {} }
						}
					},
					{
						label = "unknown type",
						args = {
							v = {
								kind = { type = "literal", value = 42 },
								formatter = { type = "UNKNOWN_TYPE" }
							}
						}
					}
				} do
					FnResult:mockClear()
					local t = {}
					local t1 = {}
					local FormatStringPropValue = SduiPropUtilitiesModule.generateFormatStringPropValue({ str = "{v}", args = value.args }, function()
						-- upvalues: t (copy)
						return t
					end, Tbl1, function()
						-- upvalues: t1 (copy)
						return t1
					end)
					ExpectFunction((typeof(FormatStringPropValue))).toBe("function")
					ExpectFunction(FormatStringPropValue(false).status).toBe(DataStatus.Failed)
					ExpectFunction(FnResult).toHaveBeenCalled()
				end
			end)
		end)
	end)
	DescribeFunction("evaluateCondition", function()
		-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ItFunction (upval), ExpectFunction (upval), DescribeFunction (upval), JoinFunction (upval)
		local function createComparison(p5, Lhs, p6)
			-- upvalues: SduiMockUtilitiesModule (upval)
			return {
				condition = SduiMockUtilitiesModule.createMockComparisonConditionOption(p5, "lhs", p6, nil).condition,
				inputData = function()
					-- upvalues: Lhs (copy)
					return { lhs = Lhs }
				end
			}
		end
		
		local function _(p5, Lhs, p6)
			-- upvalues: createComparison (copy), SduiPropUtilitiesModule (upval), Tbl1 (upval)
			local Comparison = createComparison(p5, Lhs, p6)
			
			return (SduiPropUtilitiesModule.evaluateCondition(false, Comparison.condition, function()
				return {}
			end, Tbl1, Comparison.inputData))
		end
		
		local function checkIsNullForInputData(p5, p6, p7)
			-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
			return SduiPropUtilitiesModule.evaluateCondition(false, (if p7 == "is_null" then SduiMockUtilitiesModule.createMockIsNullConditionOption(p5, nil) else SduiMockUtilitiesModule.createMockIsNotNullConditionOption(p5, nil)).condition, function()
				return {}
			end, Tbl1, function()
				-- upvalues: p5 (copy), p6 (copy)
				return { [p5] = p6 }
			end)
		end
		
		ItFunction("SHOULD return correct result for comparisons with 2 numbers", function()
			-- upvalues: ExpectFunction (upval), createComparison (copy), SduiPropUtilitiesModule (upval), Tbl1 (upval)
			local OPLT = createComparison("OP_LT", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLT.condition, function()
				return {}
			end, Tbl1, OPLT.inputData))).toBe(true)
			local OPLT1 = createComparison("OP_LT", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLT1.condition, function()
				return {}
			end, Tbl1, OPLT1.inputData))).toBe(false)
			local OPLT2 = createComparison("OP_LT", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLT2.condition, function()
				return {}
			end, Tbl1, OPLT2.inputData))).toBe(false)
			local OPLT3 = createComparison("OP_LT", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLT3.condition, function()
				return {}
			end, Tbl1, OPLT3.inputData))).toBe(false)
			local OPLT4 = createComparison("OP_LT", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLT4.condition, function()
				return {}
			end, Tbl1, OPLT4.inputData))).toBe(true)
			local OPLTE = createComparison("OP_LTE", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLTE.condition, function()
				return {}
			end, Tbl1, OPLTE.inputData))).toBe(true)
			local OPLTE1 = createComparison("OP_LTE", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLTE1.condition, function()
				return {}
			end, Tbl1, OPLTE1.inputData))).toBe(false)
			local OPLTE2 = createComparison("OP_LTE", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLTE2.condition, function()
				return {}
			end, Tbl1, OPLTE2.inputData))).toBe(true)
			local OPLTE3 = createComparison("OP_LTE", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLTE3.condition, function()
				return {}
			end, Tbl1, OPLTE3.inputData))).toBe(false)
			local OPLTE4 = createComparison("OP_LTE", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPLTE4.condition, function()
				return {}
			end, Tbl1, OPLTE4.inputData))).toBe(true)
			local OPGT = createComparison("OP_GT", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGT.condition, function()
				return {}
			end, Tbl1, OPGT.inputData))).toBe(false)
			local OPGT1 = createComparison("OP_GT", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGT1.condition, function()
				return {}
			end, Tbl1, OPGT1.inputData))).toBe(true)
			local OPGT2 = createComparison("OP_GT", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGT2.condition, function()
				return {}
			end, Tbl1, OPGT2.inputData))).toBe(false)
			local OPGT3 = createComparison("OP_GT", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGT3.condition, function()
				return {}
			end, Tbl1, OPGT3.inputData))).toBe(true)
			local OPGT4 = createComparison("OP_GT", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGT4.condition, function()
				return {}
			end, Tbl1, OPGT4.inputData))).toBe(false)
			local OPGTE = createComparison("OP_GTE", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGTE.condition, function()
				return {}
			end, Tbl1, OPGTE.inputData))).toBe(false)
			local OPGTE1 = createComparison("OP_GTE", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGTE1.condition, function()
				return {}
			end, Tbl1, OPGTE1.inputData))).toBe(true)
			local OPGTE2 = createComparison("OP_GTE", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGTE2.condition, function()
				return {}
			end, Tbl1, OPGTE2.inputData))).toBe(true)
			local OPGTE3 = createComparison("OP_GTE", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGTE3.condition, function()
				return {}
			end, Tbl1, OPGTE3.inputData))).toBe(true)
			local OPGTE4 = createComparison("OP_GTE", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPGTE4.condition, function()
				return {}
			end, Tbl1, OPGTE4.inputData))).toBe(false)
			local OPE = createComparison("OP_E", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE.condition, function()
				return {}
			end, Tbl1, OPE.inputData))).toBe(false)
			local OPE1 = createComparison("OP_E", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE1.condition, function()
				return {}
			end, Tbl1, OPE1.inputData))).toBe(false)
			local OPE2 = createComparison("OP_E", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE2.condition, function()
				return {}
			end, Tbl1, OPE2.inputData))).toBe(true)
			local OPE3 = createComparison("OP_E", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE3.condition, function()
				return {}
			end, Tbl1, OPE3.inputData))).toBe(false)
			local OPE4 = createComparison("OP_E", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE4.condition, function()
				return {}
			end, Tbl1, OPE4.inputData))).toBe(false)
			local OPE5 = createComparison("OP_E", -10, -10)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPE5.condition, function()
				return {}
			end, Tbl1, OPE5.inputData))).toBe(true)
			local OPNE = createComparison("OP_NE", 5, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE.condition, function()
				return {}
			end, Tbl1, OPNE.inputData))).toBe(true)
			local OPNE1 = createComparison("OP_NE", 7, 5)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE1.condition, function()
				return {}
			end, Tbl1, OPNE1.inputData))).toBe(true)
			local OPNE2 = createComparison("OP_NE", 7, 7)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE2.condition, function()
				return {}
			end, Tbl1, OPNE2.inputData))).toBe(false)
			local OPNE3 = createComparison("OP_NE", 7, 0)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE3.condition, function()
				return {}
			end, Tbl1, OPNE3.inputData))).toBe(true)
			local OPNE4 = createComparison("OP_NE", -10, -1)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE4.condition, function()
				return {}
			end, Tbl1, OPNE4.inputData))).toBe(true)
			local OPNE5 = createComparison("OP_NE", -10, -10)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPNE5.condition, function()
				return {}
			end, Tbl1, OPNE5.inputData))).toBe(false)
		end)
		ItFunction("SHOULD error in numeric comparisons for strings that can not be converted to numbers", function()
			-- upvalues: createComparison (copy), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local Success, Result = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLT = createComparison("OP_LT", 5, "garbage")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLT.condition, function()
					return {}
				end, Tbl1, OPLT.inputData))
			end)
			ExpectFunction(Success).toBe(false)
			ExpectFunction((typeof(Result))).toBe("string")
			local Success1, Result1 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLT = createComparison("OP_LT", "garbage", 5)
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLT.condition, function()
					return {}
				end, Tbl1, OPLT.inputData))
			end)
			ExpectFunction(Success1).toBe(false)
			ExpectFunction((typeof(Result1))).toBe("string")
			local Success2, Result2 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLT = createComparison("OP_LT", "garbage", "trash")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLT.condition, function()
					return {}
				end, Tbl1, OPLT.inputData))
			end)
			ExpectFunction(Success2).toBe(false)
			ExpectFunction((typeof(Result2))).toBe("string")
			local Success3, Result3 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLTE = createComparison("OP_LTE", 5, "garbage")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLTE.condition, function()
					return {}
				end, Tbl1, OPLTE.inputData))
			end)
			ExpectFunction(Success3).toBe(false)
			ExpectFunction((typeof(Result3))).toBe("string")
			local Success4, Result4 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLTE = createComparison("OP_LTE", "garbage", 5)
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLTE.condition, function()
					return {}
				end, Tbl1, OPLTE.inputData))
			end)
			ExpectFunction(Success4).toBe(false)
			ExpectFunction((typeof(Result4))).toBe("string")
			local Success5, Result5 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPLTE = createComparison("OP_LTE", "garbage", "trash")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPLTE.condition, function()
					return {}
				end, Tbl1, OPLTE.inputData))
			end)
			ExpectFunction(Success5).toBe(false)
			ExpectFunction((typeof(Result5))).toBe("string")
			local Success6, Result6 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGT = createComparison("OP_GT", 5, "garbage")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGT.condition, function()
					return {}
				end, Tbl1, OPGT.inputData))
			end)
			ExpectFunction(Success6).toBe(false)
			ExpectFunction((typeof(Result6))).toBe("string")
			local Success7, Result7 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGT = createComparison("OP_GT", "garbage", 5)
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGT.condition, function()
					return {}
				end, Tbl1, OPGT.inputData))
			end)
			ExpectFunction(Success7).toBe(false)
			ExpectFunction((typeof(Result7))).toBe("string")
			local Success8, Result8 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGT = createComparison("OP_GT", "garbage", "trash")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGT.condition, function()
					return {}
				end, Tbl1, OPGT.inputData))
			end)
			ExpectFunction(Success8).toBe(false)
			ExpectFunction((typeof(Result8))).toBe("string")
			local Success9, Result9 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGTE = createComparison("OP_GTE", 5, "garbage")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGTE.condition, function()
					return {}
				end, Tbl1, OPGTE.inputData))
			end)
			ExpectFunction(Success9).toBe(false)
			ExpectFunction((typeof(Result9))).toBe("string")
			local Success10, Result10 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGTE = createComparison("OP_GTE", "garbage", 5)
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGTE.condition, function()
					return {}
				end, Tbl1, OPGTE.inputData))
			end)
			ExpectFunction(Success10).toBe(false)
			ExpectFunction((typeof(Result10))).toBe("string")
			local Success11, Result11 = pcall(function()
				-- upvalues: createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPGTE = createComparison("OP_GTE", "garbage", "trash")
				
				return (SduiPropUtilitiesModule.evaluateCondition(false, OPGTE.condition, function()
					return {}
				end, Tbl1, OPGTE.inputData))
			end)
			ExpectFunction(Success11).toBe(false)
			ExpectFunction((typeof(Result11))).toBe("string")
		end)
		ItFunction("SHOULD error for unknown operator in comparisons", function()
			-- upvalues: ExpectFunction (upval), createComparison (copy), SduiPropUtilitiesModule (upval), Tbl1 (upval)
			local Success, Result = pcall(function()
				-- upvalues: ExpectFunction (upval), createComparison (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local OPRANDOM = createComparison("OP_RANDOM", 5, 7)
				
				return ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, OPRANDOM.condition, function()
					return {}
				end, Tbl1, OPRANDOM.inputData))).toBe(nil)
			end)
			ExpectFunction(Success).toBe(false)
			ExpectFunction((typeof(Result))).toBe("string")
		end)
		ItFunction("SHOULD return correct result for is_null in inputData", function()
			-- upvalues: ExpectFunction (upval), checkIsNullForInputData (copy)
			ExpectFunction((checkIsNullForInputData("test", 5, "is_null"))).toBe(false)
			ExpectFunction((checkIsNullForInputData("test2", nil, "is_null"))).toBe(true)
		end)
		DescribeFunction("contains condition", function()
			-- upvalues: JoinFunction (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ItFunction (upval), ExpectFunction (upval)
			local function evaluateContains(Collection, p5, p6, p7)
				-- upvalues: JoinFunction (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				local JoinResult = JoinFunction(p7 or {}, { collection = Collection })
				
				return SduiPropUtilitiesModule.evaluateCondition(false, SduiMockUtilitiesModule.createMockContainsConditionOption("collection", p5, p6, nil).condition, function()
					return {}
				end, Tbl1, function()
					-- upvalues: JoinResult (copy)
					return JoinResult
				end)
			end
			
			ItFunction("SHOULD find a map key even when its value is false", function()
				-- upvalues: ExpectFunction (upval), evaluateContains (copy)
				ExpectFunction((evaluateContains({ FaeUpsell = false }, "string_value", "FaeUpsell"))).toBe(true)
			end)
		end)
		DescribeFunction("and_condition", function()
			-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ItFunction (upval), ExpectFunction (upval)
			local function _(p5)
				-- upvalues: SduiMockUtilitiesModule (upval)
				return SduiMockUtilitiesModule.createMockAndConditionOption(p5, nil)
			end
			
			local function evaluateAndCondition(p5, p6)
				-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval)
				return SduiPropUtilitiesModule.evaluateCondition(false, SduiMockUtilitiesModule.createMockAndConditionOption(p5, nil).condition, function()
					return {}
				end, Tbl1, function()
					-- upvalues: p6 (copy)
					return p6
				end)
			end
			
			ItFunction("SHOULD return nil when any condition has nil data (short-circuits)", function()
				-- upvalues: SduiMockUtilitiesModule (upval), evaluateAndCondition (copy), ExpectFunction (upval)
				ExpectFunction((evaluateAndCondition({
					SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_GT", "missing", 5, nil).condition,
					SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_LT", "value", 20, nil).condition
				}, { value = 10 }))).toBe(nil)
			end)
		end)
		DescribeFunction("nested conditions", function()
			-- upvalues: ItFunction (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			ItFunction("SHOULD evaluate nested and_condition within or_condition", function()
				-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
				ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, SduiMockUtilitiesModule.createMockOrConditionOption({
					SduiMockUtilitiesModule.createMockAndConditionOption({
						SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_GT", "a", 3, nil).condition,
						SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_LT", "b", 15, nil).condition
					}, nil).condition,
					SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "a", 0, nil).condition
				}, nil).condition, function()
					return {}
				end, Tbl1, function()
					return { a = 5, b = 10 }
				end))).toBe(true)
			end)
		end)
	end)
	DescribeFunction("selectConditionalOption", function()
		-- upvalues: ItFunction (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
		ItFunction("SHOULD return the first matching option", function()
			-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local config = { status = "active" }
			local t = {}
			local SelectConditionalOptionResult = SduiPropUtilitiesModule.selectConditionalOption(false, {
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "status", "active", SduiMockUtilitiesModule.createLiteralKind("Active User")),
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "status", "inactive", SduiMockUtilitiesModule.createLiteralKind("Inactive User"))
			}, function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, function()
				-- upvalues: config (copy)
				return config
			end)
			ExpectFunction(SelectConditionalOptionResult).toBeDefined()
			ExpectFunction(SelectConditionalOptionResult.kind.value).toBe("Active User")
		end)
	end)
	DescribeFunction("generateConditionalPropValue", function()
		-- upvalues: PropResultCategory (upval), ItFunction (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), FnResult (upval), Callback2 (upval), DataStatus (upval), Tbl (upval), Callback1 (upval), SignalsModule (upval)
		local function simplePropBuilder(p5, p6)
			-- upvalues: PropResultCategory (upval)
			if p5 == "literal" then
				return p6, PropResultCategory.Literal
			else
				return nil, PropResultCategory.Failed
			end
		end
		
		ItFunction("SHOULD return computed with data from matching condition", function()
			-- upvalues: SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), simplePropBuilder (copy), ExpectFunction (upval)
			local t = {}
			local config = { theme = "dark" }
			local ConditionalPropValue = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", SduiMockUtilitiesModule.createLiteralKind("Dark Mode")),
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "light", SduiMockUtilitiesModule.createLiteralKind("Light Mode"))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config (copy)
				return config
			end, simplePropBuilder)
			ExpectFunction((typeof(ConditionalPropValue))).toBe("function")
			ExpectFunction(ConditionalPropValue(false).data).toBe("Dark Mode")
		end)
		ItFunction("SHOULD report error and return Failed status when propBuilder throws", function()
			-- upvalues: SduiMockUtilitiesModule (upval), PropResultCategory (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval), FnResult (upval)
			local t = {}
			local config = { trigger = "error" }
			local ConditionalPropValue = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "trigger", "error", SduiMockUtilitiesModule.createLiteralKind("value"))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config (copy)
				return config
			end, function()
				-- upvalues: PropResultCategory (upval)
				error("PropBuilder error!")
				
				return nil, PropResultCategory.Failed
			end)
			ExpectFunction((typeof(ConditionalPropValue))).toBe("function")
			local ConditionalPropValueResult = ConditionalPropValue(false)
			ExpectFunction(ConditionalPropValueResult.data).toBeNil()
			ExpectFunction(ConditionalPropValueResult.status).toBe("Failed")
			ExpectFunction(FnResult).toHaveBeenCalled()
		end)
		
		local function _(p5)
			-- upvalues: SduiMockUtilitiesModule (upval)
			return SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", p5)
			})
		end
		
		ItFunction("SHOULD give the literal and the condition's own status when the chosen option is a literal", function()
			-- upvalues: SduiPropUtilitiesModule (upval), SduiMockUtilitiesModule (upval), Tbl1 (upval), simplePropBuilder (copy), ExpectFunction (upval)
			local t = {}
			local config = { theme = "dark" }
			local v1 = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", (SduiMockUtilitiesModule.createLiteralKind("Dark Mode")))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config (copy)
				return config
			end, simplePropBuilder)(false)
			ExpectFunction(v1.data).toBe("Dark Mode")
			ExpectFunction(v1.status).toBeNil()
		end)
		ItFunction("SHOULD give nil data and the status when the condition's data is not Ready", function()
			-- upvalues: SduiPropUtilitiesModule (upval), SduiMockUtilitiesModule (upval), Tbl1 (upval), simplePropBuilder (copy), Callback2 (upval), DataStatus (upval), Tbl (upval), Callback1 (upval), ExpectFunction (upval)
			local config = { badge = { contentType = "badge", id = "123" } }
			local t = {}
			
			Callback2 = function()
				-- upvalues: DataStatus (upval)
				return "Test Badge", DataStatus.NotReady
			end
			
			local v1 = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "badge.name", "Test Badge", SduiMockUtilitiesModule.createLiteralKind("Matched"))
			}), function()
				-- upvalues: config (copy)
				return config
			end, Tbl1, nil, function()
				-- upvalues: t (copy)
				return t
			end, simplePropBuilder)(false)
			table.clear(Tbl)
			Callback2 = nil
			Callback1 = nil
			ExpectFunction(v1.data).toBeNil()
			ExpectFunction(v1.status).toBe(DataStatus.NotReady)
		end)
		ItFunction("SHOULD give nil data and nil status when no option matches", function()
			-- upvalues: SduiPropUtilitiesModule (upval), SduiMockUtilitiesModule (upval), Tbl1 (upval), simplePropBuilder (copy), ExpectFunction (upval), FnResult (upval)
			local t = {}
			local config = { theme = "light" }
			local v1 = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", (SduiMockUtilitiesModule.createLiteralKind("Dark Mode")))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config (copy)
				return config
			end, simplePropBuilder)(false)
			ExpectFunction(v1.data).toBeNil()
			ExpectFunction(v1.status).toBeNil()
			ExpectFunction(FnResult).never.toHaveBeenCalled()
		end)
		ItFunction("SHOULD give the chosen nested config and only the condition's status", function()
			-- upvalues: PropResultCategory (upval), SduiPropUtilitiesModule (upval), SduiMockUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local config = { componentType = "Nested", props = {} }
			local Count = 0
			local t = {}
			local config1 = { theme = "dark" }
			local ConditionalPropValue = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", (SduiMockUtilitiesModule.createLiteralKind("Dark Mode")))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config1 (copy)
				return config1
			end, function()
				-- upvalues: Count (ref), config (copy), PropResultCategory (upval)
				Count += 1
				
				return config, PropResultCategory.Literal
			end, nil, true)
			local ConditionalPropValueResult = ConditionalPropValue(false)
			ExpectFunction(ConditionalPropValueResult.data).toBe(config)
			ExpectFunction(ConditionalPropValueResult.status).toBeNil()
			ExpectFunction(ConditionalPropValueResult.isNestedComponentConfig).toBe(true)
			ExpectFunction(ConditionalPropValue(false).data).toBe(config)
			ExpectFunction(Count).toBe(1)
		end)
		ItFunction("SHOULD unwrap PropSignal result category and extract data and status", function()
			-- upvalues: SduiMockUtilitiesModule (upval), SignalsModule (upval), DataStatus (upval), PropResultCategory (upval), SduiPropUtilitiesModule (upval), Tbl1 (upval), ExpectFunction (upval)
			local DarkModeValue = SignalsModule.createSignal("Dark Mode Value")
			local Signal = SignalsModule.createSignal(DataStatus.Ready)
			
			local function v175(p5)
				-- upvalues: DarkModeValue (copy), Signal (copy)
				return { data = DarkModeValue(p5), status = Signal(p5) }
			end
			
			local t = {}
			local config = { theme = "dark" }
			local ConditionalPropValue = SduiPropUtilitiesModule.generateConditionalPropValue(SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", SduiMockUtilitiesModule.createLiteralKind("Dark Mode")),
				SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "light", SduiMockUtilitiesModule.createLiteralKind("Light Mode"))
			}), function()
				-- upvalues: t (copy)
				return t
			end, Tbl1, nil, function()
				-- upvalues: config (copy)
				return config
			end, function(p5, _)
				-- upvalues: v175 (copy), PropResultCategory (upval)
				if p5 == "literal" then
					return v175, PropResultCategory.PropSignal
				else
					return nil, PropResultCategory.Failed
				end
			end)
			ExpectFunction((typeof(ConditionalPropValue))).toBe("function")
			ExpectFunction(ConditionalPropValue(false).data).toBe("Dark Mode Value")
		end)
	end)
	DescribeFunction("resolveHydrationBinding", function()
		-- upvalues: SduiPropUtilitiesModule (upval), BeforeEachFunction (upval), Tbl (upval), Callback2 (upval), Callback1 (upval), ItFunction (upval), ExpectFunction (upval)
		local ResolveHydrationBindingFunction = SduiPropUtilitiesModule.resolveHydrationBinding
		BeforeEachFunction(function()
			-- upvalues: Tbl (upval), Callback2 (upval), Callback1 (upval)
			table.clear(Tbl)
			Callback2 = nil
			Callback1 = nil
		end)
		ItFunction("SHOULD resolve value from hydration data when data is available", function()
			-- upvalues: Callback2 (upval), ResolveHydrationBindingFunction (copy), ExpectFunction (upval), Tbl (upval)
			Callback2 = function(_, _, _, _, _)
				return "Test Badge Name", "Ready"
			end
			
			local list = { "badge", "displayName" }
			local ResolveHydrationBindingResult, ResolveHydrationBindingResult2 = ResolveHydrationBindingFunction(list, { badge = { contentType = "badge", id = "12345" } }, false)
			ExpectFunction(ResolveHydrationBindingResult).toBe("Test Badge Name")
			ExpectFunction(ResolveHydrationBindingResult2).toBe("Ready")
			ExpectFunction(#Tbl).toBe(1)
			local Entry = Tbl[1]
			ExpectFunction(Entry[1]).toBe("badge")
			ExpectFunction(Entry[2]).toBe(list)
			ExpectFunction(Entry[3]).toBe("12345")
			ExpectFunction(Entry[4]).toBe(false)
		end)
		ItFunction("SHOULD error when binding source not found for hydration data", function()
			-- upvalues: ExpectFunction (upval), ResolveHydrationBindingFunction (copy)
			local list = { "universe", "field" }
			local config = { badge = { contentType = "badge", id = "12345" } }
			ExpectFunction(function()
				-- upvalues: ResolveHydrationBindingFunction (upval), list (copy), config (copy)
				ResolveHydrationBindingFunction(list, config, false)
			end).toThrow("Could not find data bindingSource for key universe, bindingPath: universe.field")
		end)
		ItFunction("SHOULD return nil with no error when the entry is a skipped content type", function()
			-- upvalues: ResolveHydrationBindingFunction (copy), ExpectFunction (upval)
			local ResolveHydrationBindingResult, ResolveHydrationBindingResult2 = ResolveHydrationBindingFunction({ "userProfile", "field" }, {
				userProfile = { contentType = "userProfile", id = "", skipped = true }
			}, false)
			ExpectFunction(ResolveHydrationBindingResult).toBeNil()
			ExpectFunction(ResolveHydrationBindingResult2).toBeNil()
		end)
		ItFunction("SHOULD pass fetchIfMissing from hydration entry to getFieldValue", function()
			-- upvalues: Callback2 (upval), ResolveHydrationBindingFunction (copy), ExpectFunction (upval), Tbl (upval)
			Callback2 = function(_, _, _, _, _)
				return "resolved", "Ready"
			end
			
			ResolveHydrationBindingFunction({ "playability", "isPlayable" }, {
				playability = {
					contentType = "playability",
					id = "123",
					fetchIfMissing = true
				}
			}, false, nil)
			ExpectFunction(#Tbl).toBe(1)
			ExpectFunction(Tbl[1][5]).toBe(true)
		end)
	end)
	DescribeFunction("resolveTemplate", function()
		-- upvalues: ItFunction (upval), SduiMockUtilitiesModule (upval), Jest (upval), SduiPropUtilitiesModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD return inline_component when provided (authoritative)", function()
			-- upvalues: SduiMockUtilitiesModule (upval), Jest (upval), SduiPropUtilitiesModule (upval), ExpectFunction (upval)
			local INLINE = SduiMockUtilitiesModule.createMockInlineComponent("INLINE")
			local FnResult = Jest.fn()
			ExpectFunction((SduiPropUtilitiesModule.resolveTemplate("SOME_RC", INLINE, { getTemplateForRobloxComponent = FnResult }))).toBe(INLINE)
			ExpectFunction(FnResult).never.toHaveBeenCalled()
		end)
		ItFunction("SHOULD throw when neither inline_component nor roblox_component is provided", function()
			-- upvalues: Jest (upval), ExpectFunction (upval), SduiPropUtilitiesModule (upval)
			local config = { getTemplateForRobloxComponent = Jest.fn() }
			ExpectFunction(function()
				-- upvalues: SduiPropUtilitiesModule (upval), config (copy)
				SduiPropUtilitiesModule.resolveTemplate(nil, nil, config)
			end).toThrow("Missing roblox_component")
		end)
	end)
	DescribeFunction("clientPageScope binding resolution", function()
		-- upvalues: BeforeEachFunction (upval), t (upval), ItFunction (upval), getOrCreatePageScopeSignal (upval), SduiPropUtilitiesModule (upval), Copy (upval), ExpectFunction (upval)
		BeforeEachFunction(function()
			-- upvalues: t (upval)
			if t.test_page_123 then
				for _, value in t.test_page_123 do
					value.set(nil)
				end
				t.test_page_123 = nil
			end
		end)
		ItFunction("SHOULD resolve clientPageScope.* binding path with propParser from page scope store", function()
			-- upvalues: getOrCreatePageScopeSignal (upval), SduiPropUtilitiesModule (upval), Copy (upval), ExpectFunction (upval)
			getOrCreatePageScopeSignal("test_page_123", "referralSource").set("deep_link_share")
			local t = {}
			local t1 = {}
			ExpectFunction((SduiPropUtilitiesModule.resolveBindingPathValue(false, { "clientPageScope", "referralSource" }, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, function(Text: string): string
				return string.upper(Text)
			end, nil, Copy))).toBe("DEEP_LINK_SHARE")
		end)
	end)
	DescribeFunction("evaluateCondition with clientPageScope.* field", function()
		-- upvalues: BeforeEachFunction (upval), t (upval), ItFunction (upval), getOrCreatePageScopeSignal (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Copy (upval), ExpectFunction (upval)
		BeforeEachFunction(function()
			-- upvalues: t (upval)
			if t.test_page_123 then
				for _, value in t.test_page_123 do
					value.set(nil)
				end
				t.test_page_123 = nil
			end
		end)
		ItFunction("SHOULD evaluate comparison condition against a clientPageScope.* field", function()
			-- upvalues: getOrCreatePageScopeSignal (upval), SduiMockUtilitiesModule (upval), SduiPropUtilitiesModule (upval), Copy (upval), ExpectFunction (upval)
			getOrCreatePageScopeSignal("test_page_123", "itemCount").set(5)
			local t = {}
			
			local function v193()
				-- upvalues: t (copy)
				return t
			end
			
			local t1 = {}
			
			local function v195()
				-- upvalues: t1 (copy)
				return t1
			end
			
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_GT", "clientPageScope.itemCount", 3, nil).condition, v193, Copy, v195))).toBe(true)
			ExpectFunction((SduiPropUtilitiesModule.evaluateCondition(false, SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_GT", "clientPageScope.itemCount", 10, nil).condition, v193, Copy, v195))).toBe(false)
		end)
	end)
end)