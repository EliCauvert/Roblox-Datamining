local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local Tbl = {}
Jest.mock(SduiBuilder.splitDottedPath, function()
	-- upvalues: Jest (copy), SduiBuilder (copy), Tbl (copy)
	local RequireActualResult = Jest.requireActual(SduiBuilder.splitDottedPath)
	
	return function(Key)
		-- upvalues: Tbl (upval), RequireActualResult (copy)
		Tbl[Key] = (Tbl[Key] or 0) + 1
		
		return RequireActualResult(Key)
	end
end)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)
local CompiledInputsModule = require(SduiBuilder.PropBuilder.compiledInputs)
local SduiPoolEntryHelpersModule = require(SduiBuilder.PropBuilder.SduiPoolEntryHelpers)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function prop(Name, p1, Value)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = Value }
	}
end

local function template(Props)
	return {
		kind = {
			type = "Synthetic",
			value = {
				shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
				props = Props
			}
		}
	}
end

local _ = function(Value)
	return { kind = { type = "binding_path", value = Value } }
end

local TemplateResult = template({ label = prop("StringProp", "binding_path", "label") })

local function makeBuilderConfig(p1)
	-- upvalues: GetPropBuilderModule (copy), Jest (copy)
	return {
		appPage = "Home",
		debugName = "TestComponent",
		getPropBuilder = GetPropBuilderModule,
		getTemplateIdForRCT = function(p2): string
			return `{p2}-id`
		end,
		getTemplateForRobloxComponent = function(p2)
			-- upvalues: p1 (copy)
			return p1[p2]
		end,
		resolveLocalizedLiteral = Jest.fn()
	}
end

local _ = function(p1)
	-- upvalues: prop (copy)
	return (prop("LazyNestedComponentListProp", "component_list", p1))
end

local config = {
	source = { type = "binding_path", value = "games" },
	default_item = {
		roblox_component = "Tile",
		inputs = {
			label = { kind = { type = "binding_path", value = "title" } }
		}
	},
	item_overrides = {
		special = {
			inputs = {
				label = { kind = { type = "binding_path", value = "override" } }
			}
		}
	},
	pool_config = {
		pool_path = "pool.cells",
		entries = { cellA = { collection_item_size = "SMALL" } }
	}
}

local _ = function(p1, p2, p3)
	-- upvalues: SduiClientBindingBuilderModule (copy)
	local P13 = p3 or {}
	
	return SduiClientBindingBuilderModule.buildConfigForComponent(p1, function()
		-- upvalues: P13 (copy)
		return P13
	end, p2, nil, nil, nil, nil, "Feed")
end

