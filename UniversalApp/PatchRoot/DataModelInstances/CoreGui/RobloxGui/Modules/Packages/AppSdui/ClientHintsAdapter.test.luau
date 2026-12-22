local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local InstallAppSduiModule = require(AppSdui.installAppSdui)
local HomePage = ServiceContractsProtoModule.apppageplatform.home.home_page
local Callback = FakeRuntimeHostsModule(AfterEach)
local Frozen = table.freeze({
	name = "GetHintsPage",
	method = "POST",
	base = "apis",
	path = "/sdui-hints/v1",
	bodyField = "message",
	encoding = "protobuf",
	pagination = table.freeze({
		requestField = "session_id",
		token = { path = "request_id" }
	})
})

local function textTemplate(Literal, Client_hints)
	local config = { component_type = "UI_COMPONENT_TYPE_TEXT" }
	
	if Client_hints then
		config.data = { { client_hints = Client_hints } }
	end
	return {
		text = {
			shared = config,
			props = { text = { literal = Literal } }
		}
	}
end

local function responseBytes(Request_id, p1, p2)
	-- upvalues: textTemplate (copy), HomePage (copy)
	local function items(List)
		local t = {}
		
		for _, Universe_id in List do
			t[`tile{Universe_id}`] = { kind = { universe_id = Universe_id } }
		end
		return t
	end
	
	return buffer.fromstring(buffer.tostring(HomePage.HomePageResponse.jsonDecode({
		page_entries = {
			{
				page_entry = { roblox_component = "GameCarousel", identifier = "" },
				input_data = { sandbox_content = { entry_map = items(p1) } }
			},
			{
				page_entry = { roblox_component = "WideRow", identifier = "wide" },
				input_data = { sandbox_content = { entry_map = items(p2) } }
			}
		},
		templates = {
			carousel = {
				roblox_component = "GameCarousel",
				template = textTemplate("Games", { "prewarm_icon" })
			},
			wide = {
				roblox_component = "WideRow",
				template = textTemplate("Wide")
			}
		},
		request_id = Request_id
	}):encode()))
end

ItFunction("SHOULD send one batched game-icon request per applied response, before any tile reads", function()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy)
	local CallbackResult = Callback({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	CallbackResult.set.userId(1)
	InstallAppSduiModule()
	local List = {}
	local List1 = {}
	
	function CallbackResult.transport.request(p3, Callback: (any) -> ())
		-- upvalues: List1 (copy), List (copy)
		if string.find(p3.url, "thumbnails", 1, true) then
			table.insert(List1, p3.url)
			Callback({
				isOk = true,
				status = 200,
				body = "{\"data\":[]}",
				headers = {}
			})
		else
			table.insert(List, function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end)
		end
		return function() end
	end
	
	local Frozen1 = table.freeze({
		name = "SduiHintsPage",
		route = "Home",
		adapter = "sdui",
		data = { request = Frozen },
		sduiPage = {
			surfaceKey = "HintsSurface",
			proto = {
				package = "apppageplatform.home.home_page",
				response = "HomePageResponse",
				request = "HomePageRequest"
			}
		}
	})
	local Page = CreatePageFunction({
		definition = Frozen1,
		adapter = CreateSduiAdapterModule(Frozen1, {})
	})
	Page.load()
	List[1](responseBytes("token-2", { "11", "12" }, { "99" }))
	CallbackResult.advance(0)
	ExpectFunction(#List1).toBe(1)
	
	for _, value in { "11", "12" } do
		ExpectFunction((string.find(List1[1], value, 1, true))).never.toBeNil()
	end
	ExpectFunction((string.find(List1[1], "99", 1, true))).toBeNil()
	Page.loadMore({})
	List[2](responseBytes("token-3", { "21" }, { "98" }))
	CallbackResult.advance(0)
	ExpectFunction(#List1).toBe(2)
	ExpectFunction((string.find(List1[2], "21", 1, true))).never.toBeNil()
	ExpectFunction((string.find(List1[2], "98", 1, true))).toBeNil()
end)