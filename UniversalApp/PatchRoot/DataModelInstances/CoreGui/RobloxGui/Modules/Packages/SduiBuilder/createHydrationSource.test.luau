local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local GetContentSourcesModule = require(Parent.SduiBuilder.getContentSources)
local CreateHydrationSourceModule = require(Parent.SduiBuilder.createHydrationSource)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(p1)
	-- upvalues: Callback (copy), CreateEntityStoreModule (copy), PromiseModule (copy), CreateHydrationSourceModule (copy)
	local CallbackResult = Callback()
	local List = {}
	local Count = 0
	local v1 = nil
	
	local function getStore()
		-- upvalues: v1 (ref), Count (ref), CreateEntityStoreModule (upval), CallbackResult (copy), List (copy), PromiseModule (upval)
		if v1 == nil then
			Count += 1
			v1 = CreateEntityStoreModule(CallbackResult, {
				name = "Test",
				resolver = { canMutate = true },
				fetchData = function(List1)
					-- upvalues: List (upval), PromiseModule (upval)
					local t = {}
					
					for i in List1 do
						table.insert(List, i)
						t[i] = { name = "fetched" }
					end
					return PromiseModule.resolve(t)
				end
			})
		end
		return v1
	end
	
	return CallbackResult, CreateHydrationSourceModule(getStore, p1), List, function()
		-- upvalues: Count (ref)
		return Count
	end, getStore
end

DescribeFunction("createHydrationSource idPath", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateHydrationSourceModule (copy), ExpectFunction (copy), GetContentSourcesModule (copy)
	ItFunction("SHOULD build the id path once from the declared idKey and leave it nil without one", function()
		-- upvalues: Callback (upval), CreateHydrationSourceModule (upval), ExpectFunction (upval), GetContentSourcesModule (upval)
		Callback()
		local HydrationSourceModule = CreateHydrationSourceModule(function()
			return {}
		end, { idKey = "badge_id" })
		ExpectFunction(HydrationSourceModule.idPath).toEqual({ "badge_id" })
		GetContentSourcesModule.getContentSources().register("badge", HydrationSourceModule)
		local BadgeHydrationSource = GetContentSourcesModule.getHydrationSource("badge")
		local BadgeHydrationSource1 = GetContentSourcesModule.getHydrationSource("badge")
		ExpectFunction(BadgeHydrationSource ~= nil and BadgeHydrationSource1 ~= nil).toBe(true)
		ExpectFunction(BadgeHydrationSource and BadgeHydrationSource.idPath).toBe(BadgeHydrationSource1 and BadgeHydrationSource1.idPath)
		ExpectFunction(BadgeHydrationSource and BadgeHydrationSource.idPath).toEqual({ "badge_id" })
		ExpectFunction(CreateHydrationSourceModule(function()
			return {}
		end).idPath).toBe(nil)
	end)
end)
DescribeFunction("createHydrationSource", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("creates the store on first use and fetches only when the binding asks", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		ExpectFunction(SetupResult4()).toBe(0)
		SetupResult2.read("1", false)
		SetupResult.advance(1)
		ExpectFunction(SetupResult4()).toBe(1)
		ExpectFunction(SetupResult3).toEqual({})
		local _2 = SetupResult2.read("2", true)
		SetupResult.advance(1)
		ExpectFunction(SetupResult3).toEqual({ "2" })
		ExpectFunction(_2.data(false)).toEqual({ name = "fetched" })
	end)
	ItFunction("reads through a named reader without fetching", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5 = setup({ read = "getOptimistic" })
		SetupResult5().update("1", { name = "base" })
		SetupResult5().setMutation("1", { name = "optimistic" })
		local _1 = SetupResult2.read("1", true)
		SetupResult.advance(1)
		ExpectFunction(SetupResult3).toEqual({})
		ExpectFunction(_1.data(false)).toEqual({ name = "optimistic" })
	end)
	ItFunction("writes with the declared freshness, then runs onWrite with the items", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local List = {}
		local _, SetupResult2, _, _, SetupResult5 = setup({
			updateFreshness = false,
			onWrite = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		local config = { ["1"] = { name = "hydrated" } }
		SetupResult2.write(config)
		local _1, _12 = SetupResult5().get("1")
		ExpectFunction(_1.data(false)).toEqual({ name = "hydrated" })
		ExpectFunction(_12).toBe(true)
		ExpectFunction(List).toEqual({ config })
	end)
	ItFunction("writes a stored copy through fillMany (fills only missing fields) for a source that writes fresh live", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, _, _, SetupResult5 = setup()
		local WriteFunction: (any, any) -> () = SetupResult2.write
		SetupResult5().updateMany({ ["1"] = { name = "live" } })
		WriteFunction({
			["1"] = { name = "stored", tag = "stored" },
			["2"] = { name = "stored" }
		}, true)
		ExpectFunction(SetupResult5().get("1").data(false)).toEqual({ name = "live", tag = "stored" })
		local _2, _22 = SetupResult5().get("2")
		ExpectFunction(_2.data(false)).toEqual({ name = "stored" })
		ExpectFunction(_22).toBe(true)
		WriteFunction({ ["1"] = { name = "live again" } })
		ExpectFunction(SetupResult5().get("1").data(false)).toEqual({ name = "live again", tag = "stored" })
	end)
	ItFunction("runs onWrite for a stored copy with isStoredCopy true, a live write with false", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local List = {}
		local _, SetupResult2 = setup({
			onWrite = function(p2, p3)
				-- upvalues: List (copy)
				table.insert(List, { p2, p3 })
			end
		})
		local WriteFunction: (any, any) -> () = SetupResult2.write
		WriteFunction({ ["1"] = { up = 100 } })
		WriteFunction({ ["1"] = { up = 50 }, ["2"] = { up = 5 } }, true)
		ExpectFunction(List).toEqual({
			{ { ["1"] = { up = 100 } }, false },
			{ { ["1"] = { up = 50 }, ["2"] = { up = 5 } }, true }
		})
	end)
end)