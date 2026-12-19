local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local CryoModule = require(Parent.Cryo)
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
local SduiListEntryRendererModule = require(script.Parent.SduiListEntryRenderer)

local function _(p1)
	return function(_)
		-- upvalues: p1 (copy)
		return p1
	end
end

local _ = function()
	-- upvalues: Jest (copy)
	return {
		appPage = "TestPage",
		debugName = "TestRenderer",
		getTemplateForRobloxComponent = Jest.fn(),
		getPropBuilder = Jest.fn(),
		resolveLocalizedLiteral = Jest.fn()
	}
end

local _ = function()
	return {
		name = "TestRenderer",
		componentType = nil,
		parserName = nil,
		appPage = "TestPage"
	}
end

local function makeEntry(p1)
	return {
		item = p1.item or {},
		identifier = p1.identifier,
		sourceMode = p1.sourceMode or "literal",
		inputs = p1.inputs,
		template = p1.template,
		isInline = p1.isInline or false
	}
end

DescribeFunction("SduiListEntryRenderer", function()
	-- upvalues: BeforeEachFunction (copy), FnResult (copy), FnResult1 (copy), AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), SduiListEntryRendererModule (copy), makeEntry (copy), ExpectFunction (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult (upval), FnResult1 (upval)
		FnResult.mockReset()
		FnResult1.mockReset()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("createInputSlicer", function()
		-- upvalues: ItFunction (upval), SduiListEntryRendererModule (upval), Jest (upval), makeEntry (upval), ExpectFunction (upval)
		ItFunction("SHOULD merge parent scope with row fields for data + inline", function()
			-- upvalues: SduiListEntryRendererModule (upval), Jest (upval), makeEntry (upval), ExpectFunction (upval)
			local config = { parent_key = "parent" }
			local t = {}
			local v1 = SduiListEntryRendererModule.createInputSlicer(function(_)
				-- upvalues: config (copy)
				return config
			end, function(_)
				-- upvalues: t (copy)
				return t
			end, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			})(makeEntry({ sourceMode = "data", item = { row_key = "row" } }), true)(false)
			ExpectFunction(v1.parent_key).toBe("parent")
			ExpectFunction(v1.row_key).toBe("row")
		end)
		ItFunction("SHOULD unwrap FeedEntry input_data.kind.value for data + non-inline", function()
			-- upvalues: SduiListEntryRendererModule (upval), Jest (upval), makeEntry (upval), ExpectFunction (upval)
			local t = {}
			local t1 = {}
			ExpectFunction((SduiListEntryRendererModule.createInputSlicer(function(_)
				-- upvalues: t (copy)
				return t
			end, function(_)
				-- upvalues: t1 (copy)
				return t1
			end, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			})(makeEntry({
				sourceMode = "data",
				item = {
					roblox_component = "UserTile",
					input_data = {
						kind = {
							type = "user_summary",
							value = { user_id = "42", is_vip = true }
						}
					}
				}
			}), false)(false))).toEqual({ user_id = "42", is_vip = true })
		end)
		ItFunction("SHOULD compile an entry's inputs once and resolve a format input with no closure per evaluation", function()
			-- upvalues: SduiListEntryRendererModule (upval), Jest (upval), makeEntry (upval), ExpectFunction (upval)
			local SduiPropUtilitiesModule = require(script.Parent.SduiPropUtilities)
			local CompiledInputsModule = require(script.Parent.compiledInputs)
			local GenerateFormatStringPropValueFunction = SduiPropUtilitiesModule.generateFormatStringPropValue
			local CompileFunction = CompiledInputsModule.compile
			local Count = 0
			local Count1 = 0
			
			function SduiPropUtilitiesModule.generateFormatStringPropValue(...)
				-- upvalues: Count (ref), GenerateFormatStringPropValueFunction (copy)
				Count += 1
				
				return GenerateFormatStringPropValueFunction(...)
			end
			
			function CompiledInputsModule.compile(...)
				-- upvalues: Count1 (ref), CompileFunction (copy)
				Count1 += 1
				
				return CompileFunction(...)
			end
			
			local t = {}
			local t1 = {}
			local Callback = SduiListEntryRendererModule.createInputSlicer(function(_)
				-- upvalues: t (copy)
				return t
			end, function(_)
				-- upvalues: t1 (copy)
				return t1
			end, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			})(makeEntry({
				inputs = {
					label = {
						kind = {
							type = "format",
							value = {
								str = "{count} items",
								args = { count = { kind = { type = "literal", value = 3 } } }
							}
						}
					}
				}
			}), false)
			SduiPropUtilitiesModule.generateFormatStringPropValue = GenerateFormatStringPropValueFunction
			CompiledInputsModule.compile = CompileFunction
			ExpectFunction({
				[1] = Callback(false).label,
				[2] = Callback(false).label,
				[3] = Callback(false).label
			}).toEqual({ "3 items", "3 items", "3 items" })
			ExpectFunction(Count1).toBe(1)
			ExpectFunction(Count).toBe(0)
		end)
	end)
	DescribeFunction("buildEntryConfigs", function()
		-- upvalues: FnResult (upval), ItFunction (upval), makeEntry (upval), SduiListEntryRendererModule (upval), Jest (upval), ExpectFunction (upval), FnResult1 (upval), DescribeFunction (upval)
		local function _()
			-- upvalues: FnResult (upval)
			FnResult.mockImplementation(function(p1, _, _, _, _, _, p2)
				local P9 = p2 or {}
				P9._id = p1._id
				
				return P9
			end)
		end
		
		local function identitySlicer(_, _)
			local t = {}
			
			return function(_)
				-- upvalues: t (copy)
				return t
			end
		end
		
		ItFunction("SHOULD build one config per entry in input order", function()
			-- upvalues: FnResult (upval), makeEntry (upval), SduiListEntryRendererModule (upval), identitySlicer (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockImplementation(function(p1, _, _, _, _, _, p2)
				local P9 = p2 or {}
				P9._id = p1._id
				
				return P9
			end)
			local t = {}
			local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
				makeEntry({ identifier = "a", template = { _id = "a" } }),
				makeEntry({ identifier = "b", template = { _id = "b" } }),
				(makeEntry({ identifier = "c", template = { _id = "c" } }))
			}, identitySlicer, nil, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, function(_)
				-- upvalues: t (copy)
				return t
			end, false)
			ExpectFunction(#EntryConfigs).toBe(3)
			ExpectFunction(EntryConfigs[1]._id).toBe("a")
			ExpectFunction(EntryConfigs[2]._id).toBe("b")
			ExpectFunction(EntryConfigs[3]._id).toBe("c")
		end)
		ItFunction("SHOULD skip entries with nil template and report an error", function()
			-- upvalues: FnResult (upval), makeEntry (upval), SduiListEntryRendererModule (upval), identitySlicer (copy), Jest (upval), ExpectFunction (upval), FnResult1 (upval)
			FnResult.mockImplementation(function(p1, _, _, _, _, _, p2)
				local P9 = p2 or {}
				P9._id = p1._id
				
				return P9
			end)
			local t = {}
			local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
				makeEntry({ identifier = "a", template = { _id = "a" } }),
				makeEntry({ identifier = "orphan", template = nil }),
				(makeEntry({ identifier = "c", template = { _id = "c" } }))
			}, identitySlicer, nil, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, function(_)
				-- upvalues: t (copy)
				return t
			end, false)
			ExpectFunction(#EntryConfigs).toBe(2)
			ExpectFunction(EntryConfigs[1]._id).toBe("a")
			ExpectFunction(EntryConfigs[2]._id).toBe("c")
			ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		end)
		ItFunction("SHOULD filter configs whose componentFilterSignal is true", function()
			-- upvalues: FnResult (upval), makeEntry (upval), SduiListEntryRendererModule (upval), identitySlicer (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockImplementation(function(p1)
				return if p1._id == "hidden" then {
					_id = "hidden",
					componentFilterSignal = function()
						return { data = true }
					end
				} else { _id = p1._id }
			end)
			local t = {}
			local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
				makeEntry({ identifier = "a", template = { _id = "a" } }),
				makeEntry({ identifier = "b", template = { _id = "hidden" } }),
				(makeEntry({ identifier = "c", template = { _id = "c" } }))
			}, identitySlicer, nil, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, function(_)
				-- upvalues: t (copy)
				return t
			end, false)
			ExpectFunction(#EntryConfigs).toBe(2)
			ExpectFunction(EntryConfigs[1]._id).toBe("a")
			ExpectFunction(EntryConfigs[2]._id).toBe("c")
		end)
		ItFunction("SHOULD reuse existingConfigs by index and skip rebuild", function()
			-- upvalues: FnResult (upval), makeEntry (upval), SduiListEntryRendererModule (upval), identitySlicer (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockImplementation(function(p1, _, _, _, _, _, p2)
				local P9 = p2 or {}
				P9._id = p1._id
				
				return P9
			end)
			local t = {}
			local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
				makeEntry({ identifier = "a", template = { _id = "a" } }),
				makeEntry({ identifier = "b", template = { _id = "b" } }),
				(makeEntry({ identifier = "c", template = { _id = "c" } }))
			}, identitySlicer, { { _id = "cached_0" }, { _id = "cached_1" } }, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, function(_)
				-- upvalues: t (copy)
				return t
			end, false)
			ExpectFunction(EntryConfigs[1]._id).toBe("cached_0")
			ExpectFunction(EntryConfigs[2]._id).toBe("cached_1")
			ExpectFunction(EntryConfigs[3]._id).toBe("c")
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
		ItFunction("SHOULD thread parentDataBindingSources into buildConfigForComponent for inline entries only", function()
			-- upvalues: FnResult (upval), makeEntry (upval), SduiListEntryRendererModule (upval), identitySlicer (copy), Jest (upval), ExpectFunction (upval)
			FnResult.mockReturnValue({})
			local config = { some = "source" }
			
			local function v36(_)
				-- upvalues: config (copy)
				return config
			end
			
			local list = {
				makeEntry({
					identifier = "a",
					isInline = true,
					template = { _id = "a" }
				}),
				(makeEntry({
					identifier = "b",
					isInline = false,
					template = { _id = "b" }
				}))
			}
			SduiListEntryRendererModule.buildEntryConfigs(list, identitySlicer, nil, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, v36, false)
			ExpectFunction(FnResult).toHaveBeenNthCalledWith(1, list[1].template, ExpectFunction.any("function"), ExpectFunction.any("table"), nil, nil, v36, nil, nil, list[1].identifier)
			ExpectFunction(FnResult).toHaveBeenNthCalledWith(2, list[2].template, ExpectFunction.any("function"), ExpectFunction.any("table"), nil, nil, nil, nil, nil, list[2].identifier)
		end)
		DescribeFunction("deferItemBuild opt-in", function()
			-- upvalues: ItFunction (upval), FnResult (upval), Jest (upval), SduiListEntryRendererModule (upval), makeEntry (upval), identitySlicer (copy), ExpectFunction (upval), FnResult1 (upval)
			local function makeTemplateWithoutFilter(_id)
				return { _id = _id, kind = { value = { shared = {} } } }
			end
			
			ItFunction("SHOULD use saved parent context for an early deferred build failure", function()
				-- upvalues: FnResult (upval), Jest (upval), SduiListEntryRendererModule (upval), makeEntry (upval), makeTemplateWithoutFilter (copy), identitySlicer (upval), ExpectFunction (upval), FnResult1 (upval)
				local ErrorContext = {
					fullName = "Home.Feed",
					rctPath = "Feed",
					templateId = "feed-template"
				}
				FnResult.mockImplementation(function()
					error("invalid deferred template")
				end)
				local config = {
					appPage = "TestPage",
					debugName = "TestRenderer",
					getTemplateForRobloxComponent = Jest.fn(),
					getPropBuilder = Jest.fn(),
					resolveLocalizedLiteral = Jest.fn(),
					errorContext = ErrorContext
				}
				local CaptureErrorContextResult = SduiListEntryRendererModule.captureErrorContext(config)
				local t = {}
				local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
					(makeEntry({
						identifier = "item",
						template = makeTemplateWithoutFilter("item")
					}))
				}, identitySlicer, nil, config, CaptureErrorContextResult, nil, function(_)
					-- upvalues: t (copy)
					return t
				end, false, true)
				config.errorContext = { fullName = "Home.OtherNode" }
				ExpectFunction(EntryConfigs[1].componentType).toBeNil()
				ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
				ExpectFunction(FnResult1).toHaveBeenCalledWith("FailedToParseProp", {
					message = ExpectFunction.stringContaining("invalid deferred template"),
					name = CaptureErrorContextResult.name,
					componentType = CaptureErrorContextResult.componentType,
					parserName = CaptureErrorContextResult.parserName,
					fullName = ErrorContext.fullName,
					rctPath = ErrorContext.rctPath,
					templateId = ErrorContext.templateId
				}, CaptureErrorContextResult.appPage)
			end)
		end)
		ItFunction("SHOULD re-apply entryConfigExtrasFn fields onto reused (paginated) configs", function()
			-- upvalues: makeEntry (upval), SduiListEntryRendererModule (upval), Jest (upval), ExpectFunction (upval), FnResult (upval)
			local config = { _id = "cached_a" }
			
			local function StartRowGetter(): number
				return 17
			end
			
			local t = {}
			local EntryConfigs = SduiListEntryRendererModule.buildEntryConfigs({
				(makeEntry({ identifier = "a", template = { _id = "a" } }))
			}, function()
				local t = {}
				
				return function(_)
					-- upvalues: t (copy)
					return t
				end
			end, { config }, {
				appPage = "TestPage",
				debugName = "TestRenderer",
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = Jest.fn(),
				resolveLocalizedLiteral = Jest.fn()
			}, {
				name = "TestRenderer",
				componentType = nil,
				parserName = nil,
				appPage = "TestPage"
			}, nil, function(_)
				-- upvalues: t (copy)
				return t
			end, false, nil, function()
				-- upvalues: StartRowGetter (copy)
				return { startRowGetter = StartRowGetter }
			end)
			ExpectFunction(EntryConfigs[1]).toBe(config)
			ExpectFunction(EntryConfigs[1].startRowGetter).toBe(StartRowGetter)
			ExpectFunction(FnResult).never.toHaveBeenCalled()
		end)
	end)
end)