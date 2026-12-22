local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local SignalsModule = require(Parent.Signals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
DefaultHostFlagsModuleResult.isSquadEnabled = true
local List = {}
Jest.mock(Squads.Log, function()
	-- upvalues: List (copy)
	return table.freeze({
		warning = function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end,
		debug = function() end,
		serialize = tostring,
		httpError = tostring
	})
end)
local ChatEligibilityDriverModule = require(Squads.ChatEligibilityDriver)
local GetServiceFunction = game.GetService
local v1 = nil
local v2 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), v2 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), v2 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 elseif p1 == "ThirdPartyUserService" then v2 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Tbl = {}
AfterEachFunction(function()
	-- upvalues: Tbl (copy)
	for _, value in Tbl do
		value()
	end
	table.clear(Tbl)
end)

local function createThirdPartyUserService(Name, Enabled)
	local List = {}
	local config = {
		FriendCommunicationRestrictionStatus = { Name = Name },
		IsChatRestrictionSupported = function(_): boolean
			-- upvalues: Enabled (copy)
			return Enabled ~= false
		end,
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: List (copy)
			return {
				Connect = function(_, p1)
					-- upvalues: List (upval)
					table.insert(List, p1)
					
					return { Disconnect = function() end }
				end
			}
		end
	}
	
	function config.set(Name)
		-- upvalues: config (copy), List (copy)
		config.FriendCommunicationRestrictionStatus = { Name = Name }
		
		for _, value in List do
			value()
		end
	end
	
	return config
end

local function setup(Name, p1, p2, Enabled)
	-- upvalues: Callback (copy), DefaultHostFlagsModuleResult (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), v2 (ref), createThirdPartyUserService (copy), Squads (copy), SignalsModule (copy), ChatEligibilityDriverModule (copy), Tbl (copy)
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		shouldStartHidden = p2 and p2.shouldStartHidden,
		shouldStartInExperience = p2 and p2.shouldStartInExperience
	})
	CallbackResult.set.userId(1)
	v1 = CreateFakeNotificationServiceModule()
	v2 = if Enabled == nil then createThirdPartyUserService(Name) elseif Enabled == false then nil else Enabled
	local Count = 0
	CallbackResult.respond(function(p3)
		-- upvalues: Count (ref)
		if string.find(p3.url, "platform-chat-api/v1/metadata", 1, true) then
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = "{\"isChatEnabled\":true}",
				headers = {}
			}
		else
			return { ok = false, status = 404, body = "", headers = {} }
		end
	end)
	local GetResult = require(Squads.Generated.StateStores.ChatEligibilityStateStore).get()
	Tbl[#Tbl + 1] = ChatEligibilityDriverModule({
		host = CallbackResult,
		chat = GetResult,
		getPreferredInput = SignalsModule.createSignal(p1)
	}).start()
	
	return {
		host = CallbackResult,
		chat = GetResult,
		requests = function()
			-- upvalues: Count (ref)
			return Count
		end
	}
end

