local Parent = script:FindFirstAncestor("Realtime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeConnectivityServiceModule = require(Parent.Dev.RealtimeDev.createFakeConnectivityService)
local CreateNetworkObserverModule = require(script.Parent.createNetworkObserver)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = nil
local Flag = false
JestGlobalsModule.afterAll(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _(p1)
	-- upvalues: v1 (ref), Flag (ref), Jest (copy)
	v1 = p1
	
	if not Flag then
		Flag = true
		local GetService = game.GetService
		Jest.spyOn(game, "GetService").mockImplementation(function(p2, p3)
			-- upvalues: v1 (upval), GetService (copy)
			if p3 ~= "ConnectivityService" then
				return GetService(p2, p3)
			end
			if v1 == nil then
				error("ConnectivityService is not available")
			end
			return v1
		end)
		
		return
	end
end

local function setup()
	-- upvalues: CreateFakeConnectivityServiceModule (copy), v1 (ref), Flag (ref), Jest (copy), SignalsModule (copy), CreateNetworkObserverModule (copy)
	local FakeConnectivityServiceModule = CreateFakeConnectivityServiceModule()
	v1 = FakeConnectivityServiceModule
	
	if not Flag then
		Flag = true
		local GetService = game.GetService
		Jest.spyOn(game, "GetService").mockImplementation(function(p1, p2)
			-- upvalues: v1 (upval), GetService (copy)
			if p2 ~= "ConnectivityService" then
				return GetService(p1, p2)
			end
			if v1 == nil then
				error("ConnectivityService is not available")
			end
			return v1
		end)
	end
	local Signal, Signal2 = SignalsModule.createSignal(Enum.ConnectionState.Connected)
	local NetworkObserverModule = CreateNetworkObserverModule(Signal)
	local List = {}
	
	return FakeConnectivityServiceModule, Signal2, NetworkObserverModule, List, (NetworkObserverModule.observe(function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end))
end

DescribeFunction("createNetworkObserver", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SignalsModule (copy), v1 (ref), Flag (ref), Jest (copy), CreateNetworkObserverModule (copy)
	ItFunction("reports the current state, then each NetworkStatus change", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Disconnected)
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Unknown)
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Connected)
		ExpectFunction(SetupResult4).toEqual({ "connected", "disconnected", "unknown", "connected" })
		SetupResult3.dispose()
	end)
	ItFunction("reads unknown while the engine's state is unavailable", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		SetupResult.setAvailable(false)
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Connected)
		ExpectFunction(SetupResult4).toEqual({ "connected", "unknown" })
		SetupResult3.dispose()
	end)
	ItFunction("reads unknown when there is no service", function()
		-- upvalues: SignalsModule (upval), v1 (upval), Flag (upval), Jest (upval), CreateNetworkObserverModule (upval), ExpectFunction (upval)
		local Signal = SignalsModule.createSignal(Enum.ConnectionState.Connected)
		v1 = nil
		
		if not Flag then
			Flag = true
			local GetServiceFunction = game.GetService
			Jest.spyOn(game, "GetService").mockImplementation(function(p1, p2)
				-- upvalues: v1 (upval), GetServiceFunction (copy)
				if p2 ~= "ConnectivityService" then
					return GetServiceFunction(p1, p2)
				end
				if v1 == nil then
					error("ConnectivityService is not available")
				end
				return v1
			end)
		end
		local NetworkObserverModule = CreateNetworkObserverModule(Signal)
		local List = {}
		NetworkObserverModule.observe(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		ExpectFunction(List).toEqual({ "unknown" })
		NetworkObserverModule.dispose()
	end)
	ItFunction("reports connected when the realtime connection returns, not while it stays Connected", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Disconnected)
		SetupResult2(Enum.ConnectionState.Disconnected)
		SetupResult2(Enum.ConnectionState.Connected)
		ExpectFunction(SetupResult4).toEqual({ "connected", "disconnected", "connected" })
		SetupResult3.dispose()
	end)
	ItFunction("stops reporting after the listener disconnects and after dispose", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4, SetupResult5 = setup()
		SetupResult5()
		SetupResult.setNetworkStatus(Enum.NetworkStatus.Disconnected)
		ExpectFunction(SetupResult4).toEqual({ "connected" })
		SetupResult3.dispose()
		ExpectFunction(SetupResult.listenerCount()).toBe(0)
	end)
end)