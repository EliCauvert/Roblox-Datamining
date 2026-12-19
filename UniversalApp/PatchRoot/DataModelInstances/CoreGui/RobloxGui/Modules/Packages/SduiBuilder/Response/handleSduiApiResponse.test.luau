local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy)
	Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
end)
local SduiProtobufResponseHelpersModule = require(script.Parent.SduiProtobufResponseHelpers)
local DecodeSduiResponseModule = require(script.Parent.decodeSduiResponse)
local HandleSduiApiResponseModule = require(script.Parent.handleSduiApiResponse)
local MockImplementationResult = Jest.spyOn(require(SduiBuilder.SduiLogger), "reportError").mockImplementation(function() end)
BeforeEachFunction(function()
	-- upvalues: InstallTestEnvironmentModule (copy)
	InstallTestEnvironmentModule()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: MockImplementationResult (copy)
	MockImplementationResult.mockClear()
end)

local function prop(Name, p1, Value)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = Value }
	}
end

local Template = {
	kind = {
		type = "Synthetic",
		value = {
			shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
			props = { text = prop("StringProp", "binding_path", "title") }
		}
	}
}

local function pageEntry(Roblox_component, p1, p2)
	return {
		page_entry = {
			roblox_component = Roblox_component,
			identifier = p1 or ""
		},
		input_data = {
			kind = { type = "Synthetic", value = { title = p2 or "Hello" } }
		}
	}
end

local function _(p1)
	local ReadFunction = p1.read
	local Text = if ReadFunction == nil then nil else ReadFunction(p1, "text", false)
	
	if Text then
		return Text.data
	else
		local Text1 = p1.propSignals and p1.propSignals.text
		
		return if Text1 then Text1(false).data else p1.props.text
	end
end

