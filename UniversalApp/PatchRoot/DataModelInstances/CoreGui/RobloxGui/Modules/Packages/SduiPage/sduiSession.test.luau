local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local SignalsModule = require(Parent.Signals)
local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("SDUI page session", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), ExpectFunction (copy), SignalsModule (copy), HomePage (copy)
	ItFunction("SHOULD rotate once when a forced refresh arrives while the send is in flight", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local Count = 0
		
		function CallbackResult.transport.request()
			-- upvalues: Count (ref)
			Count += 1
			
			return function() end
		end
		
		local Count1 = 0
		local Frozen = table.freeze({
			name = "SduiSessionPage",
			route = "Games",
			adapter = "sdui",
			data = {
				request = {
					name = "GetSduiSession",
					method = "POST",
					base = "apis",
					path = "/sdui-session/v1",
					bodyField = "message",
					encoding = "protobuf"
				}
			},
			requestOptions = {
				session = {
					rotation = "perSend",
					getStore = function()
						-- upvalues: Count1 (ref)
						return {
							get = function(): string
								return "current"
							end,
							refresh = function(): string
								-- upvalues: Count1 (upval)
								Count1 += 1
								
								return `session-{Count1}`
							end
						}
					end
				}
			},
			sduiPage = {
				surfaceKey = "SduiSessionSurface",
				proto = {
					package = "apppageplatform.home.home_page",
					response = "HomePageResponse",
					request = "HomePageRequest"
				}
			}
		})
		local Page = CreatePageFunction({
			definition = Frozen,
			adapter = CreateSduiAdapterModule(Frozen)
		})
		Page.load()
		ExpectFunction(Page.isInFlight()).toBe(true)
		Page.refresh({ cause = "refresh" })
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(Count).toBe(1)
	end)
	
	local function committingStore()
		-- upvalues: SignalsModule (upval)
		local SessionName = ""
		local Count = 0
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local List = {}
		
		return {
			get = function()
				-- upvalues: SessionName (ref)
				return SessionName
			end,
			refresh = function(): string
				-- upvalues: Count (ref), SessionName (ref)
				Count += 1
				SessionName = `session-{Count}`
				
				return SessionName
			end,
			adopt = function(p1): boolean
				-- upvalues: List (copy), SessionName (ref)
				table.insert(List, p1)
				SessionName = p1
				
				return true
			end,
			commit = function(RequestId): boolean
				-- upvalues: Signal (copy), SessionName (ref), Signal2 (copy)
				local SignalResult = Signal(false)
				
				if SignalResult == nil or SignalResult.sessionId ~= SessionName then
					Signal2({ sessionId = SessionName, requestId = RequestId })
					
					return true
				else
					return false
				end
			end,
			getCommitted = Signal
		}, List
	end
	
	local function committingDefinition(p1, PrefetchPage)
		return table.freeze({
			name = "SduiCommitPage",
			route = "Games",
			adapter = "sdui",
			data = {
				request = {
					name = "GetSduiCommit",
					method = "POST",
					base = "apis",
					path = "/sdui-commit/v1",
					bodyField = "message",
					encoding = "protobuf"
				}
			},
			requestOptions = {
				session = {
					rotation = "perSend",
					commit = { requestIdField = "request_id" },
					prefetchPage = PrefetchPage,
					getStore = function()
						-- upvalues: p1 (copy)
						return p1
					end
				}
			},
			sduiPage = {
				surfaceKey = "SduiCommitSurface",
				proto = {
					package = "apppageplatform.home.home_page",
					response = "HomePageResponse",
					request = "HomePageRequest"
				}
			}
		})
	end
	
	local function sendOwnRequest(p1, Request, Request_id, IsOk)
		-- upvalues: HomePage (upval)
		p1.encodeRequest(Request)
		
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
	end
	
	ItFunction("SHOULD commit the sent id with the request id only when the page's own request settles ok", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), committingStore (copy), committingDefinition (copy), CreateSduiAdapterModule (upval), sendOwnRequest (copy), ExpectFunction (upval)
		Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local CommittingStoreResult = committingStore()
		local CommittingDefinitionResult = committingDefinition(CommittingStoreResult, nil)
		local SduiAdapterModule = CreateSduiAdapterModule(CommittingDefinitionResult)
		sendOwnRequest(SduiAdapterModule, CommittingDefinitionResult.data.request, "req-1", true)
		ExpectFunction(CommittingStoreResult.getCommitted(false)).toEqual({ sessionId = "session-1", requestId = "req-1" })
		SduiAdapterModule.encodeRequest(CommittingDefinitionResult.data.request)
		SduiAdapterModule.onSettled({ isOk = false, response = nil, page = nil })
		ExpectFunction(CommittingStoreResult.getCommitted(false)).toEqual({ sessionId = "session-1", requestId = "req-1" })
		sendOwnRequest(SduiAdapterModule, CommittingDefinitionResult.data.request, nil, true)
		ExpectFunction(CommittingStoreResult.getCommitted(false)).toEqual({ sessionId = "session-3" })
	end)
	ItFunction("SHOULD adopt the engine's prefetch session id only while nothing is committed", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), committingStore (copy), committingDefinition (copy), CreateSduiAdapterModule (upval), sendOwnRequest (copy), ExpectFunction (upval)
		local CallbackResult = Callback({
			flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
			prefetchSessionIds = { Home = "prefetched" }
		})
		InstallTestEnvironmentModule()
		local CommittingStoreResult, CommittingStoreResult2 = committingStore()
		local Home = committingDefinition(CommittingStoreResult, "Home")
		local SduiAdapterModule = CreateSduiAdapterModule(Home)
		sendOwnRequest(SduiAdapterModule, Home.data.request, "req-1", true)
		ExpectFunction(CommittingStoreResult2).toEqual({ "prefetched" })
		ExpectFunction(CommittingStoreResult.getCommitted(false)).toEqual({ sessionId = "prefetched", requestId = "req-1" })
		sendOwnRequest(SduiAdapterModule, Home.data.request, "req-2", true)
		ExpectFunction(CommittingStoreResult2).toEqual({ "prefetched" })
		ExpectFunction(CommittingStoreResult.getCommitted(false)).toEqual({ sessionId = "session-1", requestId = "req-2" })
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "prefetch" and call.method == "popPendingSessionId" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)