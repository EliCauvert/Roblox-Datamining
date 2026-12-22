local Parent = script:FindFirstAncestor("PageRuntime").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DriveScrollModule = require(Parent.Dev.PageRuntimeDev.driveScroll)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local ConnectEndReachedModule = require(Parent.PageRuntime.connectEndReached)
local CreateFunction = require(Parent.PageRuntime.LoadTimer).create
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local HttpClientTelemetryModule = require(Parent.HttpClient.Generated.HttpClientTelemetry)
local ShellErrorTelemetryModule = require(Parent.TelemetryFields.Generated.ShellErrorTelemetry)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function pageDefinition(Name)
	return (table.freeze({
		name = Name,
		title = Name,
		data = {
			request = {
				method = "GET",
				base = "apis",
				encoding = "json",
				name = Name,
				path = `/{Name}/v1`
			}
		}
	}))
end

local Greeting = pageDefinition("greeting")

local function _(p1, Status, Body)
	p1.respond(function()
		-- upvalues: Status (copy), Body (copy)
		return {
			ok = Status >= 200 and Status < 300,
			status = Status,
			body = Body,
			headers = {}
		}
	end)
end

local _ = function(p1)
	-- upvalues: CreatePageFunction (copy), Greeting (copy), JsonAdapterModule (copy)
	return (CreatePageFunction({ definition = p1 or Greeting, adapter = JsonAdapterModule }))
end

local function createTimed()
	-- upvalues: CreatePageFunction (copy), pageDefinition (copy), JsonAdapterModule (copy)
	local List = {}
	
	return CreatePageFunction({
		definition = pageDefinition("refreshed"),
		adapter = table.freeze({
			encoding = "json",
			decode = JsonAdapterModule.decode,
			apply = JsonAdapterModule.apply,
			timing = {
				sink = {
					done = function(p1)
						-- upvalues: List (copy)
						table.insert(List, p1)
					end
				}
			}
		})
	}), List
end

local function liveScope()
	return {
		effect = function() end,
		onDispose = function() end
	}
end

local function callsTo(p1, Method)
	local List = {}
	
	for _, call in p1.calls do
		if call.method == Method then
			table.insert(List, call.arguments)
		end
	end
	return List
end

