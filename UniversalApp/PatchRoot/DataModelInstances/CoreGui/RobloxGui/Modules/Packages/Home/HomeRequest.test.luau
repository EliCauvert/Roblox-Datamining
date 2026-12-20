local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HomeDefinitionModule = require(Home.Generated.HomeDefinition)
local HomePageExtensionsModule = require(Home.HomePageExtensions)
local HomeRequestInputModule = require(Home.HomeRequestInput)
local HomeRequestIntentModule = require(Home.HomeRequestIntent)
local HomePageRequest = ServiceContractsProtoModule.apppageplatform.home.home_page.HomePageRequest
local Callback = FakeRuntimeHostsModule(AfterEach)
local TopicId = HomeRequestInputModule.TopicId

local function sent(Cause, Input)
	-- upvalues: CreateSduiAdapterModule (copy), HomeDefinitionModule (copy), HomePageExtensionsModule (copy), HomePageRequest (copy)
	return HomePageRequest.decode(CreateSduiAdapterModule(HomeDefinitionModule, HomePageExtensionsModule, {}).encodeRequest(HomeDefinitionModule.data.request, nil, nil, if Cause then { refresh = false, cause = Cause, input = Input } else nil).request.message:encode())
end

local function intentsOf(Key, Callback: (any) -> ())
	-- upvalues: CreateSduiAdapterModule (copy), HomeDefinitionModule (copy), HomePageExtensionsModule (copy), HomePageRequest (copy), CreatePageFunction (copy)
	local List = {}
	local SduiAdapterModule = CreateSduiAdapterModule(HomeDefinitionModule, HomePageExtensionsModule, {})
	local Copy = table.clone(SduiAdapterModule)
	
	function Copy.encodeRequest(p1, p2, p3, p4)
		-- upvalues: SduiAdapterModule (copy), HomePageRequest (upval), List (copy)
		local EncodeRequestResult = SduiAdapterModule.encodeRequest(p1, p2, p3, p4)
		table.insert(List, HomePageRequest.decode(EncodeRequestResult.request.message:encode()).contextual_features.request_intent)
		
		return EncodeRequestResult
	end
	
	Callback((CreatePageFunction({
		definition = HomeDefinitionModule,
		adapter = Copy,
		key = Key
	})))
	
	return List
end

