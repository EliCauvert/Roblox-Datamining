local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local AiOverviewModule = require(Components.AiOverview)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Content_1 = {}

local function create(p1)
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), CreateViewModelParentModule (copy), List (copy), Content_1 (copy), AiOverviewModule (copy), GetStoreModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local config = {
		compactHeight = 400,
		headerGap = 4,
		sectionGap = 10,
		titleComponent = Content_1,
		content = { content_1 = Content_1 }
	}
	local P0 = p1 or {}
	for _, value in P0 do
		config[value] = nil
	end
	return ViewModelParentModule.createChild(AiOverviewModule.definition, function()
		-- upvalues: config (copy)
		return config
	end)(), 360 - (GetStoreModule().getTokens(false).Size.Size_1000 + 10)
end

DescribeFunction("AiOverview ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), GetStoreModule (copy)
	ItFunction("SHOULD reserve the compact height and clip while the header and content are unmeasured", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create()
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(true)
		ExpectFunction(CreateResult.useCompactViewport(false)).toBe(true)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
		CreateResult.onHeaderHeight(30)
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(true)
	end)
	ItFunction("SHOULD not be compact when the content fits the clip", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create()
		CreateResult.onHeaderHeight(30)
		CreateResult.onContentHeight(CreateResult2)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(false)
		ExpectFunction(CreateResult.useCompactViewport(false)).toBe(false)
	end)
	ItFunction("SHOULD tolerate 1 px over the clip and be compact from 2 px over", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create()
		CreateResult.onHeaderHeight(30)
		CreateResult.onContentHeight(CreateResult2 + 1)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
		CreateResult.onContentHeight(CreateResult2 + 2)
		ExpectFunction(CreateResult.isCompact(false)).toBe(true)
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(true)
		ExpectFunction(CreateResult.targetViewportHeight(false)).toBe(CreateResult2)
	end)
	ItFunction("SHOULD never collapse back once expanded, and aim at the full content height", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2 = create()
		CreateResult.onHeaderHeight(30)
		CreateResult.onContentHeight(CreateResult2 + 100)
		CreateResult.onExpand()
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
		ExpectFunction(CreateResult.isExpanding(false)).toBe(true)
		ExpectFunction(CreateResult.targetViewportHeight(false)).toBe(CreateResult2 + 100)
		CreateResult.onExpansionComplete()
		ExpectFunction(CreateResult.isExpanding(false)).toBe(false)
		ExpectFunction(CreateResult.useCompactViewport(false)).toBe(false)
		CreateResult.onContentHeight(CreateResult2 + 200)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
	end)
	ItFunction("SHOULD never reserve, clip or measure without a compact height", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create({ "compactHeight" })
		ExpectFunction(CreateResult.compactHeight(false)).toBeNil()
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(false)
		ExpectFunction(CreateResult.useCompactViewport(false)).toBe(false)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
		ExpectFunction(CreateResult.targetViewportHeight(false)).toBe(0)
	end)
	ItFunction("SHOULD default the gaps to Foundation's Gap.Small and Gap.Large", function()
		-- upvalues: create (upval), GetStoreModule (upval), ExpectFunction (upval)
		local CreateResult = create({ "headerGap", "sectionGap" })
		local Tokens = GetStoreModule().getTokens(false)
		ExpectFunction(CreateResult.headerGap(false)).toBe(Tokens.Gap.Small)
		ExpectFunction(CreateResult.sectionGap(false)).toBe(Tokens.Gap.Large)
	end)
	ItFunction("SHOULD not wait for a header or body that is absent", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create({ "content" })
		ExpectFunction(CreateResult.shouldReserveCompactHeight(false)).toBe(false)
		ExpectFunction(CreateResult.isCompact(false)).toBe(false)
	end)
end)
DescribeFunction("AiOverview default focus", function()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), ChildNodeFunction (copy), SignalsModule (copy), Callback (copy), CreateTestDisplayStoreModule (copy), CreateViewModelParentModule (copy), List (copy), AiOverviewModule (copy), ItFunction (copy), ExpectFunction (copy)
	local t = {}
	
	local function _(Name)
		-- upvalues: GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), t (copy)
		GetSduiNodeDefinitionsModule().register(Name, function()
			-- upvalues: InputsMappingFunction (upval), Name (copy), t (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = Name,
						viewModel = function(p2)
							-- upvalues: t (upval), Name (upval)
							p2.defaultFocus({ self = true })
							local t = {}
							t[Name] = t
							
							return t
						end
					},
					renderedInputs = function()
						return {}
					end
				})
			}
		end)
	end
	
	local function nodeOf(p2, ComponentType)
		-- upvalues: ChildNodeFunction (upval), SignalsModule (upval)
		return ChildNodeFunction(p2, (SignalsModule.createSignal({
			config = {
				componentType = ComponentType,
				props = {},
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
	
	local Count = 0
	
	local function targetOf(List1, Entry)
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateViewModelParentModule (upval), List (upval), Count (ref), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), t (copy), nodeOf (copy), AiOverviewModule (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			rootKey = "app",
			defaultFocusRef = function() end
		})
		table.insert(List, ViewModelParentModule2)
		local t1 = {}
		Count += 1
		
		for i in List1 do
			local Text: string = `{i}{Count}`
			GetSduiNodeDefinitionsModule().register(Text, function()
				-- upvalues: InputsMappingFunction (upval), Text (copy), t (upval)
				return {
					mapping = InputsMappingFunction({
						component = {
							name = Text,
							viewModel = function(p2)
								-- upvalues: t (upval), Text (upval)
								p2.defaultFocus({ self = true })
								local t = {}
								t[Text] = t
								
								return t
							end
						},
						renderedInputs = function()
							return {}
						end
					})
				}
			end)
			t1[i] = nodeOf(ViewModelParentModule, `{i}{Count}`)
		end
		local config = {
			titleComponent = t1.Title,
			descriptionComponent = t1.Description,
			content = if t1.ContentA or t1.ContentB then {
				[if Entry then Entry[1] else "a"] = t1.ContentA,
				[if Entry then Entry[2] else "b"] = t1.ContentB
			} else nil,
			footer = if t1.Footer then { footer = t1.Footer } else nil
		}
		local v1 = ViewModelParentModule.createChild(AiOverviewModule.definition, function()
			-- upvalues: config (copy)
			return config
		end)()
		ViewModelParentModule.defaultFocus({
			target = function()
				-- upvalues: v1 (copy)
				return v1
			end
		})
		local t2 = {}
		
		for i1 in List1 do
			t2[i1] = t[`{i1}{Count}`]
		end
		return ViewModelParentModule.defaultFocusTarget(false), t2
	end
	
	ItFunction("SHOULD order list children by their index, so item 1 comes before item 10", function()
		-- upvalues: targetOf (copy), ExpectFunction (upval)
		local TargetOfResult, TargetOfResult2 = targetOf({ ContentA = true, ContentB = true }, { "content_10_X", "content_1_Y" })
		ExpectFunction(TargetOfResult).toBe(TargetOfResult2.ContentB)
	end)
	ItFunction("SHOULD hand default focus to the first slot present, in draw order: title, description, content, footer", function()
		-- upvalues: targetOf (copy), ExpectFunction (upval)
		local TargetOfResult, TargetOfResult2 = targetOf({
			Title = true,
			Description = true,
			ContentA = true,
			ContentB = true,
			Footer = true
		})
		ExpectFunction(TargetOfResult).toBe(TargetOfResult2.Title)
		local TargetOfResult1, TargetOfResult2_1 = targetOf({ Description = true, ContentA = true, Footer = true })
		ExpectFunction(TargetOfResult1).toBe(TargetOfResult2_1.Description)
		local TargetOfResult3, TargetOfResult2_2 = targetOf({ ContentA = true, ContentB = true, Footer = true })
		ExpectFunction(TargetOfResult3).toBe(TargetOfResult2_2.ContentA)
		local TargetOfResult4, TargetOfResult2_3 = targetOf({ Footer = true })
		ExpectFunction(TargetOfResult4).toBe(TargetOfResult2_3.Footer)
	end)
	ItFunction("SHOULD have no default focus target with no slots", function()
		-- upvalues: targetOf (copy), ExpectFunction (upval)
		ExpectFunction((targetOf({}))).toBeNil()
	end)
end)