DescribeFunction("createPage", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreatePageFunction (copy), Greeting (copy), JsonAdapterModule (copy), ExpectFunction (copy), callsTo (copy), createTimed (copy), CreateFunction (copy), pageDefinition (copy), DescribeFunction (copy), liveScope (copy), DefaultHostFlagsModule (copy), HttpClientTelemetryModule (copy), SignalsModule (copy), ShellErrorTelemetryModule (copy), CreateEntityStoreModule (copy), CountNodesModule (copy), PageScrollStoreModule (copy), ConnectEndReachedModule (copy), DriveScrollModule (copy)
	ItFunction("loads the page definition's GET from its named base and resolves with the decoded body", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval)
		local CallbackResult = Callback()
		local Status = 200
		local Body = "{\"message\":\"hi\"}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		ExpectFunction(Page.uiStatus()).toBe("Loading")
		Page.load()
		local Request = callsTo(CallbackResult, "request")
		ExpectFunction(#Request).toBe(1)
		ExpectFunction(Request[1][1].method).toBe("GET")
		ExpectFunction(Request[1][1].url).toBe("https://apis.roblox.com/greeting/v1")
		ExpectFunction(Page.uiStatus()).toBe("Resolved")
		ExpectFunction(Page.data()).toEqual({ message = "hi" })
	end)
	ItFunction("returns one resource per host and page, so a preload and a mount send one request", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval)
		local CallbackResult = Callback()
		local Status = 200
		local Body = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		Page.load("preload")
		local Page1 = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		Page1.load("mount")
		ExpectFunction(Page1).toBe(Page)
		ExpectFunction(#callsTo(CallbackResult, "request")).toBe(1)
		Callback()
		ExpectFunction((CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule }))).never.toBe(Page)
	end)
	ItFunction("finishes a refresh's timer at settle and the page timer still at render-ready after it", function()
		-- upvalues: Callback (upval), createTimed (upval), ExpectFunction (upval)
		local Status = 200
		local Body = "{}"
		Callback().respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Timed, Timed2 = createTimed()
		Timed.load()
		Timed.refresh()
		ExpectFunction(#Timed2).toBe(1)
		ExpectFunction(Timed2[1].finished).toBe(true)
		Timed.markPageLoaded()
		ExpectFunction(#Timed2).toBe(2)
		ExpectFunction(Timed2[2].finished).toBe(true)
	end)
	ItFunction("times a refresh on the caller's timer, which the caller finishes", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), CreateFunction (upval), ExpectFunction (upval)
		local Status = 200
		local Body = "{}"
		Callback().respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		Page.load()
		local CreateResult = CreateFunction()
		local List = {}
		CreateResult.addSink({
			done = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		Page.refresh({ cause = "store", timer = CreateResult })
		ExpectFunction(#List).toBe(0)
		CreateResult.finish()
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("reads in flight while a send is pending and not after it settles", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local Transport = Callback().transport
		local Callback1: (any) -> () = nil
		
		function Transport:request(p2)
			-- upvalues: Callback1 (ref)
			Callback1 = p2
			
			return function() end
		end
		
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		ExpectFunction(Page.isInFlight()).toBe(false)
		Page.load()
		ExpectFunction(Page.isInFlight()).toBe(true)
		assert(Callback1, "the load sent a request")
		Callback1({ ok = true, status = 200, body = "{}", headers = {} })
		ExpectFunction(Page.isInFlight()).toBe(false)
	end)
	ItFunction("hands the adapter's timing sink each send's record and the send's timer to encodeRequest", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Status = 200
		local Body = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local List = {}
		local List1 = {}
		local Page = CreatePageFunction({
			definition = pageDefinition("timed"),
			adapter = table.freeze({
				encoding = "json",
				encodeRequest = function(_, _, p2)
					-- upvalues: List1 (copy)
					table.insert(List1, p2)
					
					return {}
				end,
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p2)
							-- upvalues: List (copy)
							table.insert(List, p2)
						end
					}
				}
			})
		})
		Page.load()
		CallbackResult.advance(0.5)
		Page.markPageLoaded()
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].finished).toBe(true)
		ExpectFunction(List[1].startSource).toBe("UiRequestQueued")
		ExpectFunction(List[1].endTime - List[1].startTime).toBe(0.5)
		ExpectFunction(List[1].milestones.ResponseDataUpdateEnd).never.toBeNil()
	end)
	ItFunction("records the send's response timing as the timer's netTiming value", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local Timing = { roundTripSec = 0.5, receiveSec = 0.25 }
		Callback().respond(function()
			-- upvalues: Timing (copy)
			return {
				ok = true,
				status = 200,
				body = "{}",
				headers = {},
				timing = Timing
			}
		end)
		local List = {}
		local Page = CreatePageFunction({
			definition = pageDefinition("netTimed"),
			adapter = table.freeze({
				encoding = "json",
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p2)
							-- upvalues: List (copy)
							table.insert(List, p2)
						end
					}
				}
			})
		})
		Page.load()
		Page.markPageLoaded()
		ExpectFunction(List[1].values.netTiming).toEqual(Timing)
	end)
	ItFunction("times a re-mount of a page that already showed on a new page timer, finished at its render-ready", function()
		-- upvalues: Callback (upval), pageDefinition (upval), CreatePageFunction (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Status = 200
		local Body = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local List = {}
		local Copy = table.clone((pageDefinition("remounted")))
		Copy.data = { staleTimeSec = 60, request = Copy.data.request }
		local Page = CreatePageFunction({
			definition = table.freeze(Copy),
			adapter = table.freeze({
				encoding = "json",
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p2)
							-- upvalues: List (copy)
							table.insert(List, p2)
						end
					}
				}
			})
		})
		Page.startPageTimer()
		Page.load("mount")
		Page.markPageLoaded()
		Page.startPageTimer()
		Page.load("mount")
		CallbackResult.advance(0.25)
		Page.markPageLoaded()
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2].finished).toBe(true)
		ExpectFunction(List[2].startSource).toBe("UiRequestQueued")
		ExpectFunction(List[2].endTime - List[2].startTime).toBe(0.25)
	end)
	DescribeFunction("fetch at navigate (preload)", function()
		-- upvalues: CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ItFunction (upval), Callback (upval), ExpectFunction (upval), liveScope (upval)
		local function preloadable(p2, FallbackTimerStart)
			-- upvalues: CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval)
			local List = {}
			local List1 = {}
			
			function p2.transport:request(p3)
				-- upvalues: List1 (copy)
				table.insert(List1, p3)
				
				return function() end
			end
			
			local t = {}
			local Frozen = nil
			
			if FallbackTimerStart then
				local Copy = table.clone((pageDefinition("navigated")))
				Copy.fallbackTimerStart = FallbackTimerStart
				Frozen = table.freeze(Copy)
			else
				Frozen = pageDefinition("navigated")
			end
			t.definition = Frozen
			t.adapter = table.freeze({
				encoding = "json",
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p3)
							-- upvalues: List (copy)
							table.insert(List, p3)
						end
					}
				}
			})
			
			return CreatePageFunction(t), List, List1, function()
				-- upvalues: List1 (copy)
				table.remove(List1, 1)({ ok = true, status = 200, body = "{}", headers = {} })
			end
		end
		
		ItFunction("sends at navigate on a page timer from the open stamp, and the entry's mount joins the send", function()
			-- upvalues: Callback (upval), preloadable (copy), ExpectFunction (upval), liveScope (upval)
			local CallbackResult = Callback()
			local PreloadableResult, PreloadableResult2, PreloadableResult3, PreloadableResult4 = preloadable(CallbackResult)
			local NowResult = CallbackResult.clock.now()
			PreloadableResult.preload({ key = "Navigated-1", source = "navigate", at = NowResult })
			ExpectFunction(#PreloadableResult3).toBe(1)
			CallbackResult.advance(0.25)
			PreloadableResult.startPageTimer("Navigated-1", (liveScope()))
			PreloadableResult.load("mount")
			ExpectFunction(#PreloadableResult3).toBe(1)
			PreloadableResult4()
			CallbackResult.advance(0.5)
			PreloadableResult.markPageLoaded("Navigated-1")
			ExpectFunction(#PreloadableResult2).toBe(1)
			ExpectFunction(PreloadableResult2[1].startSource).toBe("navigate")
			ExpectFunction(PreloadableResult2[1].startTime).toBe(NowResult)
			ExpectFunction(PreloadableResult2[1].endTime - PreloadableResult2[1].startTime).toBe(0.75)
		end)
		ItFunction("sends no second page timer record when the entry remounts", function()
			-- upvalues: Callback (upval), preloadable (copy), liveScope (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PreloadableResult, PreloadableResult2, _, PreloadableResult4 = preloadable(CallbackResult)
			PreloadableResult.preload({
				key = "Navigated-1",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			PreloadableResult.startPageTimer("Navigated-1", (liveScope()))
			PreloadableResult.load("mount")
			PreloadableResult4()
			PreloadableResult.markPageLoaded("Navigated-1")
			PreloadableResult.startPageTimer("Navigated-1", (liveScope()))
			PreloadableResult.load("mount")
			PreloadableResult.markPageLoaded("Navigated-1")
			ExpectFunction(#PreloadableResult2).toBe(1)
		end)
		ItFunction("times a mount of another entry, and one after the entry's scope ended, on a new page timer", function()
			-- upvalues: Callback (upval), preloadable (copy), liveScope (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PreloadableResult, PreloadableResult2, _, PreloadableResult4 = preloadable(CallbackResult)
			local List = {}
			PreloadableResult.preload({
				key = "Navigated-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = {
					effect = function() end,
					onDispose = function(p2)
						-- upvalues: List (copy)
						table.insert(List, p2)
					end
				}
			})
			PreloadableResult.startPageTimer("Navigated-1", (liveScope()))
			PreloadableResult4()
			PreloadableResult.markPageLoaded("Navigated-1")
			List[1]()
			PreloadableResult.startPageTimer("Navigated-1", (liveScope()))
			PreloadableResult.load("mount")
			PreloadableResult.markPageLoaded("Navigated-1")
			PreloadableResult.startPageTimer("Navigated-2", (liveScope()))
			PreloadableResult.load("mount")
			PreloadableResult.markPageLoaded("Navigated-2")
			ExpectFunction(#PreloadableResult2).toBe(3)
			ExpectFunction(PreloadableResult2[2].startSource).toBe("UiRequestQueued")
		end)
		ItFunction("opens an entry: adopts its preload, else times it from its navigation call, else from its load", function()
			-- upvalues: Callback (upval), preloadable (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PreloadableResult, PreloadableResult2, PreloadableResult3, PreloadableResult4 = preloadable(CallbackResult)
			local NowResult = CallbackResult.clock.now()
			PreloadableResult.preload({ key = "Navigated-1", source = "navigate", at = NowResult })
			CallbackResult.advance(0.25)
			PreloadableResult.openEntry("Navigated-1")
			ExpectFunction(#PreloadableResult3).toBe(1)
			PreloadableResult4()
			PreloadableResult.markPageLoaded("Navigated-1")
			local NowResult1 = CallbackResult.clock.now()
			CallbackResult.advance(0.25)
			PreloadableResult.openEntry("Navigated-2", nil, NowResult1)
			PreloadableResult.markPageLoaded("Navigated-2")
			CallbackResult.advance(0.25)
			local NowResult2 = CallbackResult.clock.now()
			PreloadableResult.openEntry("Navigated-3")
			PreloadableResult.markPageLoaded("Navigated-3")
			ExpectFunction(#PreloadableResult3).toBe(0)
			ExpectFunction(PreloadableResult2[1].startTime).toBe(NowResult)
			ExpectFunction(PreloadableResult2[2].startSource).toBe("navigate")
			ExpectFunction(PreloadableResult2[2].startTime).toBe(NowResult1)
			ExpectFunction(PreloadableResult2[3].startSource).toBe("UiRequestQueued")
			ExpectFunction(PreloadableResult2[3].startTime).toBe(NowResult2)
		end)
		ItFunction("starts an entry opened with no navigation call at its creation when the page declares fallbackTimerStart", function()
			-- upvalues: Callback (upval), preloadable (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Mount, Mount2, _, Mount4 = preloadable(CallbackResult, "mount")
			local NowResult = CallbackResult.clock.now()
			Mount.openEntry("Navigated-1")
			CallbackResult.advance(0.5)
			Mount4()
			Mount.markPageLoaded("Navigated-1")
			ExpectFunction(#Mount2).toBe(1)
			ExpectFunction(Mount2[1].startSource).toBe("mount")
			ExpectFunction(Mount2[1].startTime).toBe(NowResult)
		end)
		ItFunction("keeps a navigation call's start over the declared fallback", function()
			-- upvalues: Callback (upval), preloadable (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Mount, Mount2, _, Mount4 = preloadable(CallbackResult, "mount")
			local NowResult = CallbackResult.clock.now()
			CallbackResult.advance(0.25)
			Mount.openEntry("Navigated-1", nil, NowResult)
			Mount4()
			Mount.markPageLoaded("Navigated-1")
			ExpectFunction(Mount2[1].startSource).toBe("navigate")
			ExpectFunction(Mount2[1].startTime).toBe(NowResult)
		end)
	end)
	DescribeFunction("fetch at navigate with route parameters (data keys, re-entry)", function()
		-- upvalues: pageDefinition (upval), CreatePageFunction (upval), JsonAdapterModule (upval), ItFunction (upval), Callback (upval), ExpectFunction (upval), callsTo (upval), liveScope (upval)
		local Keyed = pageDefinition("keyed")
		
		local function keyed(p2, List, Key)
			-- upvalues: CreatePageFunction (upval), Keyed (copy), JsonAdapterModule (upval)
			local Status = 200
			local Body = "{}"
			p2.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			
			return CreatePageFunction({
				definition = Keyed,
				key = Key,
				adapter = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p3)
								-- upvalues: List (copy)
								table.insert(List, p3)
							end
						},
						servedFromCache = function(p3)
							p3.set("servedFromCache", true)
						end
					},
					encodeRequest = function(_, _, p3)
						if p3 then
							p3.set("sent", true)
						end
						return {}
					end
				})
			})
		end
		
		local function entryScope()
			local List = {}
			
			return {
				effect = function() end,
				onDispose = function(p2)
					-- upvalues: List (copy)
					table.insert(List, p2)
				end
			}, function()
				-- upvalues: List (copy)
				for _, value in List do
					value()
				end
			end
		end
		
		ItFunction("keeps one resource per data key: two keys send two requests, the same key shares one", function()
			-- upvalues: Callback (upval), keyed (copy), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			ExpectFunction(keyed(CallbackResult, t, "a")).toBe(A)
			local B = keyed(CallbackResult, t, "b")
			ExpectFunction(B).never.toBe(A)
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			B.preload({
				key = "Keyed-2",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			ExpectFunction(keyed(CallbackResult, t)).never.toBe(A)
		end)
		ItFunction("times a re-entry on a new navigate timer the mounted page finishes: a send only when stale", function()
			-- upvalues: Callback (upval), keyed (copy), entryScope (copy), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			local EntryScopeResult = entryScope()
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			A.startPageTimer("Keyed-1", EntryScopeResult)
			A.load("mount")
			A.markPageLoaded("Keyed-1")
			ExpectFunction(A.pageTimerOf("Keyed-1")(false)).toBeNil()
			CallbackResult.advance(1)
			local NowResult = CallbackResult.clock.now()
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = NowResult,
				scope = EntryScopeResult
			})
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(1)
			local v1 = A.pageTimerOf("Keyed-1")(false)
			ExpectFunction(v1).never.toBeNil()
			A.markPageLoaded("Keyed-1")
			ExpectFunction(#t).toBe(2)
			ExpectFunction(t[2].startSource).toBe("navigate")
			ExpectFunction(t[2].startTime).toBe(NowResult)
			ExpectFunction(t[2].values.servedFromCache).toBe(true)
			CallbackResult.advance(3600)
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			ExpectFunction(A.pageTimerOf("Keyed-1")(false)).never.toBe(v1)
			A.markPageLoaded("Keyed-1")
			ExpectFunction(#t).toBe(3)
			ExpectFunction(t[3].values.servedFromCache).toBeNil()
		end)
		ItFunction("re-enters an entry it mounted without a preload, until the entry's scope ends", function()
			-- upvalues: Callback (upval), keyed (copy), entryScope (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			local EntryScopeResult, EntryScopeResult2 = entryScope()
			A.startPageTimer("Keyed-1", EntryScopeResult)
			A.load("mount")
			A.markPageLoaded("Keyed-1")
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			ExpectFunction((A.pageTimerOf("Keyed-1")(false))).never.toBeNil()
			A.markPageLoaded("Keyed-1")
			EntryScopeResult2()
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			ExpectFunction(A.pageTimerOf("Keyed-1")(false)).toBeNil()
			ExpectFunction(#t).toBe(2)
		end)
		ItFunction("tells the adapter when a new entry's preload is served from the cache", function()
			-- upvalues: Callback (upval), keyed (copy), liveScope (upval), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			A.startPageTimer("Keyed-1", (liveScope()))
			A.markPageLoaded("Keyed-1")
			A.preload({
				key = "Keyed-2",
				source = "navigate",
				at = CallbackResult.clock.now()
			})
			A.startPageTimer("Keyed-2", (liveScope()))
			A.markPageLoaded("Keyed-2")
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(1)
			ExpectFunction(#t).toBe(2)
			ExpectFunction(t[1].values.servedFromCache).toBeNil()
			ExpectFunction(t[2].values.servedFromCache).toBe(true)
		end)
		ItFunction("records each re-entry while one send runs, the one that joins it taking the send's values", function()
			-- upvalues: Callback (upval), keyed (copy), entryScope (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			local EntryScopeResult = entryScope()
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			A.startPageTimer("Keyed-1", EntryScopeResult)
			A.markPageLoaded("Keyed-1")
			local List = {}
			
			function CallbackResult.transport:request(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
				
				return function() end
			end
			
			CallbackResult.advance(3600)
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			ExpectFunction(#List).toBe(1)
			List[1]({ ok = true, status = 200, body = "{}", headers = {} })
			A.markPageLoaded("Keyed-1")
			ExpectFunction(#t).toBe(3)
			ExpectFunction(t[2].values.sent).toBe(true)
			ExpectFunction(t[3].values.sent).toBe(true)
		end)
		ItFunction("stops the timer of an entry that ends before its page loads, unfinished", function()
			-- upvalues: Callback (upval), keyed (copy), entryScope (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local t = {}
			local A = keyed(CallbackResult, t, "a")
			local EntryScopeResult, EntryScopeResult2 = entryScope()
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			EntryScopeResult2()
			ExpectFunction(#t).toBe(1)
			ExpectFunction(t[1].finished).toBe(false)
			ExpectFunction(t[1].outcome).toBe("cancelled")
		end)
		ItFunction("times an entry whose key changed on the new key's own navigate timer, which its mount adopts", function()
			-- upvalues: Callback (upval), entryScope (copy), keyed (copy), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local t = {}
			local EntryScopeResult = entryScope()
			local A = keyed(CallbackResult, t, "a")
			A.preload({
				key = "Keyed-1",
				source = "navigate",
				at = CallbackResult.clock.now(),
				scope = EntryScopeResult
			})
			A.startPageTimer("Keyed-1", EntryScopeResult)
			A.markPageLoaded("Keyed-1")
			CallbackResult.advance(1)
			local NowResult = CallbackResult.clock.now()
			local B = keyed(CallbackResult, t, "b")
			B.preload({
				key = "Keyed-1",
				source = "navigate",
				at = NowResult,
				scope = EntryScopeResult
			})
			B.startPageTimer("Keyed-1", EntryScopeResult)
			B.load("mount")
			B.markPageLoaded("Keyed-1")
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			ExpectFunction(#t).toBe(2)
			ExpectFunction(t[2].startSource).toBe("navigate")
			ExpectFunction(t[2].startTime).toBe(NowResult)
		end)
	end)
	DescribeFunction("holders", function()
		-- upvalues: ItFunction (upval), Callback (upval), pageDefinition (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval), liveScope (upval)
		ItFunction("reloads on an identity reset while an entry holds the page with no View mounted, not after it ends", function()
			-- upvalues: Callback (upval), pageDefinition (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local List = {}
			CreatePageFunction({
				definition = pageDefinition("held") or Greeting,
				adapter = JsonAdapterModule
			}).openEntry("Held-1", {
				effect = function() end,
				onDispose = function(p2)
					-- upvalues: List (copy)
					table.insert(List, p2)
				end
			})
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(1)
			CallbackResult.set.userId(2)
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			List[1]()
			CallbackResult.set.userId(3)
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
		end)
		ItFunction("gives two live entries of one key each its own page timer record", function()
			-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), liveScope (upval), ExpectFunction (upval)
			local List = {}
			local Status = 200
			local Body = "{}"
			Callback().respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Page = CreatePageFunction({
				definition = pageDefinition("twice"),
				adapter = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p2)
								-- upvalues: List (copy)
								table.insert(List, p2)
							end
						}
					}
				})
			})
			Page.openEntry("Twice-1", (liveScope()))
			Page.openEntry("Twice-2", (liveScope()))
			Page.markPageLoaded("Twice-1")
			Page.markPageLoaded("Twice-2")
			ExpectFunction(#List).toBe(2)
			ExpectFunction(List[1]).never.toBe(List[2])
		end)
	end)
	ItFunction("refresh sends even when the data is fresh", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval)
		local CallbackResult = Callback()
		local Status = 200
		local Body = "{\"count\":1}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		Page.load()
		local Status1 = 200
		local Body1 = "{\"count\":2}"
		CallbackResult.respond(function()
			-- upvalues: Status1 (copy), Body1 (copy)
			return {
				ok = Status1 >= 200 and Status1 < 300,
				status = Status1,
				body = Body1,
				headers = {}
			}
		end)
		Page.refresh({ cause = "retry" })
		ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
		ExpectFunction(Page.data()).toEqual({ count = 2 })
	end)
	ItFunction("sends no page timer record of its own for a retry, and a plain refresh's starts at the request milestone", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local Status = 200
		local Body = "{}"
		Callback().respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local List = {}
		local Page = CreatePageFunction({
			definition = pageDefinition("retried"),
			adapter = table.freeze({
				encoding = "json",
				decode = JsonAdapterModule.decode,
				apply = JsonAdapterModule.apply,
				timing = {
					sink = {
						done = function(p2)
							-- upvalues: List (copy)
							table.insert(List, p2)
						end
					}
				}
			})
		})
		Page.load()
		local CountList = #List
		Page.refresh({ cause = "retry" })
		ExpectFunction(#List).toBe(CountList)
		Page.refresh({ cause = "tab-retap" })
		ExpectFunction(#List).toBe(CountList + 1)
		ExpectFunction(List[#List].startSource).toBe("refresh")
		Page.refresh({ cause = "auto" })
		ExpectFunction(#List).toBe(CountList + 2)
		ExpectFunction(List[#List].startSource).toBe("refresh")
	end)
	ItFunction("reports a failed load's page timer once, when the retried body shows", function()
		-- upvalues: Callback (upval), createTimed (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Status = 500
		local Body = ""
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Timed, Timed2 = createTimed()
		Timed.load()
		ExpectFunction(#Timed2).toBe(0)
		local Status1 = 200
		local Body1 = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status1 (copy), Body1 (copy)
			return {
				ok = Status1 >= 200 and Status1 < 300,
				status = Status1,
				body = Body1,
				headers = {}
			}
		end)
		Timed.refresh({ cause = "retry" })
		ExpectFunction(#Timed2).toBe(0)
		Timed.markPageLoaded()
		ExpectFunction(#Timed2).toBe(1)
		ExpectFunction(Timed2[1].startSource).toBe("UiRequestQueued")
	end)
	ItFunction("keys the http request by the adapter's analyticsKey, else the page name", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), HttpClientTelemetryModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntLuaHttpClientRequestTimerEventHundredthsPercent = 10000
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		local Status = 200
		local Body = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		
		local function keysAfter(AnalyticsKey, Name)
			-- upvalues: CallbackResult (copy), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), HttpClientTelemetryModule (upval)
			table.clear(CallbackResult.recorded.telemetry)
			CreatePageFunction({
				definition = pageDefinition(Name),
				adapter = table.freeze({
					encoding = "json",
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					analyticsKey = AnalyticsKey
				})
			}).load()
			local AnalyticsKeys = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestTimer then
					table.insert(AnalyticsKeys, value.data.customFields.analyticsKey)
				end
			end
			return AnalyticsKeys
		end
		
		ExpectFunction((keysAfter("surface", "keyedByAdapter"))).toEqual({ "surface" })
		ExpectFunction((keysAfter(nil, "keyedByName"))).toEqual({ "keyedByName" })
	end)
	ItFunction("shows Error on a failed load, then Resolved on a refresh", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Status = 500
		local Body = ""
		CallbackResult.respond(function()
			-- upvalues: Status (copy), Body (copy)
			return {
				ok = Status >= 200 and Status < 300,
				status = Status,
				body = Body,
				headers = {}
			}
		end)
		local Page = CreatePageFunction({ definition = Greeting, adapter = JsonAdapterModule })
		Page.load()
		ExpectFunction(Page.uiStatus()).toBe("Error")
		local Status1 = 200
		local Body1 = "{}"
		CallbackResult.respond(function()
			-- upvalues: Status1 (copy), Body1 (copy)
			return {
				ok = Status1 >= 200 and Status1 < 300,
				status = Status1,
				body = Body1,
				headers = {}
			}
		end)
		Page.refresh()
		ExpectFunction(Page.uiStatus()).toBe("Resolved")
	end)
	DescribeFunction("beforePageBuild", function()
		-- upvalues: CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ItFunction (upval), Callback (upval), SignalsModule (upval), ExpectFunction (upval), ShellErrorTelemetryModule (upval)
		local function _(Name, BeforePageBuild, p2)
			-- upvalues: CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval)
			return (CreatePageFunction({
				definition = pageDefinition(Name),
				adapter = p2 or JsonAdapterModule,
				beforePageBuild = BeforePageBuild
			}))
		end
		
		ItFunction("runs before the page data first publishes, so a read of what it wrote finds it", function()
			-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), SignalsModule (upval), ExpectFunction (upval)
			local Status = 200
			local Body = "{\"message\":\"hi\"}"
			Callback().respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local t = {}
			local Page = CreatePageFunction({
				definition = pageDefinition("hydrating"),
				adapter = JsonAdapterModule,
				beforePageBuild = function(p2)
					-- upvalues: t (copy)
					t.greeting = p2.message
				end
			})
			local Greetings = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p2)
				-- upvalues: Page (copy), Greetings (copy), t (copy)
				if Page.data(p2) ~= nil then
					table.insert(Greetings, t.greeting)
				end
			end)
			Page.load()
			Effect()
			ExpectFunction(Greetings).toEqual({ "hi" })
		end)
		ItFunction("runs inside the data-update timing window", function()
			-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local List = {}
			local Page = CreatePageFunction({
				definition = pageDefinition("timedHook"),
				adapter = table.freeze({
					encoding = "json",
					encodeRequest = function()
						return {}
					end,
					decode = JsonAdapterModule.decode,
					apply = JsonAdapterModule.apply,
					timing = {
						sink = {
							done = function(p2)
								-- upvalues: List (copy)
								table.insert(List, p2)
							end
						}
					}
				}),
				beforePageBuild = function()
					-- upvalues: CallbackResult (copy)
					CallbackResult.advance(0.25)
				end
			})
			Page.load()
			Page.markPageLoaded()
			local Milestones = List[1].milestones
			ExpectFunction(Milestones.ResponseDataUpdateEnd - Milestones.ResponseDataUpdateBegin).toBe(0.25)
		end)
		ItFunction("loads the page and warns once when it throws", function()
			-- upvalues: Callback (upval), CreatePageFunction (upval), pageDefinition (upval), JsonAdapterModule (upval), ExpectFunction (upval), ShellErrorTelemetryModule (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"message\":\"hi\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Page = CreatePageFunction({
				definition = pageDefinition("throwing"),
				adapter = JsonAdapterModule,
				beforePageBuild = function()
					error("hydrate boom")
				end
			})
			Page.load()
			local List = {}
			
			for _, log in CallbackResult.recorded.logs do
				if log.level == "Warning" and log.tag == "PageRuntime" then
					table.insert(List, log)
				end
			end
			ExpectFunction(Page.uiStatus()).toBe("Resolved")
			ExpectFunction(Page.data()).toEqual({ message = "hi" })
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1].message).toContain("hydrate boom")
			local ErrorKinds = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellErrorTelemetryModule.eventNames.LuaAppShell_Error then
					table.insert(ErrorKinds, value.data.customFields.errorKind)
				end
			end
			ExpectFunction(ErrorKinds).toEqual({ "beforePageBuild" })
			ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		end)
		ItFunction("runs for no response that went stale before it settled", function()
			-- upvalues: Callback (upval), JsonAdapterModule (upval), CreatePageFunction (upval), pageDefinition (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"message\":\"hi\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Count = 0
			local Copy = table.clone(JsonAdapterModule)
			
			function Copy.decode(p2)
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
				
				return p2
			end
			
			CreatePageFunction({
				definition = pageDefinition("stale"),
				adapter = table.freeze(Copy) or JsonAdapterModule,
				beforePageBuild = function()
					-- upvalues: Count (ref)
					Count += 1
				end
			}).load()
			ExpectFunction(Count).toBe(0)
		end)
	end)
	DescribeFunction("recovers a failed load (data.recover)", function()
		-- upvalues: pageDefinition (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ItFunction (upval), Callback (upval), ExpectFunction (upval), CreateEntityStoreModule (upval), SignalsModule (upval), ShellErrorTelemetryModule (upval)
		local Frozen = table.freeze({
			build = function(p2)
				return p2.message
			end,
			restore = function(Message)
				return { message = Message }
			end,
			onStorageError = function() end
		})
		
		local function recoverPage(Recover)
			-- upvalues: pageDefinition (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval)
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = Recover
			Copy.data = table.freeze(Copy1)
			
			return (CreatePageFunction({
				definition = table.freeze(Copy) or Greeting,
				adapter = JsonAdapterModule
			}))
		end
		
		local function persistedPage()
			-- upvalues: recoverPage (copy), Frozen (copy)
			return (recoverPage({
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = Frozen
				}
			}))
		end
		
		local function _(p2, p3)
			p2.setWallTimeMillis(1000000)
			p2.storageValues.RecoverPage = `\{"{p48.identity.userId(false)}":\{"data":"{p49}","lastUpdatedTime":1000,"version":1}}`
		end
		
		ItFunction("keepShown keeps the data already shown when a refresh fails", function()
			-- upvalues: Callback (upval), recoverPage (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"message\":\"shown\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local KeepShown = recoverPage("keepShown")
			KeepShown.load()
			ExpectFunction(KeepShown.servedFrom()).toBe("network")
			local Status1 = 500
			local Body1 = ""
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			KeepShown.refresh()
			ExpectFunction(KeepShown.uiStatus()).toBe("Resolved")
			ExpectFunction(KeepShown.data()).toEqual({ message = "shown" })
			ExpectFunction(KeepShown.servedFrom()).toBe("network")
		end)
		ItFunction("persisted shows the disk copy when the load fails with nothing shown", function()
			-- upvalues: Callback (upval), persistedPage (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local PersistedPageResult = persistedPage()
			PersistedPageResult.load()
			ExpectFunction(PersistedPageResult.uiStatus()).toBe("Resolved")
			ExpectFunction(PersistedPageResult.data()).toEqual({ message = "from disk" })
			ExpectFunction(PersistedPageResult.servedFrom()).toBe("persisted")
		end)
		ItFunction("persisted reads its time to live in days from the function a flag fills, each time", function()
			-- upvalues: Callback (upval), recoverPage (copy), Frozen (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			CallbackResult.setWallTimeMillis(173800000)
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local v1 = 1
			local RecoverPageResult = recoverPage({
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = function()
						-- upvalues: v1 (ref)
						return v1
					end,
					payload = Frozen
				}
			})
			RecoverPageResult.load()
			ExpectFunction(RecoverPageResult.uiStatus()).toBe("Error")
			local CallbackResult1 = Callback()
			CallbackResult1.setWallTimeMillis(1000000)
			CallbackResult1.storageValues.RecoverPage = `\{"{CallbackResult1.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			CallbackResult1.setWallTimeMillis(173800000)
			local Status1 = 500
			local Body1 = ""
			CallbackResult1.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			v1 = 3
			local RecoverPageResult1 = recoverPage({
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = function()
						-- upvalues: v1 (ref)
						return v1
					end,
					payload = Frozen
				}
			})
			RecoverPageResult1.load()
			ExpectFunction(RecoverPageResult1.uiStatus()).toBe("Resolved")
		end)
		ItFunction("persisted runs beforePageBuild on the stored response before showing it", function()
			-- upvalues: Callback (upval), pageDefinition (upval), Frozen (copy), CreatePageFunction (upval), JsonAdapterModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local List = {}
			local List1 = {}
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = Frozen
				}
			}
			Copy.data = table.freeze(Copy1)
			local Page = CreatePageFunction({
				definition = table.freeze(Copy),
				adapter = JsonAdapterModule,
				beforePageBuild = function(p2, p3)
					-- upvalues: List (copy), List1 (copy)
					table.insert(List, p2)
					table.insert(List1, p3)
				end
			})
			Page.load()
			ExpectFunction(Page.servedFrom()).toBe("persisted")
			ExpectFunction(List).toEqual({ { message = "from disk" } })
			ExpectFunction(List1).toEqual({ true })
		end)
		ItFunction("persisted: the stored copy's beforePageBuild, writing with fillMany, keeps a fresh entity's newer fields", function()
			-- upvalues: Callback (upval), CreateEntityStoreModule (upval), ExpectFunction (upval), pageDefinition (upval), Frozen (copy), CreatePageFunction (upval), JsonAdapterModule (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"old name","lastUpdatedTime":1000,"version":1}}`
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local EntityStoreModule = CreateEntityStoreModule(CallbackResult, { name = "RecoverEntities" })
			EntityStoreModule.updateMany({ ["1"] = { name = "new name" } })
			local _, Many2 = EntityStoreModule.getMany({ "1" })
			ExpectFunction(Many2["1"]).toBe(false)
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = Frozen
				}
			}
			Copy.data = table.freeze(Copy1)
			local Page = CreatePageFunction({
				definition = table.freeze(Copy),
				adapter = JsonAdapterModule,
				beforePageBuild = function(p2, p3)
					-- upvalues: EntityStoreModule (copy)
					local config = { ["1"] = { name = p2.message } }
					
					if p3 then
						EntityStoreModule.fillMany(config)
						
						return
					else
						EntityStoreModule.updateMany(config, false)
					end
				end
			})
			Page.load()
			ExpectFunction(Page.servedFrom()).toBe("persisted")
			ExpectFunction(EntityStoreModule.get("1").data(false)).toEqual({ name = "new name" })
			local _, Many2_1 = EntityStoreModule.getMany({ "1" })
			ExpectFunction(Many2_1["1"]).toBe(false)
		end)
		ItFunction("persisted runs beforePageBuild on the live response and then on the stored copy when the live apply throws", function()
			-- upvalues: Callback (upval), pageDefinition (upval), Frozen (copy), JsonAdapterModule (upval), CreatePageFunction (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			local Status = 200
			local Body = "{\"message\":\"live\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local List = {}
			local List1 = {}
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = Frozen
				}
			}
			Copy.data = table.freeze(Copy1)
			local Copy2 = table.clone(JsonAdapterModule)
			
			function Copy2.apply()
				error("apply boom")
			end
			
			local Page = CreatePageFunction({
				definition = table.freeze(Copy),
				adapter = Copy2,
				beforePageBuild = function(p2, p3)
					-- upvalues: List (copy), List1 (copy)
					table.insert(List, p2)
					table.insert(List1, p3)
				end
			})
			Page.load()
			ExpectFunction(Page.servedFrom()).toBe("persisted")
			ExpectFunction(List).toEqual({ { message = "live" }, { message = "from disk" } })
			ExpectFunction(List1).toEqual({ false, true })
		end)
		ItFunction("persisted runs no beforePageBuild on a stored copy that is not a table", function()
			-- upvalues: Callback (upval), pageDefinition (upval), Frozen (copy), JsonAdapterModule (upval), CreatePageFunction (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local List = {}
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = table.freeze({
						build = Frozen.build,
						restore = function(p2)
							return p2
						end,
						onStorageError = function() end
					})
				}
			}
			Copy.data = table.freeze(Copy1)
			local Copy2 = table.clone(JsonAdapterModule)
			
			function Copy2.recover(p2)
				return if type(p2) == "table" then p2 else nil
			end
			
			local Page = CreatePageFunction({
				definition = table.freeze(Copy),
				adapter = Copy2,
				beforePageBuild = function(p2)
					-- upvalues: List (copy)
					table.insert(List, p2)
				end
			})
			Page.load()
			ExpectFunction(Page.uiStatus()).toBe("Error")
			ExpectFunction(List).toEqual({})
		end)
		ItFunction("persisted saves the last good response", function()
			-- upvalues: Callback (upval), persistedPage (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			local Status = 200
			local Body = "{\"message\":\"saved\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			persistedPage().load()
			CallbackResult.advance(0)
			ExpectFunction(CallbackResult.storageValues.RecoverPage).toContain("\"data\":\"saved\"")
		end)
		ItFunction("persisted never serves one user's cached page to the next user on the device", function()
			-- upvalues: Callback (upval), persistedPage (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.set.userId(1)
			local Status = 200
			local Body = "{\"message\":\"for user one\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			persistedPage().load()
			CallbackResult.advance(0)
			local RecoverPage = CallbackResult.storageValues.RecoverPage
			ExpectFunction(RecoverPage).toContain("for user one")
			local CallbackResult1 = Callback()
			CallbackResult1.set.userId(2)
			CallbackResult1.setWallTimeMillis(1000000)
			CallbackResult1.storageValues.RecoverPage = RecoverPage
			local Status1 = 500
			local Body1 = ""
			CallbackResult1.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			local PersistedPageResult = persistedPage()
			PersistedPageResult.load()
			ExpectFunction(PersistedPageResult.uiStatus()).toBe("Error")
			ExpectFunction(PersistedPageResult.servedFrom()).toBe("network")
			ExpectFunction(PersistedPageResult.data()).toBeNil()
		end)
		ItFunction("a rebuild.apply that throws is reported once and the page keeps its data", function()
			-- upvalues: Callback (upval), SignalsModule (upval), JsonAdapterModule (upval), CreatePageFunction (upval), pageDefinition (upval), ShellErrorTelemetryModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"message\":\"hello\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Signal, Signal2 = SignalsModule.createSignal(0)
			local Copy = table.clone(JsonAdapterModule)
			Copy.rebuild = {
				revision = function(p2)
					-- upvalues: Signal (copy)
					return Signal(p2)
				end,
				apply = function()
					error("rebuild boom")
				end
			}
			local Page = CreatePageFunction({
				definition = pageDefinition("rebuilding"),
				adapter = table.freeze(Copy)
			})
			Page.load()
			CallbackResult.advance(0)
			local DataResult = Page.data(false)
			table.clear(CallbackResult.recorded.telemetry)
			CallbackResult.takeReportedErrors()
			Signal2(1)
			CallbackResult.advance(0)
			local ErrorKinds = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellErrorTelemetryModule.eventNames.LuaAppShell_Error then
					table.insert(ErrorKinds, value.data.customFields.errorKind)
				end
			end
			ExpectFunction(ErrorKinds).toEqual({ "rebuild" })
			ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
			ExpectFunction(Page.data(false)).toBe(DataResult)
		end)
		ItFunction("persisted reports once, not per save, when the adapter has no stored form of the response", function()
			-- upvalues: Callback (upval), pageDefinition (upval), Frozen (copy), JsonAdapterModule (upval), CreatePageFunction (upval), ShellErrorTelemetryModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			local Status = 200
			local Body = "{\"message\":\"streamed\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Copy = table.clone((pageDefinition("recovering")))
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "RecoverPage",
					version = 1,
					timeToLiveDays = 30,
					payload = Frozen
				}
			}
			Copy.data = table.freeze(Copy1)
			local Copy2 = table.clone(JsonAdapterModule)
			
			function Copy2.snapshot()
				return nil
			end
			
			local Page = CreatePageFunction({
				definition = table.freeze(Copy),
				adapter = table.freeze(Copy2)
			})
			table.clear(CallbackResult.recorded.telemetry)
			Page.load()
			Page.refresh()
			CallbackResult.advance(0)
			local ErrorKinds = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellErrorTelemetryModule.eventNames.LuaAppShell_Error then
					table.insert(ErrorKinds, value.data.customFields.errorKind)
				end
			end
			ExpectFunction(ErrorKinds).toEqual({ "notPersisted" })
			ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
			ExpectFunction(CallbackResult.storageValues.RecoverPage).toBeUndefined()
		end)
		ItFunction("persisted shows nothing and fails as usual signed out", function()
			-- upvalues: Callback (upval), persistedPage (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(1000000)
			CallbackResult.storageValues.RecoverPage = `\{"{CallbackResult.identity.userId(false)}":\{"data":"from disk","lastUpdatedTime":1000,"version":1}}`
			CallbackResult.set.identity(nil, "signedOut")
			local Status = 500
			local Body = ""
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local PersistedPageResult = persistedPage()
			PersistedPageResult.load()
			ExpectFunction(PersistedPageResult.uiStatus()).toBe("Error")
			ExpectFunction(PersistedPageResult.servedFrom()).toBe("network")
		end)
	end)
	ItFunction("resolves a page without a data definition at once, with no request", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval), callsTo (upval)
		local CallbackResult = Callback()
		local Page = CreatePageFunction({
			definition = table.freeze({ name = "static", title = "Static" }) or Greeting,
			adapter = JsonAdapterModule
		})
		Page.load()
		ExpectFunction(Page.uiStatus()).toBe("Resolved")
		ExpectFunction(#callsTo(CallbackResult, "request")).toBe(0)
	end)
	ItFunction("exposes a declared autoRefresh only on a page that fetches its own data", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Greeting (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		Callback()
		local AutoRefresh = {
			intervalSec = 60,
			input = { requestIntent = "autoRefresh" }
		}
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "autoFetching",
				title = "Auto",
				autoRefresh = AutoRefresh,
				data = {
					request = {
						name = "Auto",
						method = "GET",
						base = "apis",
						path = "/auto/v1",
						encoding = "json"
					}
				}
			}) or Greeting,
			adapter = JsonAdapterModule
		})
		local Page1 = CreatePageFunction({
			definition = table.freeze({
				name = "autoStatic",
				title = "Auto",
				autoRefresh = AutoRefresh
			}) or Greeting,
			adapter = JsonAdapterModule
		})
		local Copy = table.clone(JsonAdapterModule)
		Copy.deriveData = {
			build = function(): string
				return "built"
			end
		}
		local Page2 = CreatePageFunction({
			definition = table.freeze({
				name = "autoDerived",
				title = "Auto",
				autoRefresh = AutoRefresh,
				data = {
					request = {
						name = "AutoD",
						method = "GET",
						base = "apis",
						path = "/autod/v1",
						encoding = "json"
					}
				}
			}),
			adapter = table.freeze(Copy)
		})
		ExpectFunction(Page.autoRefresh).toBe(AutoRefresh)
		ExpectFunction(Page1.autoRefresh).toBeNil()
		ExpectFunction(Page2.autoRefresh).toBeNil()
	end)
	ItFunction("shows the error state and reports when a no-request page's deriveData.build throws, and builds again on retry", function()
		-- upvalues: Callback (upval), JsonAdapterModule (upval), CreatePageFunction (upval), ExpectFunction (upval), callsTo (upval)
		local CallbackResult = Callback()
		local Count = 0
		local Copy = table.clone(JsonAdapterModule)
		Copy.deriveData = {
			build = function(): string
				-- upvalues: Count (ref)
				Count += 1
				
				if Count == 1 then
					error("build boom")
				end
				return "built"
			end
		}
		local Page = CreatePageFunction({
			definition = table.freeze({ name = "derivedStatic", title = "Derived" }),
			adapter = table.freeze(Copy)
		})
		Page.load()
		ExpectFunction(Page.uiStatus(false)).toBe("Error")
		ExpectFunction(Page.data(false)).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		Page.refresh({ cause = "retry" })
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(Page.data(false)).toBe("built")
		ExpectFunction(#callsTo(CallbackResult, "request")).toBe(0)
	end)
	ItFunction("sends the adapter's encodeRequest fields on every send, encoded as the definition declares", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), callsTo (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "bytes", headers = {} }
		end)
		local Count = 0
		local List = {}
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "encoded",
				data = {
					request = {
						name = "encoded",
						method = "POST",
						base = "apis",
						path = "/encoded/v1",
						bodyField = "message",
						encoding = "protobuf"
					}
				}
			}),
			adapter = {
				encoding = "protobuf",
				encodeRequest = function(_)
					-- upvalues: Count (ref)
					Count += 1
					
					return {
						request = { message = buffer.fromstring(`request {Count}`) }
					}
				end,
				decode = function(p2, _)
					-- upvalues: List (copy)
					table.insert(List, p2)
					
					return p2
				end,
				apply = function(p2, _)
					return p2
				end
			}
		})
		Page.load()
		Page.refresh()
		local Request = callsTo(CallbackResult, "request")
		ExpectFunction(#Request).toBe(2)
		ExpectFunction(Request[1][1].body).toBe("request 1")
		ExpectFunction(Request[2][1].body).toBe("request 2")
		ExpectFunction(Request[2][1].headers.Accept).toBe("application/x-protobuf")
		ExpectFunction(Request[2][1].headers["Content-Type"]).toBe("application/x-protobuf")
		ExpectFunction((typeof(List[1]))).toBe("buffer")
	end)
	ItFunction("reads the response in the definition's responseEncoding when it differs from the request's", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), callsTo (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"greeting\":\"hi\"}",
				headers = {}
			}
		end)
		local List = {}
		CreatePageFunction({
			definition = table.freeze({
				name = "mixed",
				data = {
					request = {
						name = "mixed",
						method = "POST",
						base = "apis",
						path = "/mixed/v1",
						bodyField = "message",
						encoding = "protobuf",
						responseEncoding = "json"
					}
				}
			}),
			adapter = {
				encoding = "protobuf",
				encodeRequest = function(_)
					return { request = { message = buffer.fromstring("request") } }
				end,
				decode = function(p2, _)
					-- upvalues: List (copy)
					table.insert(List, p2)
					
					return p2
				end,
				apply = function(p2, _)
					return p2
				end
			}
		}).load()
		local Request = callsTo(CallbackResult, "request")
		ExpectFunction(#Request).toBe(1)
		ExpectFunction(Request[1][1].headers["Content-Type"]).toBe("application/x-protobuf")
		ExpectFunction(Request[1][1].headers.Accept).toBe("application/json")
		ExpectFunction(List[1]).toEqual({ greeting = "hi" })
	end)
	DescribeFunction("loadMore", function()
		-- upvalues: CreatePageFunction (upval), ItFunction (upval), Callback (upval), callsTo (upval), ExpectFunction (upval), SignalsModule (upval), CountNodesModule (upval), PageScrollStoreModule (upval), ConnectEndReachedModule (upval), DriveScrollModule (upval), CreateFunction (upval)
		local Frozen = table.freeze({
			name = "list",
			data = {
				request = {
					name = "list",
					method = "GET",
					base = "apis",
					path = "/list/v1",
					encoding = "json",
					query = { cursor = { kind = "field", field = "cursor" } }
				}
			}
		})
		local Tbl = {}
		local Adapter = {
			encoding = "json",
			encodeRequest = function(_, p2)
				return {
					request = { cursor = if p2 then p2.payload.cursor else nil }
				}
			end,
			decode = function(p2, _)
				return p2
			end,
			apply = function(p2, p3, p4)
				if p4 == nil or p3 == nil then
					return p2
				else
					local Copy = table.clone(p3.items)
					table.move(p2.items, 1, #p2.items, #Copy + 1, Copy)
					
					return { items = Copy, next = p2.next }
				end
			end,
			nextPage = function(p2, Context)
				return if p2 == nil or p2.next == nil then nil else {
					payload = { cursor = p2.next, context = Context },
					timer = if type(Context) == "table" then Context.timer else nil
				}
			end,
			onSettled = function(p2)
				-- upvalues: Tbl (copy)
				table.insert(Tbl, p2)
			end
		}
		
		local function _()
			-- upvalues: Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy)
			table.clear(Tbl)
			
			return (CreatePageFunction({ definition = Frozen, adapter = Adapter }))
		end
		
		ItFunction("sends the next page's request, merges it through apply and tells onSettled the page", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), callsTo (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local Status1 = 200
			local Body1 = "{\"items\":[2]}"
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			Page.loadMore("context")
			ExpectFunction(callsTo(CallbackResult, "request")[2][1].url).toBe("https://apis.roblox.com/list/v1?cursor=2")
			ExpectFunction(Page.data()).toEqual({ items = { 1, 2 } })
			ExpectFunction(Tbl[2].page).toEqual({ payload = { cursor = "2", context = "context" } })
			ExpectFunction(Tbl[1].page).toBeNil()
			Page.loadMore()
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			local Status2 = 200
			local Body2 = "{\"items\":[3]}"
			CallbackResult.respond(function()
				-- upvalues: Status2 (copy), Body2 (copy)
				return {
					ok = Status2 >= 200 and Status2 < 300,
					status = Status2,
					body = Body2,
					headers = {}
				}
			end)
			Page.refresh()
			ExpectFunction(callsTo(CallbackResult, "request")[3][1].url).toBe("https://apis.roblox.com/list/v1")
			ExpectFunction(Page.data()).toEqual({ items = { 3 } })
		end)
		ItFunction("keeps the feed when a next page fails, clears loadingMore, and the next loadMore sends again", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local Status1 = 500
			local Body1 = ""
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			local HoldResult: () -> () = CallbackResult.hold()
			Page.loadMore()
			ExpectFunction(Page.isLoadingMore()).toBe(true)
			HoldResult()
			ExpectFunction(Page.uiStatus()).toBe("Resolved")
			ExpectFunction(Page.data()).toEqual({ next = "2", items = { 1 } })
			ExpectFunction(Page.isLoadingMore()).toBe(false)
			local Status2 = 200
			local Body2 = "{\"items\":[2]}"
			CallbackResult.respond(function()
				-- upvalues: Status2 (copy), Body2 (copy)
				return {
					ok = Status2 >= 200 and Status2 < 300,
					status = Status2,
					body = Body2,
					headers = {}
				}
			end)
			Page.loadMore()
			ExpectFunction(Page.data()).toEqual({ items = { 1, 2 } })
		end)
		ItFunction("settles a failed next page as recovered over the shown data, with no disk read", function()
			-- upvalues: Callback (upval), Frozen (copy), Tbl (copy), CreatePageFunction (upval), Adapter (copy), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			local Count = 0
			local Copy = table.clone(Frozen)
			local Copy1 = table.clone(Copy.data)
			Copy1.recover = {
				persisted = {
					key = "ListCache",
					version = 1,
					timeToLiveDays = 30,
					payload = {
						build = function(): string
							return "{}"
						end,
						restore = function()
							-- upvalues: Count (ref)
							Count += 1
							
							return nil
						end,
						onStorageError = function() end
					}
				}
			}
			Copy.data = table.freeze(Copy1)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = table.freeze(Copy), adapter = Adapter })
			Page.load()
			local Status1 = 500
			local Body1 = ""
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			Page.loadMore()
			ExpectFunction(Count).toBe(0)
			ExpectFunction(Page.uiStatus()).toBe("Resolved")
			ExpectFunction(Page.data()).toEqual({ next = "2", items = { 1 } })
			ExpectFunction(Page.servedFrom()).toBe("network")
			ExpectFunction(Page.isLoadingMore()).toBe(false)
			ExpectFunction(Tbl[2].isOk).toBe(false)
		end)
		ItFunction("SHOULD flip the spinner signal at most twice and create no signal on a failed load-more", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), SignalsModule (upval), CountNodesModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local Status1 = 500
			local Body1 = ""
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			local HoldResult = CallbackResult.hold()
			local Count = -1
			local Effect: () -> () = SignalsModule.createEffect(function(p2)
				-- upvalues: Page (copy), Count (ref)
				Page.isLoadingMore(p2)
				Count += 1
			end)
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: Page (copy), HoldResult (copy)
				Page.loadMore()
				HoldResult()
			end)
			Effect()
			ExpectFunction(Page.data()).toEqual({ next = "2", items = { 1 } })
			ExpectFunction(Count).toBeLessThanOrEqual(2)
			ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(0)
		end)
		ItFunction("replaces an in-flight next page with a forced refresh, which sends page 1 and drops the next page", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local Status1 = 200
			local Body1 = "{\"items\":[2]}"
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			local HoldResult: () -> () = CallbackResult.hold()
			Page.loadMore()
			ExpectFunction(Page.isLoadingMore()).toBe(true)
			local Status2 = 200
			local Body2 = "{\"items\":[\"filtered\"]}"
			CallbackResult.respond(function()
				-- upvalues: Status2 (copy), Body2 (copy)
				return {
					ok = Status2 >= 200 and Status2 < 300,
					status = Status2,
					body = Body2,
					headers = {}
				}
			end)
			Page.refresh()
			HoldResult()
			ExpectFunction(callsTo(CallbackResult, "request")[3][1].url).toBe("https://apis.roblox.com/list/v1")
			ExpectFunction(Page.data()).toEqual({ items = { "filtered" } })
			ExpectFunction(Page.isLoadingMore()).toBe(false)
		end)
		ItFunction("sends the next page again when the end zone is left and re-entered after a failure", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), PageScrollStoreModule (upval), ConnectEndReachedModule (upval), DriveScrollModule (upval), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local PageScrollStoreModuleResult = PageScrollStoreModule()
			local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, {
				onEndReached = function()
					-- upvalues: Page (copy)
					Page.loadMore()
				end
			})
			DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
			PageScrollStoreModuleResult.setContentHeight(300)
			local Status1 = 500
			local Body1 = ""
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 200)
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 0)
			DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 200)
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(3)
			ConnectEndReachedModuleResult()
		end)
		ItFunction("times a next page on its owner's timer, which the owner finishes", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), CreateFunction (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			Page.markPageLoaded()
			local CreateResult = CreateFunction(CallbackResult.clock)
			CreateResult.start("loadMore")
			local List = {}
			CreateResult.addSink({
				done = function(p2)
					-- upvalues: List (copy)
					table.insert(List, p2)
				end
			})
			local Status1 = 200
			local Body1 = "{\"items\":[2]}"
			CallbackResult.respond(function()
				-- upvalues: Status1 (copy), Body1 (copy)
				return {
					ok = Status1 >= 200 and Status1 < 300,
					status = Status1,
					body = Body1,
					headers = {}
				}
			end)
			Page.loadMore({ timer = CreateResult })
			ExpectFunction(#List).toBe(0)
			CreateResult.finish()
			ExpectFunction(#List).toBe(1)
		end)
		ItFunction("joins a send already in flight instead of queueing the next page", function()
			-- upvalues: Callback (upval), Tbl (copy), CreatePageFunction (upval), Frozen (copy), Adapter (copy), ExpectFunction (upval), callsTo (upval)
			local CallbackResult = Callback()
			local Status = 200
			local Body = "{\"items\":[1],\"next\":\"2\"}"
			CallbackResult.respond(function()
				-- upvalues: Status (copy), Body (copy)
				return {
					ok = Status >= 200 and Status < 300,
					status = Status,
					body = Body,
					headers = {}
				}
			end)
			table.clear(Tbl)
			local Page = CreatePageFunction({ definition = Frozen, adapter = Adapter })
			Page.load()
			local Callback1: (any) -> () = nil
			
			function CallbackResult.transport.request(p2, p3)
				-- upvalues: CallbackResult (copy), Callback1 (ref)
				table.insert(CallbackResult.calls, {
					hostInterface = "transport",
					method = "request",
					arguments = { p2 }
				})
				Callback1 = p3
				
				return function() end
			end
			
			Page.refresh()
			Page.loadMore()
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			assert(Callback1, "the refresh is in flight")
			Callback1({
				ok = true,
				status = 200,
				body = "{\"items\":[9]}",
				headers = {}
			})
			ExpectFunction(#callsTo(CallbackResult, "request")).toBe(2)
			ExpectFunction(Page.data()).toEqual({ items = { 9 } })
		end)
	end)
end)