DescribeFunction("a compiled component_list", function()
	-- upvalues: ItFunction (copy), template (copy), config (copy), prop (copy), makeBuilderConfig (copy), TemplateResult (copy), SduiClientBindingBuilderModule (copy), ExpectFunction (copy), Tbl (copy), Jest (copy), SduiPoolEntryHelpersModule (copy), CompiledInputsModule (copy), DescribeFunction (copy), SduiLoggerModule (copy), SduiBuilder (copy)
	ItFunction("SHOULD compile once per template, with its paths split, pool entries decoded and inputs compiled", function()
		-- upvalues: template (upval), config (upval), prop (upval), makeBuilderConfig (upval), TemplateResult (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local TemplateResult1 = template({
			items = prop("LazyNestedComponentListProp", "component_list", config)
		})
		local BuilderConfig = makeBuilderConfig({ Tile = TemplateResult })
		local t = {}
		local Feed = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, function()
			-- upvalues: t (copy)
			return t
		end, BuilderConfig, nil, nil, nil, nil, "Feed")
		local t1 = {}
		local Feed1 = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, function()
			-- upvalues: t1 (copy)
			return t1
		end, BuilderConfig, nil, nil, nil, nil, "Feed")
		local ComponentList = Feed.compiled.props.nested.items.componentList
		ExpectFunction(Feed1.compiled.props.nested.items.componentList).toBe(ComponentList)
		ExpectFunction(table.isfrozen(ComponentList)).toBe(true)
		ExpectFunction(ComponentList.sourceType).toBe("binding_path")
		ExpectFunction(ComponentList.bindingPathSegments).toEqual({ "games" })
		ExpectFunction(ComponentList.poolPathSegments).toEqual({ "pool", "cells" })
		ExpectFunction(ComponentList.poolEntryConfigs).toEqual({ cellA = { collectionItemSize = "SMALL" } })
		ExpectFunction(ComponentList.defaultInputs[1].key).toBe("label")
		ExpectFunction(ComponentList.overrideInputs.special[1].key).toBe("label")
		ExpectFunction(ComponentList.errorContext).toEqual({
			parserName = "LazyNestedComponentListProp",
			componentType = Feed.componentType
		})
	end)
	ItFunction("SHOULD split the source and pool paths once, not per list build", function()
		-- upvalues: template (upval), config (upval), prop (upval), makeBuilderConfig (upval), TemplateResult (upval), Tbl (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local TemplateResult1 = template({
			items = prop("LazyNestedComponentListProp", "component_list", config)
		})
		local BuilderConfig = makeBuilderConfig({ Tile = TemplateResult })
		local t = {}
		local config1 = {
			games = ({
				games = { { id = "1", title = "A" }, { id = "2", title = "B" } }
			}).games,
			_section = {
				cells = function()
					-- upvalues: t (copy)
					return t
				end
			}
		}
		table.clear(Tbl)
		
		for _ = 1, 3 do
			local Config1 = config1 or {}
			SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, function()
				-- upvalues: Config1 (copy)
				return Config1
			end, BuilderConfig, nil, nil, nil, nil, "Feed").propSignals.items(false)
		end
		ExpectFunction(Tbl.games).toBe(1)
		ExpectFunction(Tbl["pool.cells"]).toBe(1)
	end)
	ItFunction("SHOULD decode the pool entry configs once, and compile the declared inputs once", function()
		-- upvalues: template (upval), config (upval), prop (upval), makeBuilderConfig (upval), TemplateResult (upval), Jest (upval), SduiPoolEntryHelpersModule (upval), CompiledInputsModule (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local TemplateResult1 = template({
			items = prop("LazyNestedComponentListProp", "component_list", config)
		})
		local BuilderConfig = makeBuilderConfig({ Tile = TemplateResult })
		local config1 = {
			games = {
				{ id = "1", title = "A" },
				{ id = "special", title = "B" }
			}
		}
		local BuildPoolEntryConfigs = Jest.spyOn(SduiPoolEntryHelpersModule, "buildPoolEntryConfigs")
		local Compile = Jest.spyOn(CompiledInputsModule, "compile")
		local Config1 = config1 or {}
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, function()
			-- upvalues: Config1 (copy)
			return Config1
		end, BuilderConfig, nil, nil, nil, nil, "Feed")
		BuildPoolEntryConfigs.mockClear()
		Compile.mockClear()
		
		for _ = 1, 3 do
			local Config1_1 = config1 or {}
			ExpectFunction(#SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, function()
				-- upvalues: Config1_1 (copy)
				return Config1_1
			end, BuilderConfig, nil, nil, nil, nil, "Feed").propSignals.items(false).data).toBe(2)
		end
		ExpectFunction(BuildPoolEntryConfigs).toHaveBeenCalledTimes(0)
		ExpectFunction(Compile).toHaveBeenCalledTimes(0)
		BuildPoolEntryConfigs.mockRestore()
		Compile.mockRestore()
	end)
	DescribeFunction("error context", function()
		-- upvalues: template (upval), prop (upval), makeBuilderConfig (upval), ItFunction (upval), Jest (upval), SduiLoggerModule (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval), SduiBuilder (upval)
		local function missingTemplateFeed()
			-- upvalues: template (upval), prop (upval), makeBuilderConfig (upval)
			return template({
				carousel = prop("NestedComponentProp", "literal", { roblox_component = "Carousel" })
			}), (makeBuilderConfig({
				Carousel = template({
					items = prop("LazyNestedComponentListProp", "component_list", {
						source = {
							type = "literal",
							value = {
								items = { { roblox_component = "Missing", identifier = "a" } }
							}
						}
					})
				})
			}))
		end
		
		ItFunction("SHOULD report a list failure with the fields it always carried", function()
			-- upvalues: Jest (upval), SduiLoggerModule (upval), missingTemplateFeed (copy), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
			local MockImplementationResult = Jest.spyOn(SduiLoggerModule, "reportError").mockImplementation(function() end)
			local MissingTemplateFeedResult, MissingTemplateFeedResult2 = missingTemplateFeed()
			local t = {}
			local Carousel = SduiClientBindingBuilderModule.buildConfigForComponent(MissingTemplateFeedResult, function()
				-- upvalues: t (copy)
				return t
			end, MissingTemplateFeedResult2, nil, nil, nil, nil, "Feed").nestedComponentConfigs.carousel
			Carousel.currentParserName = "SomethingElse"
			Carousel.propSignals.items(false)
			ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
			ExpectFunction(MockImplementationResult).toHaveBeenCalledWith("FailedToParseProp", {
				message = "No template found for ComponentList item (identifier: a)",
				name = "TestComponent",
				parserName = "LazyNestedComponentListProp",
				fullName = "Home.Feed.Carousel",
				rctPath = "Feed.Carousel",
				templateId = "Carousel-id",
				componentType = Carousel.componentType
			}, "Home")
			MockImplementationResult.mockRestore()
		end)
		ItFunction("SHOULD allocate no error-context snapshot for a built config", function()
			-- upvalues: SduiBuilder (upval), missingTemplateFeed (copy), Jest (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
			local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
			local MissingTemplateFeedResult, MissingTemplateFeedResult2 = missingTemplateFeed()
			local CaptureErrorContext = Jest.spyOn(CompileComponentListModule, "captureErrorContext")
			local t = {}
			local Carousel = SduiClientBindingBuilderModule.buildConfigForComponent(MissingTemplateFeedResult, function()
				-- upvalues: t (copy)
				return t
			end, MissingTemplateFeedResult2, nil, nil, nil, nil, "Feed").nestedComponentConfigs.carousel
			Carousel.propSignals.items(false)
			local t1 = {}
			SduiClientBindingBuilderModule.buildConfigForComponent(MissingTemplateFeedResult, function()
				-- upvalues: t1 (copy)
				return t1
			end, MissingTemplateFeedResult2, nil, nil, nil, nil, "Feed").nestedComponentConfigs.carousel.propSignals.items(false)
			ExpectFunction(CaptureErrorContext).toHaveBeenCalledTimes(2)
			
			for _, result in CaptureErrorContext.mock.results do
				ExpectFunction(result.value).toBe(Carousel.compiled.props.nested.items.componentList.errorContext)
				ExpectFunction(result.value.snapshot).toBeNil()
			end
			CaptureErrorContext.mockRestore()
		end)
	end)
end)