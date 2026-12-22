local Parent = script:FindFirstAncestor("Data").Parent
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Frozen = table.freeze({ "rootPlaceId", "maxPlayers" })

local function setup(Enabled)
	-- upvalues: Callback (copy), CreateEntityStoreModule (copy), PromiseModule (copy)
	local config = { fail = Enabled == true }
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	
	return CallbackResult, CreateEntityStoreModule(CallbackResult, {
		name = "Fields",
		cache = { timeToLiveSec = 10 },
		fetchData = function(List1)
			-- upvalues: List (copy), config (copy), PromiseModule (upval)
			local List2 = {}
			local t = {}
			
			for i in List1 do
				table.insert(List2, i)
				t[i] = { name = "fetched", rootPlaceId = "9" }
			end
			table.sort(List2)
			table.insert(List, List2)
			
			return if config.fail then PromiseModule.reject("offline") else PromiseModule.resolve(t)
		end
	}), List, config
end

DescribeFunction("getAndFetchFields", function()
	-- upvalues: ItFunction (copy), setup (copy), Frozen (copy), ExpectFunction (copy)
	ItFunction("SHOULD fetch an entity it has nothing for", function()
		-- upvalues: setup (upval), Frozen (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local _1AndFetchFields, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(true)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
		ExpectFunction(_1AndFetchFields.data(false)).toEqual({ name = "fetched", rootPlaceId = "9" })
	end)
	ItFunction("SHOULD NOT fetch an entity only filled when every needed field is present", function()
		-- upvalues: setup (upval), Frozen (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.updateMany({ ["1"] = { rootPlaceId = "9", maxPlayers = 20 } }, false)
		SetupResult2.fillMany({ ["2"] = { rootPlaceId = "8", maxPlayers = 10 } })
		local _, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		local _, _2AndFetchFields2 = SetupResult2.getAndFetchFields("2", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(false)
		ExpectFunction(_2AndFetchFields2).toBe(false)
		ExpectFunction(SetupResult3).toEqual({})
		local _, _12 = SetupResult2.get("1")
		ExpectFunction(_12).toBe(true)
	end)
	ItFunction("SHOULD fetch an entity only filled when a needed field is absent", function()
		-- upvalues: setup (upval), Frozen (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.updateMany({ ["1"] = { name = "hydrated", rootPlaceId = "9" } }, false)
		local _, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(true)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
	end)
	ItFunction("SHOULD NOT fetch a fresh entity whose needed field is nil: the fetch returned every field, so nil is null", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Frozen (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.getAndFetch("1")
		SetupResult.advance(1)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
		ExpectFunction(SetupResult2.get("1").data(false).maxPlayers).toBeNil()
		SetupResult.advance(8)
		local _, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(false)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
	end)
	ItFunction("SHOULD fetch a fetched entity once it has expired, whatever it holds", function()
		-- upvalues: setup (upval), Frozen (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.getAndFetch("1")
		SetupResult.advance(1)
		SetupResult2.updateMany({ ["1"] = { maxPlayers = 20 } }, false)
		SetupResult.advance(11)
		local _, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(true)
		ExpectFunction(SetupResult3).toEqual({ { "1" }, { "1" } })
	end)
	ItFunction("SHOULD report whether a fetch completed for the entity, past its expiry", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.updateMany({ ["1"] = { name = "filled" } }, false)
		local _1 = SetupResult2.isFetched("1")
		SetupResult2.getAndFetch("1")
		SetupResult.advance(1)
		local _1_1 = SetupResult2.isFetched("1")
		SetupResult.advance(11)
		ExpectFunction({
			_1,
			_1_1,
			SetupResult2.isFetched("1"),
			SetupResult2.isFetched("2")
		}).toEqual({ false, true, true, false })
	end)
	ItFunction("SHOULD keep isFetched through a failed refetch and a stored-copy fill", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult2.getAndFetch("1")
		SetupResult.advance(1)
		SetupResult4.fail = true
		SetupResult2.refetch("1"):catch(function() end)
		SetupResult.advance(1)
		SetupResult2.fillMany({ ["1"] = { name = "stored" } })
		ExpectFunction({
			SetupResult2.get("1").status(false),
			SetupResult2.isFetched("1")
		}).toEqual({ "Ready", true })
	end)
	ItFunction("SHOULD keep a failed fetch's backoff for an entity with no data", function()
		-- upvalues: setup (upval), Frozen (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(true)
		SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
		local _, _1AndFetchFields2 = SetupResult2.getAndFetchFields("1", Frozen)
		SetupResult.advance(1)
		ExpectFunction(_1AndFetchFields2).toBe(false)
		ExpectFunction(SetupResult3).toEqual({ { "1" } })
	end)
end)