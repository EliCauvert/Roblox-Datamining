local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Tbl = {}

local function _(p1)
	-- upvalues: Tbl (copy)
	return function(...)
		-- upvalues: Tbl (upval), p1 (copy)
		table.insert(Tbl, { p1, ... })
	end
end

JestGlobalsModule.jest.mock(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore, function()
	-- upvalues: Tbl (copy)
	local v1 = "trackStart"
	
	local function TrackStart(...)
		-- upvalues: Tbl (upval), v1 (copy)
		table.insert(Tbl, { v1, ... })
	end
	
	local v2 = "updateMetadata"
	
	local function UpdateMetadata(...)
		-- upvalues: Tbl (upval), v2 (copy)
		table.insert(Tbl, { v2, ... })
	end
	
	local v3 = "trackMilestone"
	
	local function TrackMilestone(...)
		-- upvalues: Tbl (upval), v3 (copy)
		table.insert(Tbl, { v3, ... })
	end
	
	local v4 = "trackEnd"
	local config = {
		trackStart = TrackStart,
		updateMetadata = UpdateMetadata,
		trackMilestone = TrackMilestone,
		trackEnd = function(...)
			-- upvalues: Tbl (upval), v4 (copy)
			table.insert(Tbl, { v4, ... })
		end
	}
	
	return function()
		-- upvalues: config (copy)
		return config
	end
end)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function create(p1, SurfaceLoadTime, StaleTimeSec)
	-- upvalues: Tbl (copy), CreatePageFunction (copy), JsonAdapterModule (copy)
	local List = {}
	
	function p1.transport:request(p2)
		-- upvalues: List (copy)
		table.insert(List, p2)
		
		return function() end
	end
	
	table.clear(Tbl)
	
	return CreatePageFunction({
		definition = table.freeze({
			name = "Surface",
			title = "Surface",
			data = {
				request = {
					name = "Surface",
					method = "GET",
					base = "apis",
					path = "/surface/v1",
					encoding = "json"
				},
				staleTimeSec = StaleTimeSec
			},
			surfaceLoadTime = SurfaceLoadTime
		}),
		adapter = table.freeze({
			encoding = "json",
			retry = false,
			decode = JsonAdapterModule.decode,
			apply = JsonAdapterModule.apply,
			timing = {
				mountedMilestone = "Mounted",
				sink = {
					done = function(p2)
						-- upvalues: Tbl (upval)
						if p2.finished then
							table.insert(Tbl, { "adapterDone" })
						end
					end
				}
			}
		})
	}), function(p2)
		-- upvalues: List (copy)
		local P7 = p2 or 200
		table.remove(List, 1)({ body = "{}", ok = P7 < 300, status = P7, headers = {} })
	end
end

local _ = function(p1): number
	-- upvalues: Tbl (copy)
	local Count = 0
	
	for _, value in Tbl do
		if value[1] == p1 then
			Count += 1
		end
	end
	return Count
end

local function scopeWithCleanups()
	local List = {}
	
	return {
		effect = function() end,
		onDispose = function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
	}, List
end

