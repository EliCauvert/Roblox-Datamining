local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local MirrorSessionToHostModule = require(Parent.PageRuntime.mirrorSessionToHost)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HomeDefinitionModule = require(Home.Generated.HomeDefinition)
local HomePageExtensionsModule = require(Home.HomePageExtensions)
local HomePageSessionStateStoreModule = require(Parent.Games.Generated.StateStores.HomePageSessionStateStore)
local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
local Callback = FakeRuntimeHostsModule(AfterEach)

local function send(p1, Request_id, IsOk)
	-- upvalues: HomeDefinitionModule (copy), HomePage (copy)
	local Request = HomeDefinitionModule.data.request
	local SessionId = HomePage.HomePageRequest.decode(p1.encodeRequest(Request, nil, nil, nil).request.message:encode()).session_id
	
	if IsOk then
		p1.apply(p1.decode(HomePage.HomePageResponse.jsonDecode({
			page_entries = {
				{
					page_entry = { roblox_component = "Title", identifier = "" }
				}
			},
			templates = {
				Title = {
					roblox_component = "Title",
					template = {
						text = {
							shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
							props = { text = { literal = "x" } }
						}
					}
				}
			},
			request_id = Request_id
		}):encode(), Request), nil, nil)
	end
	p1.onSettled({ response = nil, page = nil, isOk = IsOk })
	
	return SessionId
end

local function _(p1)
	-- upvalues: ExpectFunction (copy)
	local Committed = p1.getCommitted(false)
	ExpectFunction(Committed).never.toBeNil()
	
	return Committed
end

DescribeFunction("Home page session", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateSduiAdapterModule (copy), HomeDefinitionModule (copy), HomePageExtensionsModule (copy), HomePageSessionStateStoreModule (copy), send (copy), ExpectFunction (copy), HomePage (copy), SignalsModule (copy), MirrorSessionToHostModule (copy)
	ItFunction("SHOULD commit the sent id with the response's request id and keep it on a failed send", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateSduiAdapterModule (upval), HomeDefinitionModule (upval), HomePageExtensionsModule (upval), HomePageSessionStateStoreModule (upval), send (upval), ExpectFunction (upval), HomePage (upval)
		Callback({})
		InstallTestEnvironmentModule()
		local SduiAdapterModule = CreateSduiAdapterModule(HomeDefinitionModule, HomePageExtensionsModule, {})
		local GetResult = HomePageSessionStateStoreModule.get()
		local Req1 = send(SduiAdapterModule, "req-1", true)
		local Committed = GetResult.getCommitted(false)
		ExpectFunction(Committed).never.toBeNil()
		ExpectFunction(Committed.requestId).toBe("req-1")
		ExpectFunction(Committed.sessionId).toBe(Req1)
		local _ = HomePage.HomePageRequest.decode(SduiAdapterModule.encodeRequest(HomeDefinitionModule.data.request, nil, nil, nil).request.message:encode()).session_id
		SduiAdapterModule.onSettled({ isOk = false, response = nil, page = nil })
		local Committed1 = GetResult.getCommitted(false)
		ExpectFunction(Committed1).never.toBeNil()
		ExpectFunction(Committed1).toEqual(Committed)
		ExpectFunction(GetResult.get()).never.toBe(Committed.sessionId)
	end)
	ItFunction("SHOULD adopt the engine's prefetch session id only while nothing is committed, lowercased", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateSduiAdapterModule (upval), HomeDefinitionModule (upval), HomePageExtensionsModule (upval), HomePageSessionStateStoreModule (upval), ExpectFunction (upval), send (upval)
		Callback({}).prefetch.popPendingSessionId = function(): string
			return "PREFETCHED-ID"
		end
		
		InstallTestEnvironmentModule()
		local SduiAdapterModule = CreateSduiAdapterModule(HomeDefinitionModule, HomePageExtensionsModule, {})
		local GetResult = HomePageSessionStateStoreModule.get()
		ExpectFunction((send(SduiAdapterModule, "req-1", true))).toBe("prefetched-id")
		local Committed = GetResult.getCommitted(false)
		ExpectFunction(Committed).never.toBeNil()
		ExpectFunction(Committed).toEqual({ sessionId = "prefetched-id", requestId = "req-1" })
		local Req2 = send(SduiAdapterModule, "req-2", true)
		ExpectFunction(Req2).never.toBe("prefetched-id")
		local Committed1 = GetResult.getCommitted(false)
		ExpectFunction(Committed1).never.toBeNil()
		ExpectFunction(Committed1.sessionId).toBe(Req2)
	end)
	ItFunction("SHOULD set the host's homePageSessionInfo node with each committed session id and request id", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateSduiAdapterModule (upval), HomeDefinitionModule (upval), HomePageExtensionsModule (upval), SignalsModule (upval), MirrorSessionToHostModule (upval), send (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		InstallTestEnvironmentModule()
		local SduiAdapterModule = CreateSduiAdapterModule(HomeDefinitionModule, HomePageExtensionsModule, {})
		local Session = HomeDefinitionModule.requestOptions.session
		local Store = Session.getStore()
		local CreateEffectFunction = SignalsModule.createEffect
		local List = {}
		MirrorSessionToHostModule({
			effect = function(p1)
				-- upvalues: List (copy), CreateEffectFunction (copy)
				table.insert(List, CreateEffectFunction(p1))
			end,
			onDispose = function() end
		}, Store.getSessionId, Session.mirrorToHost, {}, Store.getCommitted)
		local Req1 = send(SduiAdapterModule, "req-1", true)
		
		for _, value in List do
			value()
		end
		local Arguments = {}
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "session" and call.method == "setMetadata" then
				Arguments[call.arguments[2]] = call.arguments[3]
			end
		end
		ExpectFunction(Arguments).toEqual({ requestId = "req-1", omniSessionId = Req1 })
	end)
end)