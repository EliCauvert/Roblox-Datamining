local Parent = script:FindFirstAncestor("Data").Parent
local CryoModule = require(Parent.Cryo)
local CreateDataCacheModule = require(script.Parent.createDataCache)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("createDataCache time to live", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), CreateDataCacheModule (copy), ExpectFunction (copy), DescribeFunction (copy), CryoModule (copy)
	ItFunction("takes the default time to live and failed time to live from the host flags", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntLuaAppDefaultDataTtlSec = 10
		DefaultHostFlagsModuleResult.FIntLuaAppDefaultFailedDataTtlSec = 5
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local DataCacheModule = CreateDataCacheModule(CallbackResult)
		DataCacheModule.updateItem("1", "value")
		DataCacheModule.markItemsAsFailed({ "2" })
		CallbackResult.advance(9)
		local _, _1Item2 = DataCacheModule.getItem("1")
		ExpectFunction(_1Item2).toBe(false)
		CallbackResult.advance(1)
		local _, _1Item2_1 = DataCacheModule.getItem("1")
		ExpectFunction(_1Item2_1).toBe(true)
		local _, _2Item2 = DataCacheModule.getItem("2")
		ExpectFunction(_2Item2).toBe(true)
	end)
	ItFunction("keeps a stored copy filled over a failed entity not fresh, then fills only missing fields", function()
		-- upvalues: Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local DataCacheModule = CreateDataCacheModule((Callback()))
		DataCacheModule.markItemsAsFailed({ "1" })
		DataCacheModule.fillItems({ ["1"] = "stored" })
		local _1Item, _1Item2 = DataCacheModule.getItem("1")
		ExpectFunction(_1Item.data(false)).toBe("stored")
		ExpectFunction(_1Item2).toBe(true)
		DataCacheModule.fillItems({ ["1"] = "older" })
		ExpectFunction(DataCacheModule.getItem("1").data(false)).toBe("stored")
	end)
	ItFunction("a failed entity filled from a stored copy stays refetchable and a later live write replaces the filled fields", function()
		-- upvalues: Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local DataCacheModule = CreateDataCacheModule((Callback()))
		DataCacheModule.markItemsAsFailed({ "1" })
		DataCacheModule.fillItems({ ["1"] = { name = "stored", tag = "stored" } })
		ExpectFunction(select(2, DataCacheModule.getItem("1"))).toBe(true)
		DataCacheModule.updateItem("1", { name = "live" })
		local _1Item, _1Item2 = DataCacheModule.getItem("1")
		ExpectFunction(_1Item.data(false)).toEqual({ name = "live", tag = "stored" })
		ExpectFunction(_1Item2).toBe(false)
	end)
	ItFunction("a stored copy filled over a failed entity that was once fresh is stale for a staleTimeSec read", function()
		-- upvalues: Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local DataCacheModule = CreateDataCacheModule((Callback()))
		DataCacheModule.updateItem("1", { name = "live" })
		DataCacheModule.markItemsAsFailed({ "1" })
		DataCacheModule.fillItems({ ["1"] = { tag = "stored" } })
		ExpectFunction(select(2, DataCacheModule.getItem("1", nil, 60))).toBe(true)
	end)
	DescribeFunction("deleted fields", function()
		-- upvalues: ItFunction (upval), CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
		local function _(p1)
			return p1
		end
		
		ItFunction("keeps a field deleted by Cryo.None deleted when a stored copy fills", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			local DataCacheModule = CreateDataCacheModule(Callback())
			DataCacheModule.updateItem("1", { userVote = true, name = "live" })
			DataCacheModule.updateItem("1", { userVote = CryoModule.None })
			DataCacheModule.fillItems({
				["1"] = { userVote = false, name = "stored", tag = "stored" }
			})
			ExpectFunction(DataCacheModule.getItem("1").data(false)).toEqual({ name = "live", tag = "stored" })
		end)
		ItFunction("fills by the normal rules once a live write set the field again", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			local DataCacheModule = CreateDataCacheModule(Callback())
			DataCacheModule.updateItem("1", { userVote = CryoModule.None })
			DataCacheModule.updateItem("1", { userVote = true })
			DataCacheModule.fillItems({ ["1"] = { userVote = false, tag = "stored" } })
			ExpectFunction(DataCacheModule.getItem("1").data(false)).toEqual({ userVote = true, tag = "stored" })
			DataCacheModule.updateItem("1", { userVote = CryoModule.None })
			DataCacheModule.updateItem("1", { other = 1 })
			DataCacheModule.fillItems({ ["1"] = { userVote = false } })
			ExpectFunction(DataCacheModule.getItem("1").data(false)).toEqual({ other = 1, tag = "stored" })
		end)
		ItFunction("drops an id's deletion state once every deleted field is set again", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			local DataCacheModule = CreateDataCacheModule(Callback())
			DataCacheModule.updateItem("1", { userVote = CryoModule.None })
			DataCacheModule.updateItem("1", { userVote = true })
			local Dictionary = CryoModule.Dictionary
			local JoinFunction = Dictionary.join
			local Count = 0
			
			function Dictionary.join(...)
				-- upvalues: Count (ref), JoinFunction (copy)
				Count += 1
				
				return JoinFunction(...)
			end
			
			DataCacheModule.fillItems({ ["1"] = { tag = "stored" } })
			Dictionary.join = JoinFunction
			ExpectFunction(Count).toBe(1)
		end)
		ItFunction("keeps the deletion of a field outside fetchedFields across a replace", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			local DataCacheModule = CreateDataCacheModule(Callback(), { fetchedFields = { "name" } })
			DataCacheModule.updateItem("1", { name = "live", summary = "live" })
			DataCacheModule.updateItem("1", { summary = CryoModule.None })
			DataCacheModule.replaceItems({ ["1"] = { name = "fetched" } })
			DataCacheModule.fillItems({
				["1"] = { name = "stored", summary = "stored", tag = "stored" }
			})
			DataCacheModule.replaceItem("1", { name = "fetched again" })
			DataCacheModule.fillItems({ ["1"] = { summary = "stored" } })
			ExpectFunction(DataCacheModule.getItem("1").data(false)).toEqual({ name = "fetched again", tag = "stored" })
		end)
		ItFunction("forgets on a replace only the deletions of fields inside fetchedFields", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			for _, value in { "replaceItem", "replaceItems" } do
				local DataCacheModule = CreateDataCacheModule(Callback(), { fetchedFields = { "name", "other" } })
				DataCacheModule.updateItem("1", { name = "live", summary = "live" })
				DataCacheModule.updateItem("1", { name = CryoModule.None, summary = CryoModule.None })
				
				if value == "replaceItem" then
					DataCacheModule.replaceItem("1", { other = "fetched" })
				else
					DataCacheModule.replaceItems({ ["1"] = { other = "fetched" } })
				end
				DataCacheModule.fillItems({ ["1"] = { name = "stored", summary = "stored" } })
				ExpectFunction({ value, DataCacheModule.getItem("1").data(false) }).toEqual({ value, { other = "fetched", name = "stored" } })
			end
		end)
		ItFunction("forgets a deletion when the id is replaced, removed or cleared", function()
			-- upvalues: CreateDataCacheModule (upval), Callback (upval), CryoModule (upval), ExpectFunction (upval)
			local DataCacheModule = CreateDataCacheModule(Callback())
			
			for _, value in { "replace", "remove", "clear" } do
				DataCacheModule.updateItem("1", { userVote = true })
				DataCacheModule.updateItem("1", { userVote = CryoModule.None })
				
				if value == "replace" then
					DataCacheModule.replaceItem("1", { name = "new" })
				elseif value == "remove" then
					assert(DataCacheModule.removeItem)("1")
				else
					assert(DataCacheModule.clear)()
				end
				DataCacheModule.fillItems({ ["1"] = { userVote = false } })
				ExpectFunction(DataCacheModule.getItem("1").data(false).userVote).toBe(false)
				assert(DataCacheModule.removeItem)("1")
			end
		end)
	end)