DescribeFunction("Home request fields", function()
	-- upvalues: ItFunction (copy), Callback (copy), sent (copy), ExpectFunction (copy), CreatePersistedValueModule (copy), intentsOf (copy), HomeRequestIntentModule (copy), TopicId (copy), HomeRequestInputModule (copy)
	ItFunction("SHOULD send the device signals under their ranking-feature names and split the resolution", function()
		-- upvalues: Callback (upval), sent (upval), ExpectFunction (upval)
		Callback({
			systemInfo = function()
				return {
					cpuCoreCount = 8,
					manufacturer = "Acme",
					is64bit = true,
					maxMemory = "4096",
					systemVersion = "17.2",
					networkType = "wifi",
					cpuMake = "arm",
					cpuSpeed = 2400,
					GPU = "Mali",
					availRAM = "1024",
					maxResolution = "1920x1080",
					deviceName = "not a feature"
				}
			end
		})
		local ContextualFeatures = sent().contextual_features
		ExpectFunction(ContextualFeatures.cpucore).toBe("8")
		ExpectFunction(ContextualFeatures.manufacturer).toBe("Acme")
		ExpectFunction(ContextualFeatures.if_64bit).toBe("true")
		ExpectFunction(ContextualFeatures.deviceram).toBe("4096")
		ExpectFunction(ContextualFeatures.osversion).toBe("17.2")
		ExpectFunction(ContextualFeatures.networktype).toBe("wifi")
		ExpectFunction(ContextualFeatures.cpu_make).toBe("arm")
		ExpectFunction(ContextualFeatures.cpu_speed).toBe("2400")
		ExpectFunction(ContextualFeatures.gpu_adapter).toBe("Mali")
		ExpectFunction(ContextualFeatures.avail_ram).toBe("1024")
		ExpectFunction(ContextualFeatures.screenwidth).toBe("1920")
		ExpectFunction(ContextualFeatures.screenheight).toBe("1080")
		ExpectFunction(ContextualFeatures.deviceName).toBeNil()
		ExpectFunction(ContextualFeatures.maxResolution).toBeNil()
	end)
	ItFunction("SHOULD leave out a signal the device does not report and a resolution that is not WxH", function()
		-- upvalues: Callback (upval), sent (upval), ExpectFunction (upval)
		Callback({
			systemInfo = function()
				return { manufacturer = "", maxResolution = "wide" }
			end
		})
		local ContextualFeatures = sent().contextual_features
		ExpectFunction(ContextualFeatures.manufacturer).toBeNil()
		ExpectFunction(ContextualFeatures.screenwidth).toBeNil()
		ExpectFunction(ContextualFeatures.screenheight).toBeNil()
	end)
	ItFunction("SHOULD send the prompt client attributes as one JSON string only when a theme key is stored", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), sent (upval), CreatePersistedValueModule (upval)
		local CallbackResult = Callback()
		ExpectFunction(sent().contextual_features.prompt_client_attributes).toBeNil()
		CreatePersistedValueModule(CallbackResult, {
			key = "KidsAccountHasResetToDefaultTheme",
			backend = "appStorage",
			scope = "device",
			format = "text",
			identity = "keep"
		}).write("Dark")
		ExpectFunction(sent().contextual_features.prompt_client_attributes).toBe("{\"KidsAccountHasResetToDefaultTheme\":\"Dark\"}")
	end)
	ItFunction("SHOULD send logIn on a load and on a feed item refresh, manualRefresh on a forced refresh", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), intentsOf (upval), HomeRequestIntentModule (upval), sent (upval)
		Callback()
		ExpectFunction(intentsOf("load", function(p1)
			p1.load()
		end)[1]).toBe(HomeRequestIntentModule.LogIn)
		
		for _, Cause in {
			"refresh", "retry", "store", "external", "pull", "tab-retap", "auto"
		} do
			ExpectFunction(intentsOf(Cause, function(p1)
				-- upvalues: Cause (copy)
				p1.refresh({ cause = Cause })
			end)[1]).toBe(HomeRequestIntentModule.ManualRefresh)
		end
		ExpectFunction(sent("item").contextual_features.request_intent).toBe(HomeRequestIntentModule.LogIn)
	end)
	ItFunction("SHOULD still send, without the device features, when the device read fails", function()
		-- upvalues: Callback (upval), sent (upval), ExpectFunction (upval), HomeRequestIntentModule (upval)
		Callback({
			systemInfo = function()
				error("no device info")
			end
		})
		local ContextualFeatures = sent("mount").contextual_features
		ExpectFunction(ContextualFeatures.manufacturer).toBeNil()
		ExpectFunction(ContextualFeatures.request_intent).toBe(HomeRequestIntentModule.LogIn)
	end)
	ItFunction("SHOULD send the caller's intent from page.refresh input over the forced default", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), intentsOf (upval), HomeRequestIntentModule (upval)
		Callback()
		ExpectFunction(intentsOf("input", function(p1)
			-- upvalues: HomeRequestIntentModule (upval)
			p1.refresh({
				cause = "pull",
				input = { requestIntent = HomeRequestIntentModule.GameExit }
			})
		end)[1]).toBe(HomeRequestIntentModule.GameExit)
	end)
	ItFunction("SHOULD keep a caller's empty feature", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), sent (upval)
		Callback()
		ExpectFunction(sent("refresh", { party_size = "" }).contextual_features.party_size).toBe("")
	end)
	ItFunction("SHOULD forward the caller's intent as given, for every intent Home names and for one it does not", function()
		-- upvalues: Callback (upval), HomeRequestIntentModule (upval), ExpectFunction (upval), sent (upval)
		Callback()
		
		for _, RequestIntent in HomeRequestIntentModule do
			ExpectFunction(sent("refresh", { requestIntent = RequestIntent }).contextual_features.request_intent).toBe(RequestIntent)
		end
		ExpectFunction(sent("mount", { requestIntent = "newIntent" }).contextual_features.request_intent).toBe("newIntent")
		ExpectFunction(sent("refresh", { requestIntent = "" }).contextual_features.request_intent).toBe(HomeRequestIntentModule.ManualRefresh)
	end)
	ItFunction("SHOULD layer the caller's features over the device's and the intent over both", function()
		-- upvalues: Callback (upval), sent (upval), ExpectFunction (upval)
		Callback({
			systemInfo = function()
				return { manufacturer = "Acme" }
			end
		})
		local ContextualFeatures = sent("refresh", {
			manufacturer = "Caller",
			party_size = "3",
			requestIntent = "gameExit"
		}).contextual_features
		ExpectFunction(ContextualFeatures.manufacturer).toBe("Caller")
		ExpectFunction(ContextualFeatures.party_size).toBe("3")
		ExpectFunction(ContextualFeatures.request_intent).toBe("gameExit")
		ExpectFunction(ContextualFeatures.requestIntent).toBeNil()
	end)
	ItFunction("SHOULD send the item's topic as topic_ids on a feed item refresh, with the caller's intent and features", function()
		-- upvalues: Callback (upval), sent (upval), TopicId (upval), HomeRequestInputModule (upval), HomeRequestIntentModule (upval), ExpectFunction (upval)
		Callback()
		local Item = sent("item", {
			[TopicId] = "topic-1",
			[HomeRequestInputModule.RequestIntent] = HomeRequestIntentModule.OptionSelector,
			selected_option = "opt-a"
		})
		ExpectFunction(Item.topic_ids).toEqual({ "topic-1" })
		ExpectFunction(Item.contextual_features.request_intent).toBe(HomeRequestIntentModule.OptionSelector)
		ExpectFunction(Item.contextual_features.selected_option).toBe("opt-a")
		ExpectFunction(Item.contextual_features[TopicId]).toBeNil()
		ExpectFunction(sent("item", { [TopicId] = "topic-1" }).contextual_features.request_intent).toBe(HomeRequestIntentModule.LogIn)
	end)
	ItFunction("SHOULD send no topic_ids on a load or refresh, or on an item refresh without a topic", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), sent (upval), TopicId (upval)
		Callback()
		ExpectFunction(#sent("mount", { [TopicId] = "topic-1" }).topic_ids).toBe(0)
		ExpectFunction(#sent("refresh", { [TopicId] = "topic-1" }).topic_ids).toBe(0)
		ExpectFunction(#sent("item", {}).topic_ids).toBe(0)
		ExpectFunction(#sent("item", { [TopicId] = "" }).topic_ids).toBe(0)
	end)
	ItFunction("SHOULD send a session id, and no topic ids on a load and no collection layout", function()
		-- upvalues: Callback (upval), sent (upval), ExpectFunction (upval)
		Callback()
		local SentResult = sent()
		ExpectFunction(SentResult.session_id).never.toBe("")
		ExpectFunction(#SentResult.topic_ids).toBe(0)
		ExpectFunction(SentResult.collection_layout).toBeNil()
	end)
end)