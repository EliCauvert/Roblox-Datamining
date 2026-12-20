local Parent = script:FindFirstAncestor("Data").Parent
local CreateDataCacheModule = require(script.Parent.createDataCache)
local CreateDataResolverModule = require(script.Parent.createDataResolver)
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _()
	-- upvalues: PromiseModule (copy)
	local List = {}
	
	return List, function(List)
		-- upvalues: List (copy), PromiseModule (upval)
		local config = { ids = {} }
		
		for i in List do
			table.insert(config.ids, i)
		end
		table.sort(config.ids)
		table.insert(List, config)
		
		return PromiseModule.new(function(Resolve, Reject)
			-- upvalues: config (copy)
			config.resolve = Resolve
			config.reject = Reject
		end)
	end
end

local function setup(p1, p2)
	-- upvalues: DefaultHostFlagsModule (copy), CreateFakeHostModule (copy), PromiseModule (copy), CreateDataCacheModule (copy), CreateDataResolverModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	local P4 = p2 or {}
	for i, value in P4 do
		DefaultHostFlagsModuleResult[i] = value
	end
	local FakeHostModule = CreateFakeHostModule({ flags = DefaultHostFlagsModuleResult })
	local List = {}
	
	local function fetchData(List)
		-- upvalues: List (copy), PromiseModule (upval)
		local config = { ids = {} }
		
		for i in List do
			table.insert(config.ids, i)
		end
		table.sort(config.ids)
		table.insert(List, config)
		
		return PromiseModule.new(function(Resolve, Reject)
			-- upvalues: config (copy)
			config.resolve = Resolve
			config.reject = Reject
		end)
	end
	
	local DataCacheModule = CreateDataCacheModule(FakeHostModule, { shouldObserveLocalUser = false })
	local config = { cache = DataCacheModule, fetchData = fetchData }
	local P3 = p1 or {}
	for i1, value1 in P3 do
		config[i1] = value1
	end
	return FakeHostModule, CreateDataResolverModule(FakeHostModule, config), List, DataCacheModule
end

DescribeFunction("createDataResolver", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("takes the default batch size from the host flag", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(nil, { FIntLuaAppDataHydrationDefaultBatchSize = 2 })
		SetupResult2.getAndFetchItems({ "1", "2", "3" })
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(#SetupResult3[1].ids).toBe(2)
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction(#SetupResult3[2].ids).toBe(1)
	end)
	ItFunction("takes the default queue delay from the host flag", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(nil, { FIntLuaAppDataHydrationQueueProcessDelaySec = 5 })
		SetupResult2.getAndFetchItem("1")
		SetupResult.advance(4)
		ExpectFunction(#SetupResult3).toBe(0)
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("takes the default request timeout from the host flag", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(nil, { FIntLuaAppDataHydrationDefaultRequestTimeoutSec = 10 })
		local _1AndFetchItem = SetupResult2.getAndFetchItem("1")
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult.advance(9)
		ExpectFunction(_1AndFetchItem.status()).toBe("NotReady")
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchItem.status()).toBe("Failed")
	end)
	ItFunction("batches misses into one fetch after the queue delay", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local AndFetchItems = SetupResult2.getAndFetchItems({ "1", "2" })
		SetupResult2.getAndFetchItem("3")
		ExpectFunction(#SetupResult3).toBe(0)
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(SetupResult3[1].ids).toEqual({ "1", "2", "3" })
		SetupResult3[1].resolve({ ["1"] = "a", ["2"] = "b", ["3"] = "c" })
		ExpectFunction(AndFetchItems["1"].data()).toBe("a")
		ExpectFunction(AndFetchItems["2"].status()).toBe("Ready")
	end)
	ItFunction("marks ids missing from the response as failed and retries them after the failure backoff", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local _1AndFetchItem = SetupResult2.getAndFetchItem("1")
		SetupResult.advance(1)
		SetupResult3[1].resolve({})
		ExpectFunction(_1AndFetchItem.status()).toBe("Failed")
		SetupResult2.getAndFetchItem("1")
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult.advance(59)
		SetupResult2.getAndFetchItem("1")
		ExpectFunction(_1AndFetchItem.status()).toBe("NotReady")
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(2)
	end)
	ItFunction("drops an in-flight response after refetchItem", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local _1AndFetchItem = SetupResult2.getAndFetchItem("1")
		SetupResult.advance(1)
		SetupResult2.refetchItem("1")
		SetupResult.advance(1)
		SetupResult3[1].resolve({ ["1"] = "before write" })
		ExpectFunction(_1AndFetchItem.data()).toBe(nil)
		SetupResult3[2].resolve({ ["1"] = "after write" })
		ExpectFunction(_1AndFetchItem.data()).toBe("after write")
	end)
	ItFunction("fences in-flight work and clears the cache when the user changes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local _1AndFetchItem = SetupResult2.getAndFetchItem("1")
		SetupResult.advance(1)
		SetupResult3[1].resolve({ ["1"] = "user1" })
		SetupResult2.fetchItem("1")
		SetupResult.advance(1)
		SetupResult.set.userId(2)
		SetupResult3[2].resolve({ ["1"] = "user1 late" })
		ExpectFunction(_1AndFetchItem.data()).toBe(nil)
		ExpectFunction(_1AndFetchItem.status()).toBe("NotReady")
		ExpectFunction(SetupResult2.getAccountResetGeneration()).toBe(1)
	end)
	ItFunction("lands a fetch started signed out when the user arrives for clear, and drops it for keep", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		for _, value in {
			{ identity = "clear", lands = "signed out" },
			{ identity = "keep", lands = nil }
		} do
			local SetupResult, SetupResult2, SetupResult3 = setup({ identity = value.identity })
			SetupResult.set.userId(nil)
			local _1AndFetchItem = SetupResult2.getAndFetchItem("1")
			SetupResult.advance(1)
			SetupResult.set.userId(2)
			SetupResult3[1].resolve({ ["1"] = "signed out" })
			ExpectFunction(_1AndFetchItem.data()).toBe(value.lands)
		end
	end)
	ItFunction("defers a committed mutation until the racing fetch lands", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup({ canMutate = true })
		local _1OptimisticAndFetchItem = SetupResult2.getOptimisticAndFetchItem("1")
		SetupResult.advance(1)
		SetupResult2.setMutation("1", { liked = true })
		ExpectFunction(_1OptimisticAndFetchItem.data()).toEqual({ liked = true })
		SetupResult2.commitMutation("1")
		SetupResult3[1].resolve({ ["1"] = { liked = false, count = 3 } })
		ExpectFunction(SetupResult2.getCachedItem("1").data()).toEqual({ liked = true, count = 3 })
	end)
end)