local function createInputData()
	-- upvalues: SignalsModule (copy)
	local t = {}
	
	return t, function(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		if t[Key] == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			t[Key] = { get = Signal, set = Signal2 }
		end
		return t[Key]
	end, function(_, Key, p1)
		-- upvalues: t (copy)
		t[Key] = p1
	end
end

local function handle(p1, List)
	-- upvalues: createInputData (copy), SduiProtobufResponseHelpersModule (copy), HandleSduiApiResponseModule (copy)
	local InputData, InputData2, InputData3 = createInputData()
	local config = {
		surfaceKey = List.surfaceKey,
		parseHydrationDataFromResponse = SduiProtobufResponseHelpersModule.parseHydrationDataFromResponse,
		parseTemplateEntriesFromResponse = SduiProtobufResponseHelpersModule.parseTemplateEntriesFromResponse,
		parsePageEntriesFromResponse = SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse,
		getInputDataSignalsForRequest = List.getInputDataSignalsForRequest or InputData2,
		setInputDataSignalsForRequest = List.setInputDataSignalsForRequest or InputData3
	}
	
	for i, value in List do
		config[i] = value
	end
	return HandleSduiApiResponseModule(p1, config), InputData
end

local _ = function()
	-- upvalues: MockImplementationResult (copy)
	local List = {}
	
	for _, call in MockImplementationResult.mock.calls do
		table.insert(List, call[1])
	end
	return List
end

DescribeFunction("decodeSduiResponse", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), DecodeSduiResponseModule (copy), MockImplementationResult (copy)
	ItFunction("SHOULD report FailedToDecodeResponse and throw when the decoder fails", function()
		-- upvalues: ExpectFunction (upval), DecodeSduiResponseModule (upval), MockImplementationResult (upval)
		ExpectFunction(function()
			-- upvalues: DecodeSduiResponseModule (upval)
			DecodeSduiResponseModule({
				body = "garbage",
				surfaceKey = "DecodeSurface",
				configCacheKey = "DecodePage",
				decodeResponse = function()
					error("bad bytes")
				end
			})
		end).toThrow("Failed to decode")
		ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
		local Call = MockImplementationResult.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToDecodeResponse")
		ExpectFunction(Call[2].name).toBe("DecodePage")
		ExpectFunction(Call[3]).toBe("DecodeSurface")
	end)
end)
DescribeFunction("handleSduiApiResponse", function()
	-- upvalues: ItFunction (copy), handle (copy), pageEntry (copy), Template (copy), ExpectFunction (copy), MockImplementationResult (copy), DescribeFunction (copy), prop (copy), Jest (copy), SduiBuilder (copy), BeforeEachFunction (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), createInputData (copy)
	ItFunction("SHOULD build one entry per identifier under `{configKey}_{identifier}`", function()
		-- upvalues: handle (upval), pageEntry (upval), Template (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local HandleResult = handle({
			page_entries = {
				pageEntry("Title", "a", "First"),
				(pageEntry("Title", "b", "Second"))
			},
			templates = { t1 = { roblox_component = "Title", template = Template } }
		}, { surfaceKey = "KeysSurface", configCacheKey = "KeysPage" })
		local Config = HandleResult.KeysPage_a.config
		local ReadFunction = Config.read
		local Text = if ReadFunction == nil then nil else ReadFunction(Config, "text", false)
		local Data = nil
		
		if Text then
			Data = Text.data
		else
			local Text1 = Config.propSignals and Config.propSignals.text
			Data = if Text1 then Text1(false).data else Config.props.text
		end
		ExpectFunction(Data).toBe("First")
		local Config1 = HandleResult.KeysPage_b.config
		local ReadFunction1 = Config1.read
		local Text2 = if ReadFunction1 == nil then nil else ReadFunction1(Config1, "text", false)
		local Data1 = nil
		
		if Text2 then
			Data1 = Text2.data
		else
			local Text3 = Config1.propSignals and Config1.propSignals.text
			Data1 = if Text3 then Text3(false).data else Config1.props.text
		end
		ExpectFunction(Data1).toBe("Second")
		ExpectFunction(HandleResult.KeysPage_a.identifier).toBe("a")
		ExpectFunction(HandleResult.KeysPage_a.nextPageUrl).toBe("")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	ItFunction("SHOULD back-fill a template the response omits from the surface cache", function()
		-- upvalues: handle (upval), pageEntry (upval), Template (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local Config = handle({
			page_entries = { (pageEntry("Title")) },
			templates = {
				cached1 = { roblox_component = "Title", template = Template }
			}
		}, { surfaceKey = "CacheSurface", enableTemplateCache = true }).CacheSurface.config
		local ReadFunction1 = Config.read
		local Text = if ReadFunction1 == nil then nil else ReadFunction1(Config, "text", false)
		local Data = nil
		
		if Text then
			Data = Text.data
		else
			local Text1 = Config.propSignals and Config.propSignals.text
			Data = if Text1 then Text1(false).data else Config.props.text
		end
		ExpectFunction(Data).toBe("Hello")
		local Config1 = handle({ page_entries = { (pageEntry("Title", nil, "Again")) } }, { surfaceKey = "CacheSurface", enableTemplateCache = true }).CacheSurface.config
		local ReadFunction = Config1.read
		local Text2 = if ReadFunction == nil then nil else ReadFunction(Config1, "text", false)
		local Data1 = nil
		
		if Text2 then
			Data1 = Text2.data
		else
			local Text3 = Config1.propSignals and Config1.propSignals.text
			Data1 = if Text3 then Text3(false).data else Config1.props.text
		end
		ExpectFunction(Data1).toBe("Again")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	DescribeFunction("usage recording", function()
		-- upvalues: prop (upval), Jest (upval), SduiBuilder (upval), BeforeEachFunction (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), handle (upval), ItFunction (upval), pageEntry (upval), MockImplementationResult (upval), Template (upval)
		local Template1 = {
			kind = {
				type = "Synthetic",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
					props = { tileTitle = prop("StringProp", "binding_path", "title") }
				}
			}
		}
		local Items = {}
		
		for i = 1, 100 do
			table.insert(Items, { roblox_component = "Tile", identifier = `tile-{i}` })
		end
		local Template2 = {
			kind = {
				type = "Synthetic",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
					props = {
						feedHero = prop("NestedComponentProp", "literal", { roblox_component = "Tile" }),
						feedItems = prop("LazyNestedComponentListProp", "item_list", { items = Items })
					}
				}
			}
		}
		local Template3 = {
			kind = {
				type = "Synthetic",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
					props = {
						unusedTitle = prop("StringProp", "binding_path", "title")
					}
				}
			}
		}
		local Templates = {
			feed1 = { roblox_component = "Feed", template = Template2 },
			tile1 = { roblox_component = "Tile", template = Template1 }
		}
		local RecordProp = Jest.spyOn(require(SduiBuilder.Analytics.SduiUsageRecorder), "recordProp")
		BeforeEachFunction(function()
			-- upvalues: AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), RecordProp (copy)
			local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
			AllOnHostFlagsModuleResult.FIntDiscoverySduiTypeUsageHundredthsPercent = 10000
			AllOnHostFlagsModuleResult.FIntDiscoverySduiParamUsageHundredthsPercent = 10000
			Callback({ flags = AllOnHostFlagsModuleResult })
			InstallTestEnvironmentModule()
			RecordProp.mockClear()
		end)
		
		local function walkedProps()
			-- upvalues: RecordProp (copy)
			local List = {}
			
			for _, call in RecordProp.mock.calls do
				table.insert(List, `{call[1]}.{call[4]}`)
			end
			table.sort(List)
			
			return List
		end
		
		local function _(p2)
			-- upvalues: ExpectFunction (upval)
			ExpectFunction(p2.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#p2.propSignals.feedItems(false).data).toBe(100)
		end
		
		local function prewarmGames()
			-- upvalues: handle (upval), Templates (copy)
			handle({ templates = Templates }, {
				surfaceKey = "Games",
				enableTemplateCache = true,
				isTemplateApiResponse = true,
				allowNoConfigsBuilt = true
			})
		end
		
		ItFunction("SHOULD record under its page every template a build uses, root and nested, that the pre-warm stored", function()
			-- upvalues: prewarmGames (copy), ExpectFunction (upval), walkedProps (copy), handle (upval), pageEntry (upval), MockImplementationResult (upval)
			prewarmGames()
			ExpectFunction((walkedProps())).toEqual({})
			local Config = handle({ page_entries = { (pageEntry("Feed")) } }, { surfaceKey = "Games", enableTemplateCache = true }).Games.config
			ExpectFunction(Config.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#Config.propSignals.feedItems(false).data).toBe(100)
			ExpectFunction((walkedProps())).toEqual({ "Games.feedHero", "Games.feedItems", "Games.tileTitle" })
			ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
		end)
		ItFunction("SHOULD walk a page's template once a session, and another page's under its own page", function()
			-- upvalues: prewarmGames (copy), handle (upval), pageEntry (upval), ExpectFunction (upval), RecordProp (copy), walkedProps (copy), Templates (copy)
			prewarmGames()
			local Config = handle({ page_entries = { (pageEntry("Feed")) } }, { surfaceKey = "Games", enableTemplateCache = true }).Games.config
			ExpectFunction(Config.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#Config.propSignals.feedItems(false).data).toBe(100)
			RecordProp.mockClear()
			local Config1 = handle({ page_entries = { (pageEntry("Feed")) } }, { surfaceKey = "Games", enableTemplateCache = true }).Games.config
			ExpectFunction(Config1.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#Config1.propSignals.feedItems(false).data).toBe(100)
			local Config2 = handle({ page_entries = { (pageEntry("Feed")) } }, {
				surfaceKey = "Games",
				enableTemplateCache = true,
				isRebuild = true
			}).Games.config
			ExpectFunction(Config2.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#Config2.propSignals.feedItems(false).data).toBe(100)
			ExpectFunction((walkedProps())).toEqual({})
			local Config3 = handle({
				page_entries = { (pageEntry("Feed")) },
				templates = Templates
			}, { surfaceKey = "Home" }).Home.config
			ExpectFunction(Config3.nestedComponentConfigs.feedHero).never.toBeNil()
			ExpectFunction(#Config3.propSignals.feedItems(false).data).toBe(100)
			ExpectFunction((walkedProps())).toEqual({ "Home.feedHero", "Home.feedItems", "Home.tileTitle" })
		end)
		ItFunction("SHOULD record nothing for a carried template no build uses, nor for a hint scan", function()
			-- upvalues: handle (upval), pageEntry (upval), Template (upval), Template3 (copy), ExpectFunction (upval), walkedProps (copy)
			handle({
				page_entries = { (pageEntry("Title")) },
				templates = {
					title1 = { roblox_component = "Title", template = Template },
					unused1 = { roblox_component = "Unused", template = Template3 }
				}
			}, {
				surfaceKey = "HintSurface",
				enableTemplateCache = true,
				processClientHints = function(p2)
					-- upvalues: ExpectFunction (upval), Template3 (upval)
					ExpectFunction(p2.getTemplateForRobloxComponent("Unused")).toBe(Template3)
					ExpectFunction(#p2.getKnownTemplates()).toBeGreaterThan(0)
				end
			})
			ExpectFunction((walkedProps())).toEqual({ "HintSurface.text" })
		end)
	end)
	ItFunction("SHOULD NOT map a surface from a content response that maps nothing", function()
		-- upvalues: SduiBuilder (upval), handle (upval), pageEntry (upval), ExpectFunction (upval)
		local GetSduiTemplateStoreModule = require(SduiBuilder.getSduiTemplateStore)
		handle({ page_entries = { (pageEntry("Title", nil, "Again")) } }, {
			surfaceKey = "EmptyMappingSurface",
			enableTemplateCache = true
		})
		ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("EmptyMappingSurface")).toEqual({})
	end)
	ItFunction("SHOULD store a response's literals under the locale its request was sent with", function()
		-- upvalues: SduiBuilder (upval), handle (upval), pageEntry (upval), Template (upval), ExpectFunction (upval)
		local GetSduiTemplateStoreModule = require(SduiBuilder.getSduiTemplateStore)
		handle({
			page_entries = { (pageEntry("Title")) },
			templates = {
				sent1 = { roblox_component = "Title", template = Template }
			},
			localized_literals = { sentKey = "Sent text" }
		}, {
			surfaceKey = "SentLocaleSurface",
			enableTemplateCache = true,
			requestLocale = if require(SduiBuilder.templateLocale).current() == "de_de" then "ja_jp" else "de_de"
		})
		ExpectFunction(GetSduiTemplateStoreModule().resolveTranslation({
			namespace = "Feature.Test",
			key = "sentKey",
			map_key = "sentKey"
		}, "SentLocaleSurface")).toBeNil()
	end)
	ItFunction("SHOULD report MissingCachedTemplate when an omitted template is not cached", function()
		-- upvalues: handle (upval), pageEntry (upval), ExpectFunction (upval), MockImplementationResult (upval)
		ExpectFunction(handle({ page_entries = { (pageEntry("Unknown")) } }, { surfaceKey = "MissSurface", enableTemplateCache = true }).MissSurface).toBeNil()
		local List = {}
		
		for _, call in MockImplementationResult.mock.calls do
			table.insert(List, call[1])
		end
		ExpectFunction(List).toEqual({ "MissingCachedTemplate", "NoComponentConfigsBuilt" })
		local CallEntry = MockImplementationResult.mock.calls[1][2]
		ExpectFunction(CallEntry.name).toBe("Unknown")
		ExpectFunction(CallEntry.message).toBe("Backend omitted template for Unknown but it could not be resolved from the surface cache + template store")
	end)
	ItFunction("SHOULD report FailedToMapRobloxComponentToTemplate without the template cache", function()
		-- upvalues: handle (upval), pageEntry (upval), MockImplementationResult (upval), ExpectFunction (upval)
		handle({ page_entries = { (pageEntry("Unknown")) } }, { surfaceKey = "MapSurface" })
		local Call = MockImplementationResult.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToMapRobloxComponentToTemplate")
		ExpectFunction(Call[2].message).toBe("Missing template for robloxComponentType Unknown")
	end)
	ItFunction("SHOULD report NoComponentConfigsBuilt unless allowNoConfigsBuilt", function()
		-- upvalues: handle (upval), ExpectFunction (upval), MockImplementationResult (upval)
		handle({ page_entries = {} }, { surfaceKey = "EmptySurface" })
		local List = {}
		
		for _, call in MockImplementationResult.mock.calls do
			table.insert(List, call[1])
		end
		ExpectFunction(List).toEqual({ "NoComponentConfigsBuilt" })
		ExpectFunction(MockImplementationResult.mock.calls[1][2].message).toBe("No configs built when handling proto response for EmptySurface")
		MockImplementationResult.mockClear()
		handle({ page_entries = {} }, { surfaceKey = "EmptySurface", allowNoConfigsBuilt = true })
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	ItFunction("SHOULD merge input data into the existing signal without a rebuild, and rebuild on a fresh signal", function()
		-- upvalues: createInputData (upval), pageEntry (upval), Template (upval), handle (upval), ExpectFunction (upval)
		local InputData, InputData2, InputData3 = createInputData()
		local config = {
			surfaceKey = "MergeSurface",
			getInputDataSignalsForRequest = InputData2,
			setInputDataSignalsForRequest = InputData3
		}
		local HandleResult = handle({
			page_entries = { (pageEntry("Title", nil, "First")) },
			templates = { t1 = { roblox_component = "Title", template = Template } }
		}, config)
		local MergeSurface = InputData.MergeSurface
		local Config = HandleResult.MergeSurface.config
		local ReadFunction = Config.read
		local Text = if ReadFunction == nil then nil else ReadFunction(Config, "text", false)
		local Data = nil
		
		if Text then
			Data = Text.data
		else
			local Text1 = Config.propSignals and Config.propSignals.text
			Data = if Text1 then Text1(false).data else Config.props.text
		end
		ExpectFunction(Data).toBe("First")
		ExpectFunction(handle({ page_entries = { (pageEntry("Title", nil, "Merged")) } }, {
			surfaceKey = "MergeSurface",
			enableInputDataMerge = true,
			getInputDataSignalsForRequest = InputData2,
			setInputDataSignalsForRequest = InputData3
		}).MergeSurface.config).toBeNil()
		ExpectFunction(InputData.MergeSurface).toBe(MergeSurface)
		local Config1 = HandleResult.MergeSurface.config
		local ReadFunction3 = Config1.read
		local Text2 = if ReadFunction3 == nil then nil else ReadFunction3(Config1, "text", false)
		local Data1 = nil
		
		if Text2 then
			Data1 = Text2.data
		else
			local Text3 = Config1.propSignals and Config1.propSignals.text
			Data1 = if Text3 then Text3(false).data else Config1.props.text
		end
		ExpectFunction(Data1).toBe("Merged")
		local HandleResult1 = handle({
			page_entries = { (pageEntry("Title", nil, "Rebuilt")) },
			templates = { t1 = { roblox_component = "Title", template = Template } }
		}, config)
		ExpectFunction(InputData.MergeSurface).never.toBe(MergeSurface)
		local Config2 = HandleResult1.MergeSurface.config
		local ReadFunction2 = Config2.read
		local Text4 = if ReadFunction2 == nil then nil else ReadFunction2(Config2, "text", false)
		local Data11 = nil
		
		if Text4 then
			Data11 = Text4.data
		else
			local Text5 = Config2.propSignals and Config2.propSignals.text
			Data11 = if Text5 then Text5(false).data else Config2.props.text
		end
		ExpectFunction(Data11).toBe("Rebuilt")
		local Config3 = HandleResult.MergeSurface.config
		local ReadFunction1 = Config3.read
		local Text6 = if ReadFunction1 == nil then nil else ReadFunction1(Config3, "text", false)
		local Data2 = nil
		
		if Text6 then
			Data2 = Text6.data
		else
			local Text1 = Config3.propSignals and Config3.propSignals.text
			Data2 = if Text1 then Text1(false).data else Config3.props.text
		end
		ExpectFunction(Data2).toBe("Merged")
	end)
end)