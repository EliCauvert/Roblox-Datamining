local NotificationsHeaderWidget = script:FindFirstAncestor("NotificationsHeaderWidget")
local Parent = NotificationsHeaderWidget.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local Restricted = {}
local NotRestricted = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), NotRestricted (ref), Restricted (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: NotRestricted (upval), Restricted (upval), GetServiceFunction (upval)
		if p1 ~= "ThirdPartyUserService" then
			return GetServiceFunction(game, p1)
		end
		if NotRestricted == Restricted then
			error("service lookup failed")
		end
		return NotRestricted
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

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
				Connect = function(_, Value)
					-- upvalues: List (upval)
					table.insert(List, Value)
					
					return {
						Disconnect = function()
							-- upvalues: List (upval), Value (copy)
							table.remove(List, table.find(List, Value))
						end
					}
				end
			}
		end,
		listenerCount = function(): number
			-- upvalues: List (copy)
			return #List
		end
	}
	
	function config.set(Name)
		-- upvalues: config (copy), List (copy)
		config.FriendCommunicationRestrictionStatus = { Name = Name }
		
		for _, value in table.clone(List) do
			value()
		end
	end
	
	return config
end

local function restricted()
	-- upvalues: Callback (copy), NotificationsHeaderWidget (copy)
	Callback()
	
	return require(NotificationsHeaderWidget.Generated.StateStores.FriendRestrictionStateStore).get().getRestricted(false)
end

local function FriendRestrictionDriver()
	-- upvalues: Callback (copy), NotificationsHeaderWidget (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local CreateResult = require(NotificationsHeaderWidget.Generated.StateStores.FriendRestrictionStateStore).create(CallbackResult)
	
	return require(NotificationsHeaderWidget.FriendRestrictionDriver)({ store = CreateResult }), CreateResult
end

AfterEachFunction(function()
	-- upvalues: NotRestricted (ref)
	NotRestricted = nil
end)
ItFunction("SHOULD read the status into the store: Unknown and Restricted are restricted, NotRestricted is not", function()
	-- upvalues: NotRestricted (ref), createThirdPartyUserService (copy), FriendRestrictionDriver (copy), ExpectFunction (copy)
	for _, value in {
		{ "Unknown", true },
		{ "Restricted", true },
		{ "NotRestricted", false }
	} do
		local v1 = value[2]
		NotRestricted = createThirdPartyUserService(value[1])
		local FriendRestrictionDriverResult, FriendRestrictionDriverResult2 = FriendRestrictionDriver()
		local StartResult: () -> () = FriendRestrictionDriverResult.start()
		ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(v1)
		StartResult()
	end
end)
ItFunction("SHOULD follow a status change and stop listening when stopped", function()
	-- upvalues: NotRestricted (ref), createThirdPartyUserService (copy), FriendRestrictionDriver (copy), ExpectFunction (copy)
	NotRestricted = createThirdPartyUserService("NotRestricted")
	local FriendRestrictionDriverResult, FriendRestrictionDriverResult2 = FriendRestrictionDriver()
	local StartResult: () -> () = FriendRestrictionDriverResult.start()
	ExpectFunction(NotRestricted.listenerCount()).toBe(1)
	NotRestricted.set("Restricted")
	ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(true)
	NotRestricted.set("NotRestricted")
	ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(false)
	StartResult()
	ExpectFunction(NotRestricted.listenerCount()).toBe(0)
end)
ItFunction("SHOULD not restrict when there is no ThirdPartyUserService or it lacks chat restriction support", function()
	-- upvalues: FriendRestrictionDriver (copy), ExpectFunction (copy), NotRestricted (ref), createThirdPartyUserService (copy)
	local FriendRestrictionDriverResult, FriendRestrictionDriverResult2 = FriendRestrictionDriver()
	FriendRestrictionDriverResult.start()()
	ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(false)
	NotRestricted = createThirdPartyUserService("Restricted", false)
	FriendRestrictionDriverResult.start()()
	ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(false)
end)
ItFunction("SHOULD not restrict, and not throw, when looking up ThirdPartyUserService throws", function()
	-- upvalues: NotRestricted (ref), Restricted (copy), FriendRestrictionDriver (copy), ExpectFunction (copy)
	NotRestricted = Restricted
	local FriendRestrictionDriverResult, FriendRestrictionDriverResult2 = FriendRestrictionDriver()
	
	local function StartResult() end
	
	ExpectFunction(function()
		-- upvalues: StartResult (ref), FriendRestrictionDriverResult (copy)
		StartResult = FriendRestrictionDriverResult.start()
	end).never.toThrow()
	ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(false)
	StartResult()
end)
ItFunction("SHOULD not restrict, and not throw, when the service's support check or status read throws, and keeps the status read when subscribing throws", function()
	-- upvalues: NotRestricted (ref), createThirdPartyUserService (copy), FriendRestrictionDriver (copy), ExpectFunction (copy)
	for _, value in {
		{
			function(p1)
				function p1.IsChatRestrictionSupported()
					error("support check failed")
				end
			end,
			false
		},
		{
			function(p1)
				p1.FriendCommunicationRestrictionStatus = nil
			end,
			false
		},
		{
			function(p1)
				function p1.GetPropertyChangedSignal()
					error("subscribe failed")
				end
			end,
			true
		}
	} do
		NotRestricted = createThirdPartyUserService("Restricted")
		value[1](NotRestricted)
		local FriendRestrictionDriverResult, FriendRestrictionDriverResult2 = FriendRestrictionDriver()
		
		local function StartResult() end
		
		ExpectFunction(function()
			-- upvalues: StartResult (ref), FriendRestrictionDriverResult (copy)
			StartResult = FriendRestrictionDriverResult.start()
		end).never.toThrow()
		ExpectFunction(FriendRestrictionDriverResult2.getRestricted(false)).toBe(value[2])
		StartResult()
	end
end)
ItFunction("SHOULD keep a status that stays restricted across a user change", function()
	-- upvalues: Callback (copy), NotRestricted (ref), createThirdPartyUserService (copy), NotificationsHeaderWidget (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	NotRestricted = createThirdPartyUserService("Restricted")
	local CreateResult = require(NotificationsHeaderWidget.Generated.StateStores.FriendRestrictionStateStore).create(CallbackResult)
	require(NotificationsHeaderWidget.FriendRestrictionDriver)({ store = CreateResult }).start()
	CallbackResult.set.userId(1)
	CallbackResult.set.userId(2)
	ExpectFunction(CreateResult.getRestricted(false)).toBe(true)
end)
ItFunction("SHOULD start with the host's store on its first read", function()
	-- upvalues: NotRestricted (ref), createThirdPartyUserService (copy), ExpectFunction (copy), restricted (copy)
	NotRestricted = createThirdPartyUserService("Restricted")
	ExpectFunction(restricted()).toBe(true)
end)