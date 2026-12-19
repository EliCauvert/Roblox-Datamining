local Parent = script:FindFirstAncestor("Data").Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local PromiseModule = require(Parent.Promise)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1)
	-- upvalues: Callback (copy), CreateEntityStoreModule (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	
	return CallbackResult, (CreateEntityStoreModule(CallbackResult, p1))
end

DescribeFunction("createEntityStore", function()
	-- upvalues: ItFunction (copy), PromiseModule (copy), Callback (copy), CreateEntityStoreModule (copy), ExpectFunction (copy), DataStatus (copy), CountNodesModule (copy)
	ItFunction("keys by tostring and batches misses into one fetch", function()
		-- upvalues: PromiseModule (upval), Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval), DataStatus (upval)
		local List = {}
		local config = {
			name = "Batched",
			fetchData = function(List1)
				-- upvalues: List (copy), PromiseModule (upval)
				local List2 = {}
				local t = {}
				
				for i in List1 do
					table.insert(List2, i)
					t[i] = { name = `item {i}` }
				end
				table.sort(List2)
				table.insert(List, List2)
				
				return PromiseModule.resolve(t)
			end
		}
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.getAndFetchMany({ 1, "2" })
		local AndFetch = EntityStoreModule.getAndFetch(3)
		CallbackResult.advance(1)
		ExpectFunction(List).toEqual({ { "1", "2", "3" } })
		ExpectFunction(AndFetch.data(false)).toEqual({ name = "item 3" })
		ExpectFunction(EntityStoreModule.get("3").status(false)).toBe(DataStatus.Ready)
	end)
	ItFunction("without fetchData, resolves nothing (the id fails) and serves only writes", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval), DataStatus (upval)
		local config = { name = "HydrationOnly" }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		local _1AndFetch = EntityStoreModule.getAndFetch("1")
		CallbackResult.advance(1)
		ExpectFunction(_1AndFetch.status(false)).toBe(DataStatus.Failed)
		EntityStoreModule.updateMany({ ["1"] = { name = "written" } })
		ExpectFunction(_1AndFetch.data(false)).toEqual({ name = "written" })
	end)
	ItFunction("fillMany keeps the live fields of a partial live write and adds only the missing ones", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "Fill", cache = { timeToLiveSec = 10 } }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.updateMany({ ["1"] = { name = "live" } }, false)
		EntityStoreModule.fillMany({ ["1"] = { name = "stored", tag = "stored" } })
		local GetResult, GetResult2 = EntityStoreModule.get(1)
		ExpectFunction(GetResult.data(false)).toEqual({ name = "live", tag = "stored" })
		ExpectFunction(GetResult2).toBe(true)
	end)
	ItFunction("fillMany fills a fresh id's missing fields, leaves its expiry, and never marks an absent or stale id fresh", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "FillFresh", cache = { timeToLiveSec = 10 } }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.updateMany({ ["2"] = { name = "old" } })
		CallbackResult.advance(8)
		EntityStoreModule.updateMany({ ["1"] = { name = "live" } })
		CallbackResult.advance(3)
		EntityStoreModule.fillMany({
			["1"] = { name = "stored", tag = "stored" },
			["2"] = { tag = "stored" },
			["3"] = { name = "stored" }
		})
		ExpectFunction(EntityStoreModule.get(1).data(false)).toEqual({ name = "live", tag = "stored" })
		local GetResult, GetResult2 = EntityStoreModule.get(2)
		ExpectFunction(GetResult.data(false)).toEqual({ name = "old", tag = "stored" })
		ExpectFunction(GetResult2).toBe(true)
		local GetResult1, GetResult2_1 = EntityStoreModule.get(3)
		ExpectFunction(GetResult1.data(false)).toEqual({ name = "stored" })
		ExpectFunction(GetResult2_1).toBe(true)
		local _, GetResult2_2 = EntityStoreModule.get(1)
		ExpectFunction(GetResult2_2).toBe(false)
		CallbackResult.advance(8)
		local _, GetResult2_3 = EntityStoreModule.get(1)
		ExpectFunction(GetResult2_3).toBe(true)
	end)
	ItFunction("keeps a partial write stale so the next read still fetches, and merges it", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "Partial" }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.update(1, { name = "partial" }, false)
		local _, GetResult2 = EntityStoreModule.get(1)
		ExpectFunction(GetResult2).toBe(true)
		EntityStoreModule.update(1, { tag = "fresh" })
		local GetResult, GetResult2_1 = EntityStoreModule.get(1)
		ExpectFunction(GetResult2_1).toBe(false)
		ExpectFunction(GetResult.data(false)).toEqual({ name = "partial", tag = "fresh" })
	end)
	ItFunction("normalizes on read and leaves the stored value raw", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = {
			name = "Normalized",
			normalize = function(p1)
				return { name = string.upper(p1.name or "") }
			end
		}
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.update("1", { name = "raw" })
		ExpectFunction(EntityStoreModule.getNormalized("1").data(false)).toEqual({ name = "RAW" })
		ExpectFunction(EntityStoreModule.get("1").data(false)).toEqual({ name = "raw" })
	end)
	ItFunction("overlays mutations only when the resolver supports them", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "Plain" }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		ExpectFunction(function()
			-- upvalues: EntityStoreModule (copy)
			EntityStoreModule.setMutation("1", { name = "x" })
		end).never.toThrow()
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({
			"data store Plain: optimistic reads and mutations need resolver.canMutate"
		})
		local config1 = { name = "Mutable", resolver = { canMutate = true } }
		local CallbackResult1 = Callback()
		CallbackResult1.set.userId(1)
		local EntityStoreModule1 = CreateEntityStoreModule(CallbackResult1, config1)
		EntityStoreModule1.update("1", { name = "base" })
		EntityStoreModule1.setMutation("1", { name = "optimistic" })
		ExpectFunction(EntityStoreModule1.getOptimistic("1").data(false)).toEqual({ name = "optimistic" })
		ExpectFunction(EntityStoreModule1.get("1").data(false)).toEqual({ name = "base" })
		EntityStoreModule1.clearMutation("1")
		ExpectFunction(EntityStoreModule1.getOptimistic("1").data(false)).toEqual({ name = "base" })
	end)
	ItFunction("releases one key's entry and leaves the others", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "Plain" }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.update("1", { name = "one" })
		EntityStoreModule.update("2", { name = "two" })
		EntityStoreModule.release("1")
		ExpectFunction(EntityStoreModule.get("1").data(false)).toBe(nil)
		ExpectFunction(EntityStoreModule.get("2").data(false)).toEqual({ name = "two" })
	end)
	ItFunction("clears on an identity change unless its identity is keep", function()
		-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = { name = "Cleared" }
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		local config1 = { name = "Kept", identity = "keep" }
		local CallbackResult1 = Callback()
		CallbackResult1.set.userId(1)
		local EntityStoreModule1 = CreateEntityStoreModule(CallbackResult1, config1)
		EntityStoreModule.update("1", { name = "a" })
		EntityStoreModule1.update("1", { name = "a" })
		CallbackResult.set.userId(2)
		CallbackResult1.set.userId(2)
		ExpectFunction(EntityStoreModule.get("1").data(false)).toBe(nil)
		ExpectFunction(EntityStoreModule1.get("1").data(false)).toEqual({ name = "a" })
		ExpectFunction(EntityStoreModule.getAccountResetGeneration(false)).toBe(1)
	end)
	ItFunction("refetch keeps the cached value Ready until the new one lands, then resolves with it", function()
		-- upvalues: PromiseModule (upval), Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval), DataStatus (upval)
		local config = {
			name = "Refetched",
			fetchData = function(List)
				-- upvalues: PromiseModule (upval)
				local t = {}
				
				for i in List do
					t[i] = { name = "new" }
				end
				return PromiseModule.resolve(t)
			end
		}
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.update("1", { name = "old" })
		local v1 = nil
		EntityStoreModule.refetch(1):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(EntityStoreModule.get("1").status(false)).toBe(DataStatus.Ready)
		ExpectFunction(EntityStoreModule.get("1").data(false)).toEqual({ name = "old" })
		CallbackResult.advance(1)
		ExpectFunction(v1).toEqual({ name = "new" })
	end)
	ItFunction("refetch rejects when the fetch fails and leaves the cached value", function()
		-- upvalues: PromiseModule (upval), Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval)
		local config = {
			name = "RefetchFailed",
			fetchData = function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.reject("offline")
			end
		}
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		EntityStoreModule.update("1", { name = "old" })
		local v1 = nil
		EntityStoreModule.refetch("1"):catch(function(Err)
			-- upvalues: v1 (ref)
			v1 = Err
		end)
		CallbackResult.advance(1)
		ExpectFunction(v1).toBe("offline")
		ExpectFunction(EntityStoreModule.get("1").data(false)).toEqual({ name = "old" })
	end)
	ItFunction("runs getAndFetch's onSettled once when the fetch lands, at once when settled, with no effect", function()
		-- upvalues: PromiseModule (upval), Callback (upval), CreateEntityStoreModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		local config = {
			name = "Settled",
			fetchData = function(List)
				-- upvalues: PromiseModule (upval)
				local t = {}
				
				for i in List do
					t[i] = { name = "fetched" }
				end
				return PromiseModule.resolve(t)
			end
		}
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local EntityStoreModule = CreateEntityStoreModule(CallbackResult, config)
		local DataResults = {}
		
		local function onSettled()
			-- upvalues: DataResults (copy), EntityStoreModule (copy)
			table.insert(DataResults, EntityStoreModule.get("1").data(false))
		end
		
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: EntityStoreModule (copy), onSettled (copy)
			EntityStoreModule.getAndFetch("1", nil, nil, onSettled)
		end)
		ExpectFunction(DataResults).toEqual({})
		CallbackResult.advance(1)
		CallbackResult.advance(1)
		ExpectFunction(DataResults).toEqual({ { name = "fetched" } })
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: EntityStoreModule (copy), onSettled (copy)
			EntityStoreModule.getAndFetch("1", nil, nil, onSettled)
		end)
		ExpectFunction(DataResults).toEqual({ { name = "fetched" }, { name = "fetched" } })
		ExpectFunction(CountNodesModuleResult.effects + CountNodesModuleResult.computeds + CountNodesModuleResult1.effects + CountNodesModuleResult1.computeds + CountNodesModuleResult1.signals).toBe(0)
	end)
end)