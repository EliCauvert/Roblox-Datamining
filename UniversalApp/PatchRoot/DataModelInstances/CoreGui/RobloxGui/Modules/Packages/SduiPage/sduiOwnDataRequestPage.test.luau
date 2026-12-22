local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeriveDataKeyModule = require(Parent.PageRuntime.deriveDataKey)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SignalsModule = require(Parent.Signals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local TemplateApiMessages = require(Parent.ServiceContractsProto).apppageplatform.templates.template_api_messages
local Frozen = table.freeze({
	name = "GetSduiTemplates",
	method = "POST",
	base = "apis",
	path = "/landing-page-api/v1/templates",
	bodyField = "message",
	encoding = "protobuf"
})
local Frozen1 = table.freeze({
	package = "apppageplatform.templates.template_api_messages",
	request = "GetTemplatesRequest",
	response = "GetTemplatesResponse"
})
local Frozen2 = table.freeze({
	name = "ProfileData",
	data = table.freeze({
		request = table.freeze({
			name = "GetProfile",
			method = "POST",
			base = "apis",
			path = "/profile-platform-api/v1/profiles/get",
			encoding = "json",
			timeoutSec = 600,
			body = table.freeze({
				profileId = table.freeze({ kind = "field", field = "profileId" }),
				profileType = table.freeze({ kind = "literal", value = "User" })
			})
		})
	})
})
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function installHost()
	-- upvalues: Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy)
	local CallbackResult = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
	Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	
	return CallbackResult
end

local function _(p1)
	local List = {}
	
	function p1.transport.request(Request, Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			request = Request,
			complete = function(Builderman)
				-- upvalues: Callback (copy)
				Callback({
					isOk = true,
					status = 200,
					body = Builderman,
					headers = {}
				})
			end,
			fail = function()
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 500, body = "", headers = {} })
			end,
			completeJson = function()
				-- upvalues: Callback (copy)
				Callback({
					isOk = true,
					status = 200,
					body = "{\"kill\":\"switch\"}",
					headers = { ["Content-Type"] = "application/json" }
				})
			end
		})
		
		return function() end
	end
	
	return List
end

local function sendTo(List, Pattern)
	for _, value in List do
		if string.find(value.request.url, Pattern, 1, true) then
			return value
		end
	end
	error(`no send to {Pattern}`)
end

local function templatesBytes()
	-- upvalues: TemplateApiMessages (copy)
	return buffer.fromstring(buffer.tostring(TemplateApiMessages.GetTemplatesResponse.jsonDecode({
		templates = {
			["header-1"] = {
				roblox_component = "Header",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { binding_path = "title" } }
					}
				}
			}
		},
		component_mappings = {
			{
				display_location = "DISPLAY_LOCATION_HOME_SORT_DETAIL",
				roblox_component_to_template_id = { Header = "header-1" }
			}
		}
	}):encode()))
end

local function dataBytes(PullName)
	return buffer.fromstring(`\{"displayName":"{PullName}","sections":["About","Friends"]}`)
end

local _ = function(p1)
	local Text = p1.config:read("text", false)
	
	return if Text then Text.data else nil
end

local function ownRequestPage(List1, List, p1)
	-- upvalues: Frozen (copy), Frozen1 (copy), Frozen2 (copy), CreatePageFunction (copy), DeriveDataKeyModule (copy), CreateSduiAdapterModule (copy)
	local Frozen3 = table.freeze({
		name = "Profile",
		route = "Profile",
		adapter = "sdui",
		data = { request = Frozen },
		requestOptions = {
			requestFields = { profileId = { routeParameter = "profileId" } }
		},
		sduiPage = {
			surfaceKey = "Profile",
			configKey = "Profile",
			enableTemplateCache = true,
			proto = Frozen1,
			templates = { displayLocation = "DISPLAY_LOCATION_HOME_SORT_DETAIL" },
			dataRequest = Frozen2
		}
	})
	local config = { profileId = p1 or "156" }
	
	return CreatePageFunction({
		definition = Frozen3,
		key = DeriveDataKeyModule(Frozen3, config),
		adapter = CreateSduiAdapterModule(Frozen3, {
			beforePageBuild = function(p2)
				-- upvalues: List1 (copy)
				table.insert(List1, `beforePageBuild {p2.displayName}`)
			end,
			buildEntry = function(Callback, p2)
				-- upvalues: List1 (copy)
				local CallbackResult = Callback(false)
				table.insert(List1, `buildEntry {p2.profileId}`)
				
				return {
					robloxComponentType = "Header",
					identifier = "profile_feed",
					componentInputData = { title = CallbackResult.displayName }
				}
			end,
			onEntryFailed = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		}, config)
	})