end)
DescribeFunction("createDataCache fetchedFields", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateDataCacheModule (copy), ExpectFunction (copy)
	ItFunction("keeps every held key outside the fields the fetch fills on a replace", function()
		-- upvalues: Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local DataCacheModule = CreateDataCacheModule(Callback(), { fetchedFields = { "name", "genre" } })
		DataCacheModule.updateItems({
			["1"] = {
				name = "Hydrated",
				genre = "Obby",
				summary = "Kept",
				futureField = "Kept"
			}
		}, false)
		DataCacheModule.replaceItems({ ["1"] = table.freeze({ name = "Fetched" }) })
		ExpectFunction(DataCacheModule.getItem("1").data(false)).toEqual({ name = "Fetched", summary = "Kept", futureField = "Kept" })
	end)
	ItFunction("adds a table only to copy a frozen record that carries a held value; a store without fetchedFields adds none", function()
		-- upvalues: Callback (upval), CreateDataCacheModule (upval), ExpectFunction (upval)
		local function replaceCost(FetchedFields, p1, p2, p3)
			-- upvalues: Callback (upval), CreateDataCacheModule (upval)
			local DataCacheModule = CreateDataCacheModule(Callback(), { fetchedFields = FetchedFields })
			DataCacheModule.updateItems({ ["1"] = p2 }, false)
			local config = { name = "Fetched" }
			
			if p1 then
				table.freeze(config)
			end
			if p3 then
				DataCacheModule.replaceItem("1", config)
			else
				DataCacheModule.replaceItems({ ["1"] = config })
			end
			local DataResult = DataCacheModule.getItem("1").data(false)
			local Carried = 0
			
			for i in DataResult do
				if i ~= "name" then
					Carried += 1
				end
			end
			return {
				tables = if rawequal(DataResult, config) then 0 else 1,
				carried = Carried
			}
		end
		
		local config = { name = "Hydrated", summary = "Kept" }
		local FetchedFields = { "id", "name", "genre" }
		ExpectFunction({
			noFetchedFields = replaceCost(nil, false, config, false),
			noFetchedFieldsFrozen = replaceCost(nil, true, config, true),
			unfrozen = replaceCost(FetchedFields, false, config, false),
			unfrozenItem = replaceCost(FetchedFields, false, config, true),
			frozenCarrying = replaceCost(FetchedFields, true, config, false),
			frozenNothingHeld = replaceCost(FetchedFields, true, { name = "Hydrated" }, true)
		}).toEqual({
			noFetchedFields = { tables = 0, carried = 0 },
			noFetchedFieldsFrozen = { tables = 0, carried = 0 },
			unfrozen = { tables = 0, carried = 1 },
			unfrozenItem = { tables = 0, carried = 1 },
			frozenCarrying = { tables = 1, carried = 1 },
			frozenNothingHeld = { tables = 0, carried = 0 }
		})
	end)
end)