DescribeFunction("surface load time", function()
	-- upvalues: ItFunction (copy), Callback (copy), create (copy), ExpectFunction (copy), Tbl (copy), scopeWithCleanups (copy)
	ItFunction("records a navigate session in lua-apps' order, and a second one on re-entry", function()
		-- upvalues: Callback (upval), create (upval), ExpectFunction (upval), Tbl (upval)
		local CallbackResult = Callback()
		local TestSurfaceLoadTime, TestSurfaceLoadTime2 = create(CallbackResult, "Test_SurfaceLoadTime")
		TestSurfaceLoadTime.preload({
			key = "Entry-1",
			source = "navigate",
			at = CallbackResult.clock.now()
		})
		TestSurfaceLoadTime.startPageTimer("Entry-1")
		TestSurfaceLoadTime.markMounted("Entry-1")
		TestSurfaceLoadTime2()
		TestSurfaceLoadTime.markPageLoaded("Entry-1")
		ExpectFunction(Tbl).toEqual({
			{ "trackStart", "Test_SurfaceLoadTime", true },
			{
				"updateMetadata",
				"Test_SurfaceLoadTime",
				{ page = "navigate" }
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"PrimaryDataStarted"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"SurfaceMounted"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"PrimaryDataReady"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"DataProcessingStarted"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"DataProcessingCompleted"
			},
			{ "adapterDone" },
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"FunctionallyReady"
			},
			{ "trackMilestone", "Test_SurfaceLoadTime", "SurfaceReady" },
			{ "trackEnd", "Test_SurfaceLoadTime" }
		})
		table.clear(Tbl)
		TestSurfaceLoadTime.preload({
			key = "Entry-1",
			source = "navigate",
			at = CallbackResult.clock.now()
		})
		TestSurfaceLoadTime.markPageLoaded("Entry-1")
		ExpectFunction(Tbl[2]).toEqual({
			"updateMetadata",
			"Test_SurfaceLoadTime",
			{ page = "navigate" }
		})
		local Count = 0
		
		for _, value in Tbl do
			if value[1] == "trackStart" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		local Count1 = 0
		
		for _, value1 in Tbl do
			if value1[1] == "trackEnd" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
	ItFunction("records no SurfaceMounted on a mount session (lua-apps logs mounted before the mount fetch starts it)", function()
		-- upvalues: Callback (upval), create (upval), ExpectFunction (upval), Tbl (upval)
		local TestSurfaceLoadTime, TestSurfaceLoadTime2 = create(Callback(), "Test_SurfaceLoadTime")
		TestSurfaceLoadTime.startPageTimer()
		TestSurfaceLoadTime.load("mount")
		TestSurfaceLoadTime.markMounted()
		TestSurfaceLoadTime2()
		TestSurfaceLoadTime.markPageLoaded()
		ExpectFunction(Tbl[2]).toEqual({
			"updateMetadata",
			"Test_SurfaceLoadTime",
			{ page = "mount" }
		})
		
		for _, value in Tbl do
			ExpectFunction(value[3]).never.toBe("SurfaceMounted")
		end
		local Count = 0
		
		for _, value1 in Tbl do
			if value1[1] == "trackEnd" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("restarts the session on an error-state retry, ended by the page timer; a plain refresh starts none", function()
		-- upvalues: Callback (upval), create (upval), ExpectFunction (upval), Tbl (upval)
		local TestSurfaceLoadTime, TestSurfaceLoadTime2 = create(Callback(), "Test_SurfaceLoadTime")
		TestSurfaceLoadTime.startPageTimer()
		TestSurfaceLoadTime.load("mount")
		TestSurfaceLoadTime2(503)
		ExpectFunction(Tbl[2]).toEqual({
			"updateMetadata",
			"Test_SurfaceLoadTime",
			{ page = "mount" }
		})
		table.clear(Tbl)
		TestSurfaceLoadTime.refresh({ cause = "retry" })
		TestSurfaceLoadTime2()
		ExpectFunction(Tbl).toEqual({
			{ "trackStart", "Test_SurfaceLoadTime", true },
			{
				"updateMetadata",
				"Test_SurfaceLoadTime",
				{ page = "refresh" }
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"PrimaryDataStarted"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"PrimaryDataReady"
			},
			{
				"trackMilestone",
				"Test_SurfaceLoadTime",
				"DataProcessingStarted"
			}
		})
		TestSurfaceLoadTime.markPageLoaded()
		local Count = 0
		
		for _, value in Tbl do
			if value[1] == "trackEnd" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		table.clear(Tbl)
		TestSurfaceLoadTime.refresh()
		TestSurfaceLoadTime2()
		ExpectFunction(Tbl).toEqual({ { "adapterDone" } })
	end)
	ItFunction("ends no session for a stopped timer, a superseded re-entry, or an undeclared page", function()
		-- upvalues: Callback (upval), create (upval), scopeWithCleanups (upval), Tbl (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local TestSurfaceLoadTime, TestSurfaceLoadTime2 = create(CallbackResult, "Test_SurfaceLoadTime", 0)
		local ScopeWithCleanupsResult, ScopeWithCleanupsResult2 = scopeWithCleanups()
		TestSurfaceLoadTime.preload({
			key = "Entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			scope = ScopeWithCleanupsResult
		})
		TestSurfaceLoadTime.startPageTimer("Entry-1", ScopeWithCleanupsResult)
		TestSurfaceLoadTime2()
		TestSurfaceLoadTime.markPageLoaded("Entry-1")
		table.clear(Tbl)
		TestSurfaceLoadTime.preload({
			key = "Entry-1",
			source = "navigate",
			at = CallbackResult.clock.now()
		})
		TestSurfaceLoadTime.preload({
			key = "Entry-1",
			source = "navigate",
			at = CallbackResult.clock.now()
		})
		TestSurfaceLoadTime2()
		local Count = 0
		
		for _, value in Tbl do
			if value[1] == "trackEnd" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		TestSurfaceLoadTime.markPageLoaded("Entry-1")
		local Count1 = 0
		
		for _, value1 in Tbl do
			if value1[1] == "trackStart" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(2)
		local Count2 = 0
		
		for _, value2 in Tbl do
			if value2[1] == "trackEnd" then
				Count2 += 1
			end
		end
		ExpectFunction(Count2).toBe(1)
		local ScopeWithCleanupsResult1, ScopeWithCleanupsResult2_1 = scopeWithCleanups()
		table.clear(Tbl)
		TestSurfaceLoadTime.preload({
			key = "Entry-2",
			source = "navigate",
			at = CallbackResult.clock.now(),
			scope = ScopeWithCleanupsResult1
		})
		ScopeWithCleanupsResult2_1[1]()
		local Count3 = 0
		
		for _, value3 in Tbl do
			if value3[1] == "trackEnd" then
				Count3 += 1
			end
		end
		ExpectFunction(Count3).toBe(0)
		ScopeWithCleanupsResult2[1]()
		create(Callback(), nil).load("mount")
		ExpectFunction(Tbl).toEqual({})
	end)
end)