end

local LoadTimerModule = require(Parent.PageRuntime.LoadTimer)
local CreateFunction = LoadTimerModule.create
local List1 = {}
BeforeEachFunction(function()
	-- upvalues: List1 (copy), LoadTimerModule (copy), CreateFunction (copy)
	table.clear(List1)
	
	function LoadTimerModule.create(...)
		-- upvalues: CreateFunction (upval), List1 (upval)
		local CreateResult = CreateFunction(...)
		table.insert(List1, CreateResult)
		
		return CreateResult
	end
end)
AfterEachFunction(function()
	-- upvalues: LoadTimerModule (copy), CreateFunction (copy)
	LoadTimerModule.create = CreateFunction
end)

local function timerStatuses()
	-- upvalues: List1 (copy)
	local List = {}
	
	for _, value in List1 do
		local RequestStatus = value.get("requestStatus")
		
		if RequestStatus ~= nil then
			table.insert(List, RequestStatus)
		end
	end
	return List
end

DescribeFunction("SDUI Template API page with its own data request", function()
	-- upvalues: ItFunction (copy), installHost (copy), ownRequestPage (copy), ExpectFunction (copy), List (copy), SignalsModule (copy), sendTo (copy), templatesBytes (copy), dataBytes (copy), GetSduiLoggerFunction (copy), timerStatuses (copy), SduiPageTelemetryModule (copy), GetSduiRetryPolicyFunction (copy)
	ItFunction("SHOULD send and show each entry's own data when two entries have other route values", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local _156 = ownRequestPage({}, {}, "156")
		local _157 = ownRequestPage({}, {}, "157")
		_156.load()
		_157.load()
		local Bodies = {}
		
		for _, value in List do
			if string.find(value.request.url, "/profile-platform-api/v1/profiles/get", 1, true) then
				table.insert(Bodies, value.request.body)
			end
		end
		ExpectFunction(#Bodies).toBe(2)
		ExpectFunction((string.find(Bodies[1], "\"profileId\":\"156\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(Bodies[2], "\"profileId\":\"157\"", 1, true))).never.toBeNil()
	end)
	ItFunction("SHOULD send both requests at once and resolve with the entry built from the data once both are in", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), List (upval), SignalsModule (upval), ExpectFunction (upval), sendTo (upval), templatesBytes (upval), dataBytes (upval)
		local List1 = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List1 (copy)
			table.insert(List1, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local t1 = {}
		local OwnRequestPageResult = ownRequestPage(t, t1)
		local DataResult = nil
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: OwnRequestPageResult (copy), DataResult (ref)
			if OwnRequestPageResult.uiStatus(p1) == "Resolved" and DataResult == nil then
				DataResult = OwnRequestPageResult.data(false)
			end
		end))
		OwnRequestPageResult.load()
		ExpectFunction(#List1).toBe(2)
		local Templates = sendTo(List1, "/landing-page-api/v1/templates")
		local Get = sendTo(List1, "/profile-platform-api/v1/profiles/get")
		ExpectFunction(Get.request.method).toBe("POST")
		ExpectFunction((string.find(Get.request.body, "\"profileId\":\"156\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(Get.request.body, "\"profileType\":\"User\"", 1, true))).never.toBeNil()
		Templates.complete(templatesBytes())
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Loading")
		ExpectFunction(OwnRequestPageResult.data(false)).toBeNil()
		ExpectFunction(t).toEqual({})
		Get.complete(dataBytes("Builderman"))
		assert(DataResult, "the page resolved")
		local ProfileProfileFeed = DataResult.entries.Profile_profile_feed
		ExpectFunction(ProfileProfileFeed).never.toBeNil()
		local Text = ProfileProfileFeed.config:read("text", false)
		ExpectFunction(if Text then Text.data else nil).toBe("Builderman")
		ExpectFunction(t).toEqual({ "beforePageBuild Builderman", "buildEntry 156" })
		ExpectFunction(t1).toEqual({})
	end)
	ItFunction("SHOULD wait Loading while only the data is in", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), dataBytes (upval), ExpectFunction (upval), templatesBytes (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local OwnRequestPageResult = ownRequestPage({}, {})
		OwnRequestPageResult.load()
		sendTo(List, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Loading")
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
	end)
	ItFunction("SHOULD re-send both requests on a pull and build again from the new data", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), templatesBytes (upval), dataBytes (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local OwnRequestPageResult = ownRequestPage({}, {})
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
		OwnRequestPageResult.refresh({ cause = "pull" })
		ExpectFunction(#List).toBe(4)
		local list = { List[3], List[4] }
		sendTo(list, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(list, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderwoman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
		local Text = OwnRequestPageResult.data(false).entries.Profile_profile_feed.config:read("text", false)
		ExpectFunction(if Text then Text.data else nil).toBe("Builderwoman")
	end)
	ItFunction("SHOULD release each pull's effects when it settles (live effects flat across pulls)", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), SignalsModule (upval), List (upval), sendTo (upval), templatesBytes (upval), dataBytes (upval), ExpectFunction (upval)
		local List1 = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List1 (copy)
			table.insert(List1, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local OwnRequestPageResult = ownRequestPage({}, {})
		local CreateSignalFunction = SignalsModule.createSignal
		local CreateEffectFunction = SignalsModule.createEffect
		table.insert(List, function()
			-- upvalues: SignalsModule (copy), CreateSignalFunction (copy), CreateEffectFunction (copy)
			SignalsModule.createSignal = CreateSignalFunction
			SignalsModule.createEffect = CreateEffectFunction
		end)
		local Count = 0
		local Count1 = 0
		local Count2 = 0
		
		function SignalsModule.createSignal(...)
			-- upvalues: Count1 (ref), CreateSignalFunction (copy)
			Count1 += 1
			
			return CreateSignalFunction(...)
		end
		
		function SignalsModule.createEffect(...)
			-- upvalues: CreateEffectFunction (copy), Count (ref), Count2 (ref)
			local Effect = CreateEffectFunction(...)
			Count += 1
			Count2 += 1
			local Flag = false
			
			return function(...)
				-- upvalues: Flag (ref), Count (upval), Effect (copy)
				if not Flag then
					Flag = true
					Count -= 1
				end
				return Effect(...)
			end
		end
		
		OwnRequestPageResult.load()
		sendTo(List1, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List1, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
		local Count3: number = Count
		local t = {}
		local t1 = {}
		local t2 = {}
		
		for i = 1, 10 do
			local Count4: number = Count1
			local Count5: number = Count2
			OwnRequestPageResult.refresh({ cause = "pull" })
			local list = { List1[#List1 - 1], List1[#List1] }
			sendTo(list, "/landing-page-api/v1/templates").complete(templatesBytes())
			sendTo(list, "/profile-platform-api/v1/profiles/get").complete(dataBytes(`Pull {i}`))
			ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
			t[i] = Count
			t1[i] = Count1 - Count4
			t2[i] = Count2 - Count5
		end
		for i1 = 1, 10 do
			ExpectFunction(t1[i1]).toBe(t1[1])
			ExpectFunction(t2[i1]).toBe(t2[1])
			ExpectFunction(t[i1]).toBe(Count3)
		end
		ExpectFunction(t2[1]).toBeGreaterThan(0)
		ExpectFunction(t1[1]).toBe(1)
		ExpectFunction(t2[1]).toBe(2)
		ExpectFunction(Count3).toBe(0)
	end)
	ItFunction("SHOULD report FailedToDecodeResponse once when the data request failed and the template call answers a 2xx JSON body", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), ExpectFunction (upval), GetSduiLoggerFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local OwnRequestPageResult = ownRequestPage({}, {})
		OwnRequestPageResult.load()
		sendTo(List, "/profile-platform-api/v1/profiles/get").fail()
		sendTo(List, "/landing-page-api/v1/templates").completeJson()
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		local Count = 0
		
		for _, call in GetSduiLoggerFunction().reportError.mock.calls do
			if call[1] == "FailedToDecodeResponse" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD show the error state with reason data when the data request fails, and retry both", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), templatesBytes (upval), ExpectFunction (upval), timerStatuses (upval), dataBytes (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local OwnRequestPageResult = ownRequestPage({}, t)
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List, "/profile-platform-api/v1/profiles/get").fail()
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "data" })
		ExpectFunction((timerStatuses())).toEqual({ "FailedToLoad" })
		OwnRequestPageResult.refresh({ cause = "retry" })
		ExpectFunction(#List).toBe(4)
		local list = { List[3], List[4] }
		sendTo(list, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(list, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
		ExpectFunction(t).toEqual({ "data" })
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD count the data request's outcome under its own endpoint and the template call's under the Template API's", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), SduiPageTelemetryModule (upval), sendTo (upval), templatesBytes (upval), ExpectFunction (upval), dataBytes (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local OwnRequestPageResult = ownRequestPage({}, {})
		
		local function outcomes()
			-- upvalues: InstallHostResult (copy), SduiPageTelemetryModule (upval)
			local List = {}
			
			for _, value in InstallHostResult.recorded.telemetry do
				local CustomFields = if value.data then value.data.customFields else nil
				
				if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome and CustomFields then
					table.insert(List, `{CustomFields.outcome} {CustomFields.endpoint}`)
				end
			end
			table.sort(List)
			
			return List
		end
		
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List, "/profile-platform-api/v1/profiles/get").fail()
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction((outcomes())).toEqual({
			"failure apis.roblox.com/profile-platform-api/v1/profiles/get",
			"success apis.roblox.com/landing-page-api/v1/templates"
		})
		OwnRequestPageResult.refresh({ cause = "retry" })
		local list = { List[3], List[4] }
		sendTo(list, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(list, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Resolved")
		ExpectFunction((outcomes())).toEqual({
			"failure apis.roblox.com/profile-platform-api/v1/profiles/get",
			"success apis.roblox.com/landing-page-api/v1/templates",
			"success apis.roblox.com/landing-page-api/v1/templates",
			"success apis.roblox.com/profile-platform-api/v1/profiles/get"
		})
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report reason data when the data request is slower than the page's timeout", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), templatesBytes (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval), timerStatuses (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local OwnRequestPageResult = ownRequestPage({}, t)
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		InstallHostResult.advance(GetSduiRetryPolicyFunction().getFetchTimeoutSec() + 1)
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "data" })
		ExpectFunction((timerStatuses())).toEqual({ "FailedToLoad" })
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report reason data and mark the timer FailedToLoad when the data request resolves with no body (an empty answer)", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), templatesBytes (upval), ExpectFunction (upval), timerStatuses (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local OwnRequestPageResult = ownRequestPage({}, t)
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List, "/profile-platform-api/v1/profiles/get").complete(buffer.fromstring("null"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "data" })
		ExpectFunction((timerStatuses())).toEqual({ "FailedToLoad" })
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report reason templates when the template request fails and the data is still out", function()
		-- upvalues: installHost (upval), ownRequestPage (upval), sendTo (upval), dataBytes (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local OwnRequestPageResult = ownRequestPage({}, t)
		OwnRequestPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").fail()
		sendTo(List, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(OwnRequestPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "templates" })
		InstallHostResult.takeReportedErrors()
	end)
end)
local Frozen3 = table.freeze({
	name = "GetLanding",
	method = "POST",
	base = "apis",
	path = "/profile-platform-api/v1/profiles/get",
	encoding = "json",
	body = table.freeze({
		profileId = table.freeze({ kind = "field", field = "profileId" }),
		sessionId = table.freeze({ kind = "field", field = "sessionId" }),
		squadId = table.freeze({ kind = "field", field = "squadId" }),
		surface = table.freeze({ kind = "field", field = "surface" })
	})
})

local function fieldsPage(Entry1, Entry, List, Commit)
	-- upvalues: Frozen (copy), Frozen1 (copy), Frozen3 (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy)
	local Frozen2 = table.freeze({
		name = "Landing",
		route = "Landing",
		adapter = "sdui",
		data = { request = Frozen },
		requestOptions = {
			requestFields = {
				profileId = { routeParameter = "profileId" },
				sessionId = { session = true },
				squadId = { owned = true },
				surface = { literal = "Landing" }
			},
			session = {
				rotation = "perSend",
				commit = if Commit then { requestIdField = "requestId" } else nil,
				getStore = function()
					-- upvalues: Entry1 (copy), Commit (copy)
					return {
						get = function(): string
							-- upvalues: Entry1 (upval)
							return `session-{Entry1[1]}`
						end,
						refresh = function(): string
							-- upvalues: Entry1 (upval)
							Entry1[1] += 1
							
							return `session-{Entry1[1]}`
						end,
						commit = Commit,
						adopt = function(): boolean
							return true
						end,
						getCommitted = function()
							return nil
						end
					}
				end
			}
		},
		sduiPage = {
			surfaceKey = "Landing",
			configKey = "Landing",
			proto = Frozen1,
			templates = { displayLocation = "DISPLAY_LOCATION_HOME_SORT_DETAIL" },
			dataRequest = table.freeze({
				name = "LandingData",
				data = table.freeze({ request = Frozen3 })
			})
		}
	})
	
	return CreatePageFunction({
		definition = Frozen2,
		adapter = CreateSduiAdapterModule(Frozen2, {
			requestFields = function(_, p1)
				-- upvalues: List (copy), Entry (copy)
				if List then
					table.insert(List, p1)
				end
				return { squadId = Entry[1] }
			end,
			buildEntry = function(Callback)
				return {
					robloxComponentType = "Header",
					identifier = "landing_feed",
					componentInputData = { title = Callback(false).displayName }
				}
			end,
			onEntryFailed = function() end
		}, { profileId = "156" })
	})
end

DescribeFunction("SDUI Template API page's declared request fields on its own data request", function()
	-- upvalues: ItFunction (copy), installHost (copy), fieldsPage (copy), sendTo (copy), ExpectFunction (copy), templatesBytes (copy), dataBytes (copy), DescribeFunction (copy), GetSduiLoggerFunction (copy)
	ItFunction("SHOULD fill the declared fields beside the route parameter and rotate the session once per send", function()
		-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), ExpectFunction (upval), templatesBytes (upval), dataBytes (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local list = { 0 }
		local FieldsPageResult = fieldsPage(list, { "squad-1" })
		FieldsPageResult.load()
		local Get = sendTo(List, "/profile-platform-api/v1/profiles/get")
		local Body = Get.request.body
		ExpectFunction((string.find(Body, "\"profileId\":\"156\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(Body, "\"sessionId\":\"session-1\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(Body, "\"squadId\":\"squad-1\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(Body, "\"surface\":\"Landing\"", 1, true))).never.toBeNil()
		ExpectFunction((string.find(sendTo(List, "/landing-page-api/v1/templates").request.body, "session-", 1, true))).toBeNil()
		ExpectFunction(list[1]).toBe(1)
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		Get.complete(dataBytes("Builderman"))
		ExpectFunction(FieldsPageResult.uiStatus(false)).toBe("Resolved")
		FieldsPageResult.refresh({ cause = "pull" })
		ExpectFunction((string.find(sendTo({ List[3], List[4] }, "/profile-platform-api/v1/profiles/get").request.body, "\"sessionId\":\"session-2\"", 1, true))).never.toBeNil()
		ExpectFunction(list[1]).toBe(2)
	end)
	ItFunction("SHOULD give the owned hook the send's cause, input and refresh flag", function()
		-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), templatesBytes (upval), dataBytes (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		local t = {}
		local FieldsPageResult = fieldsPage({ 0 }, { "squad-1" }, t)
		FieldsPageResult.load()
		sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
		sendTo(List, "/profile-platform-api/v1/profiles/get").complete(dataBytes("Builderman"))
		ExpectFunction(t[1].refresh).toBe(false)
		ExpectFunction(t[1].sessionId).toBe("session-1")
		FieldsPageResult.refresh({ cause = "pull", input = { tab = "games" } })
		ExpectFunction(t[2].cause).toBe("pull")
		ExpectFunction(t[2].input).toEqual({ tab = "games" })
		ExpectFunction(t[2].nextPage).toBe(false)
	end)
	ItFunction("SHOULD omit a declared field whose owned value is nil", function()
		-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
				complete = function(Builderman)
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = Builderman,
						headers = {}
					})
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end
			})
			
			return function() end
		end
		
		fieldsPage({ 0 }, {}).load()
		local Body = sendTo(List, "/profile-platform-api/v1/profiles/get").request.body
		ExpectFunction((string.find(Body, "squadId", 1, true))).toBeNil()
		ExpectFunction((string.find(Body, "\"profileId\":\"156\"", 1, true))).never.toBeNil()
	end)
	DescribeFunction("data.session.commit", function()
		-- upvalues: ItFunction (upval), installHost (upval), fieldsPage (upval), sendTo (upval), templatesBytes (upval), ExpectFunction (upval), GetSduiLoggerFunction (upval)
		local function bodyWithRequestId(p1)
			return buffer.fromstring(`\{"displayName":"x","requestId":"{p14}"}`)
		end
		
		ItFunction("SHOULD commit the sent session id with the data response's request id when the request settles ok", function()
			-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), templatesBytes (upval), bodyWithRequestId (copy), ExpectFunction (upval)
			local List = {}
			
			installHost().transport.request = function(Request, Callback)
				-- upvalues: List (copy)
				table.insert(List, {
					request = Request,
					complete = function(Builderman)
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = Builderman,
							headers = {}
						})
					end,
					fail = function()
						-- upvalues: Callback (copy)
						Callback({ isOk = true, status = 500, body = "", headers = {} })
					end,
					completeJson = function()
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = "{\"kill\":\"switch\"}",
							headers = { ["Content-Type"] = "application/json" }
						})
					end
				})
				
				return function() end
			end
			
			local Config = nil
			fieldsPage({ 0 }, { "squad-1" }, nil, function(RequestId, SentSessionId): boolean
				-- upvalues: Config (ref)
				Config = { requestId = RequestId, sentSessionId = SentSessionId }
				
				return true
			end).load()
			sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
			sendTo(List, "/profile-platform-api/v1/profiles/get").complete(bodyWithRequestId("r1"))
			ExpectFunction(Config).toEqual({ requestId = "r1", sentSessionId = "session-1" })
		end)
		ItFunction("SHOULD leave the committed session unchanged when the data request fails", function()
			-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), templatesBytes (upval), ExpectFunction (upval)
			local List = {}
			
			installHost().transport.request = function(Request, Callback)
				-- upvalues: List (copy)
				table.insert(List, {
					request = Request,
					complete = function(Builderman)
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = Builderman,
							headers = {}
						})
					end,
					fail = function()
						-- upvalues: Callback (copy)
						Callback({ isOk = true, status = 500, body = "", headers = {} })
					end,
					completeJson = function()
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = "{\"kill\":\"switch\"}",
							headers = { ["Content-Type"] = "application/json" }
						})
					end
				})
				
				return function() end
			end
			
			local Config = nil
			fieldsPage({ 0 }, { "squad-1" }, nil, function(RequestId, SentSessionId): boolean
				-- upvalues: Config (ref)
				Config = { requestId = RequestId, sentSessionId = SentSessionId }
				
				return true
			end).load()
			sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
			sendTo(List, "/profile-platform-api/v1/profiles/get").fail()
			ExpectFunction(Config).toBeNil()
		end)
		ItFunction("SHOULD report a commit that throws and still show the response", function()
			-- upvalues: installHost (upval), fieldsPage (upval), sendTo (upval), templatesBytes (upval), bodyWithRequestId (copy), ExpectFunction (upval), GetSduiLoggerFunction (upval)
			local List = {}
			
			installHost().transport.request = function(Request, Callback)
				-- upvalues: List (copy)
				table.insert(List, {
					request = Request,
					complete = function(Builderman)
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = Builderman,
							headers = {}
						})
					end,
					fail = function()
						-- upvalues: Callback (copy)
						Callback({ isOk = true, status = 500, body = "", headers = {} })
					end,
					completeJson = function()
						-- upvalues: Callback (copy)
						Callback({
							isOk = true,
							status = 200,
							body = "{\"kill\":\"switch\"}",
							headers = { ["Content-Type"] = "application/json" }
						})
					end
				})
				
				return function() end
			end
			
			local FieldsPageResult = fieldsPage({ 0 }, { "squad-1" }, nil, function()
				error("commit failed")
			end)
			FieldsPageResult.load()
			sendTo(List, "/landing-page-api/v1/templates").complete(templatesBytes())
			sendTo(List, "/profile-platform-api/v1/profiles/get").complete(bodyWithRequestId("r1"))
			ExpectFunction(FieldsPageResult.uiStatus(false)).toBe("Resolved")
			ExpectFunction(GetSduiLoggerFunction().reportError.mock.calls).never.toEqual({})
		end)
	end)
end)