local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local config = { id = "en-us" }

local function toTemplateLocale(Text: string): string
	return (string.gsub(string.lower(Text), "-", "_"))
end

JestGlobalsModule.jest.mock(Parent.SduiBuilder.templateLocale, function()
	-- upvalues: toTemplateLocale (copy), config (copy)
	return table.freeze({
		FALLBACK = "en_us",
		toTemplateLocale = toTemplateLocale,
		currentLocaleId = function()
			-- upvalues: config (upval)
			return config.id
		end,
		current = function(): string
			-- upvalues: config (upval)
			return (string.gsub(string.lower(config.id), "-", "_"))
		end
	})
end)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
local Callback = FakeRuntimeHostsModule(AfterEach)
local Frozen = table.freeze({
	name = "GetSendLocalePage",
	method = "POST",
	base = "apis",
	path = "/sdui-send-locale/v1",
	bodyField = "message",
	encoding = "protobuf"
})
local Frozen1 = table.freeze({
	name = "SduiSendLocalePage",
	route = "Home",
	adapter = "sdui",
	data = { request = Frozen },
	responseOptions = { itemRefresh = { entries = "entry_map" } },
	sduiPage = {
		surfaceKey = "SendLocaleSurface",
		enableTemplateCache = true,
		contentIdentifier = "feed",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse",
			request = "HomePageRequest"
		}
	}
})

local function responseBytes()
	-- upvalues: HomePage (copy)
	return HomePage.HomePageResponse.jsonDecode({
		page_entries = {
			{
				page_entry = { roblox_component = "Feed", identifier = "feed" },
				input_data = {
					kind = {
						type = "vertical_feed",
						value = { entry_map = { alpha = { title = "a1" } } }
					}
				}
			}
		},
		templates = {
			feed = {
				roblox_component = "Feed",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { literal = "feed" } }
					}
				}
			}
		},
		localized_literals = { sentKey = "Sent text" }
	}):encode()
end

local config1 = {
	namespace = "Feature.Test",
	key = "sentKey",
	map_key = "sentKey"
}
DescribeFunction("SDUI send locale", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), config (copy), CreateSduiAdapterModule (copy), Frozen1 (copy), Frozen (copy), responseBytes (copy), ExpectFunction (copy), GetSduiTemplateStoreModule (copy), config1 (copy)
	ItFunction("SHOULD store a response's literals under its own send's locale beside an item refresh's send", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), config (upval), CreateSduiAdapterModule (upval), Frozen1 (upval), Frozen (upval), responseBytes (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval), config1 (upval)
		Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		config.id = "en-us"
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen1)
		SduiAdapterModule.encodeRequest(Frozen, nil, nil, {
			refresh = false,
			publish = function() end
		})
		config.id = "de-de"
		SduiAdapterModule.encodeRequest(Frozen, nil, nil, {
			refresh = false,
			cause = "item",
			publish = function() end,
			item = { key = "alpha" }
		})
		SduiAdapterModule.apply(SduiAdapterModule.decode(responseBytes(), Frozen), nil, nil)
		ExpectFunction(GetSduiTemplateStoreModule().resolveTranslation(config1, "SendLocaleSurface")).toBeNil()
		config.id = "en-us"
		ExpectFunction(GetSduiTemplateStoreModule().resolveTranslation(config1, "SendLocaleSurface")).toBe("Sent text")
	end)
end)