DescribeFunction("ChatEligibility", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Tbl (copy), v2 (ref), v1 (ref), List (copy), createThirdPartyUserService (copy)
	ItFunction("is enabled once the metadata and a known status are both retrieved", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		ExpectFunction(NotRestricted.requests()).toBe(1)
		ExpectFunction(NotRestricted.chat.getIsRetrieved(false)).toBe(true)
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(true)
	end)
	ItFunction("reads Unknown as NotRestricted except on a directional-preferred client", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval), v2 (upval)
		local Unknown = setup("Unknown", "Pointer")
		ExpectFunction(Unknown.chat.getThirdPartyStatus(false)).toBe("NotRestricted")
		ExpectFunction(Unknown.chat.getIsChatEnabled(false)).toBe(true)
		
		for _, value in Tbl do
			value()
		end
		table.clear(Tbl)
		local Unknown1 = setup("Unknown", "Directional")
		ExpectFunction(Unknown1.chat.getThirdPartyStatus(false)).toBe("Unknown")
		ExpectFunction(Unknown1.chat.getIsRetrieved(false)).toBe(false)
		ExpectFunction(Unknown1.chat.getIsChatEnabled(false)).toBe(false)
		v2.set("NotRestricted")
		ExpectFunction(Unknown1.chat.getIsChatEnabled(false)).toBe(true)
	end)
	ItFunction("keeps its answer while the status reports Unknown again, and is disabled when restricted", function()
		-- upvalues: setup (upval), v2 (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Directional")
		v2.set("Unknown")
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(true)
		v2.set("Restricted")
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(false)
	end)
	ItFunction("clears its answer when the user changes (lua-apps' settings store keeps it, :30-38)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		ExpectFunction(NotRestricted.chat.getIsRetrieved(false)).toBe(true)
		NotRestricted.host.set.userId(nil)
		ExpectFunction(NotRestricted.chat.getIsRetrieved(false)).toBe(false)
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(false)
	end)
	ItFunction("retrieves again for the next user after an account switch with no sign-out between", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		NotRestricted.host.set.userId(2)
		NotRestricted.host.advance(0)
		ExpectFunction(NotRestricted.requests()).toBe(2)
		ExpectFunction(NotRestricted.chat.getIsRetrieved(false)).toBe(true)
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(true)
	end)
	ItFunction("sends nothing for a fast switch 1 -> 2 -> 1 until the delay, then applies the response", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		ExpectFunction(NotRestricted.requests()).toBe(1)
		NotRestricted.host.set.userId(2)
		NotRestricted.host.set.userId(1)
		ExpectFunction(NotRestricted.requests()).toBe(1)
		NotRestricted.host.advance(0)
		ExpectFunction(NotRestricted.requests()).toBe(2)
		ExpectFunction(NotRestricted.chat.getIsRetrieved(false)).toBe(true)
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(true)
	end)
	ItFunction("drops an earlier user's metadata response that lands after the next user's", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		local List = {}
		
		function NotRestricted.host.transport:request(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
		
		NotRestricted.host.set.userId(2)
		NotRestricted.host.advance(0)
		ExpectFunction(#List).toBe(1)
		NotRestricted.host.set.userId(1)
		NotRestricted.host.advance(0)
		ExpectFunction(#List).toBe(2)
		List[2]({
			ok = true,
			status = 200,
			body = "{\"isChatEnabled\":true}",
			headers = {}
		})
		task.wait()
		List[1]({
			ok = true,
			status = 200,
			body = "{\"isChatEnabled\":false}",
			headers = {}
		})
		task.wait()
		ExpectFunction(NotRestricted.chat.getIsChatEnabled(false)).toBe(true)
	end)
	ItFunction("fetches the metadata again only for a party privacy setting change", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		v1.fire("UserSettingsChanged", "{\"SettingsChanged\":[\"SomethingElse\"]}", "")
		ExpectFunction(NotRestricted.requests()).toBe(1)
		v1.fire("UserSettingsChanged", "{\"SettingsChanged\":[\"WhoCanUsePartyVoiceWithMe\"]}", "")
		ExpectFunction(NotRestricted.requests()).toBe(2)
	end)
	ItFunction("fetches the metadata once when the app pause ends, a setting change while paused being undelivered", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer")
		NotRestricted.host.emit("experienceJoin")
		v1.fire("UserSettingsChanged", "{\"SettingsChanged\":[\"WhoCanUsePartyChatWithMe\"]}", "")
		ExpectFunction(NotRestricted.requests()).toBe(1)
		NotRestricted.host.emit("experienceLeave")
		ExpectFunction(NotRestricted.requests()).toBe(2)
	end)
	ItFunction("stays paused after a show when built hidden in an experience, then refetches once on the leave", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval)
		local NotRestricted = setup("NotRestricted", "Pointer", { shouldStartHidden = true, shouldStartInExperience = true })
		NotRestricted.host.show()
		v1.fire("UserSettingsChanged", "{\"SettingsChanged\":[\"WhoCanUsePartyChatWithMe\"]}", "")
		local RequestsResult: number = NotRestricted.requests()
		NotRestricted.host.emit("experienceLeave")
		ExpectFunction(NotRestricted.requests()).toBe(RequestsResult + 1)
	end)
	ItFunction("reads the restriction as lifted, with no log, when the data model has no ThirdPartyUserService", function()
		-- upvalues: List (upval), setup (upval), ExpectFunction (upval)
		table.clear(List)
		local Unknown = setup("Unknown", "Directional", nil, false)
		task.wait()
		ExpectFunction(Unknown.chat.getThirdPartyStatus(false)).toBe("NotRestricted")
		ExpectFunction(Unknown.chat.getIsChatEnabled(false)).toBe(true)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("reads the restriction as lifted when the service does not support chat restrictions", function()
		-- upvalues: setup (upval), createThirdPartyUserService (upval), ExpectFunction (upval)
		local Restricted = setup("Restricted", "Pointer", nil, (createThirdPartyUserService("Restricted", false)))
		ExpectFunction(Restricted.chat.getThirdPartyStatus(false)).toBe("NotRestricted")
		ExpectFunction(Restricted.chat.getIsChatEnabled(false)).toBe(true)
	end)
end)