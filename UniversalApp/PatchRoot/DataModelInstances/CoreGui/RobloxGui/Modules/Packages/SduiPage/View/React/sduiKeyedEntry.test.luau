local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateEntryScopeModule = require(Parent.AppShell.createEntryScope)
local CreateSduiPageResourceModule = require(Parent.SduiPage.createSduiPageResource)
local RouteSduiPageModule = require(Parent.SduiPage.routeSduiPage)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEach)
local Count = 0

local function _(p1, p2)
	-- upvalues: Count (ref), Callback (copy)
	Count += 1
	
	return Callback(p1, p2)
end

local Callback1 = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
local Frozen = table.freeze({
	name = "KeyedProbe",
	route = "KeyedProbe",
	adapter = "sdui",
	data = {
		request = {
			name = "GetKeyedProbe",
			method = "POST",
			base = "apis",
			path = "/keyed-probe/v1",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json"
		}
	},
	requestOptions = { requestFields = { session_id = { owned = true } } },
	sduiPage = {
		surfaceKey = "KeyedProbeSurface",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse",
			request = "HomePageRequest"
		}
	}
})

local function recordSends(p1)
	local List = {}
	local Tbl = {}
	
	function p1.transport.request(p2, Callback)
		-- upvalues: List (copy), Tbl (copy)
		table.insert(List, string.match(if typeof(p2.body) == "buffer" then buffer.tostring(p2.body) else p2.body, "id%-(%w+)") or "?")
		table.insert(Tbl, function()
			-- upvalues: Callback (copy)
			Callback({
				isOk = true,
				status = 200,
				body = buffer.fromstring("{}"),
				headers = {}
			})
		end)
		
		return function() end
	end
	
	return List, function()
		-- upvalues: Tbl (copy)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end
end

local Extensions = {
	dataKey = function(p2): string
		return `Keyed-{p2.id}`
	end,
	requestFields = function(p2)
		return { session_id = `id-{p2.id}` }
	end,
	isStub = function(p2): boolean
		return p2.stub == true
	end
}

local function keyedRoute()
	-- upvalues: RouteSduiPageModule (copy), Frozen (copy), Extensions (copy), Parent (copy)
	local Page = nil
	
	return RouteSduiPageModule(Frozen, {
		viewModel = function(p2)
			-- upvalues: Page (ref)
			Page = p2.page
			
			return {}
		end,
		extensions = Extensions,
		runtime = {
			react = function()
				-- upvalues: Parent (upval)
				return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
			end
		},
		fixtures = function()
			return {}
		end
	}), function()
		-- upvalues: Page (ref)
		return Page
	end
end

DescribeFunction("an SDUI entry keyed by its route parameters", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), recordSends (copy), keyedRoute (copy), Count (ref), Callback (copy), ExpectFunction (copy), CreateEntryScopeModule (copy), CreateSduiPageResourceModule (copy), Frozen (copy), Extensions (copy)
	ItFunction("SHOULD send one request for a new key, and refresh the resource the new key chose", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local RecordSendsResult, RecordSendsResult2 = recordSends((Callback1()))
		local KeyedRouteResult, KeyedRouteResult2 = keyedRoute()
		Count += 1
		local CallbackResult = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		ExpectFunction(RecordSendsResult).toEqual({ "a" })
		CallbackResult.setRouteParameters({ id = "b" })
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b" })
		RecordSendsResult2()
		KeyedRouteResult2().pullToRefresh.dispatch("pull")
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b", "b" })
	end)
	ItFunction("SHOULD show the status of the resource the new key chose", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		local _, RecordSendsResult2 = recordSends(CallbackResult)
		local KeyedRouteResult, KeyedRouteResult2 = keyedRoute()
		Count += 1
		local CallbackResult1 = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		CallbackResult.advance(1)
		RecordSendsResult2()
		ExpectFunction(KeyedRouteResult2().showLoading(false)).toBe(false)
		CallbackResult1.setRouteParameters({ id = "b" })
		ExpectFunction(KeyedRouteResult2().showLoading(false)).toBe(true)
	end)
	ItFunction("SHOULD release the resource it switched away from, so an account switch re-sends only the current key", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		local RecordSendsResult, RecordSendsResult2 = recordSends(CallbackResult)
		local KeyedRouteResult = keyedRoute()
		Count += 1
		local CallbackResult1 = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		RecordSendsResult2()
		CallbackResult1.setRouteParameters({ id = "b" })
		RecordSendsResult2()
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b" })
		CallbackResult.set.userId(2)
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b", "b" })
	end)
	ItFunction("SHOULD preload the resource the new key chose when the entry is re-entered", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		local RecordSendsResult, RecordSendsResult2 = recordSends(CallbackResult)
		local KeyedRouteResult = keyedRoute()
		Count += 1
		local CallbackResult1 = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		RecordSendsResult2()
		CallbackResult1.setRouteParameters({ id = "b" })
		RecordSendsResult2()
		CallbackResult.advance(3600)
		CallbackResult1.reenter(CallbackResult.clock.now())
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b", "b" })
	end)
	ItFunction("SHOULD release the resource a route preload held, when the key changes", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), CreateEntryScopeModule (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		local RecordSendsResult, RecordSendsResult2 = recordSends(CallbackResult)
		local KeyedRouteResult = keyedRoute()
		local EntryScopeModule, EntryScopeModule2 = CreateEntryScopeModule()
		KeyedRouteResult.preload({
			source = "navigate",
			key = `KeyedProbe-{Count + 1}`,
			at = CallbackResult.clock.now(),
			scope = EntryScopeModule,
			routeParameters = { id = "a" }
		})
		Count += 1
		local CallbackResult1 = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		RecordSendsResult2()
		CallbackResult1.setRouteParameters({ id = "b" })
		RecordSendsResult2()
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b" })
		CallbackResult.set.userId(2)
		ExpectFunction(RecordSendsResult).toEqual({ "a", "b", "b" })
		EntryScopeModule2()
	end)
	ItFunction("SHOULD hold the entry's own scope as the resource's front holder after a key change", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), CreateSduiPageResourceModule (upval), Frozen (upval), Extensions (upval), ExpectFunction (upval)
		local _, RecordSendsResult2 = recordSends((Callback1()))
		local KeyedRouteResult = keyedRoute()
		Count += 1
		local CallbackResult = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		RecordSendsResult2()
		CallbackResult.setRouteParameters({ id = "b" })
		ExpectFunction(CreateSduiPageResourceModule(Frozen, Extensions, { id = "b" }).holders.front(false).scope).toBe(CallbackResult.entry.scope)
	end)
	ItFunction("SHOULD send nothing when a merge turns the entry into a stub", function()
		-- upvalues: Callback1 (upval), recordSends (upval), keyedRoute (upval), Count (upval), Callback (upval), ExpectFunction (upval)
		local RecordSendsResult, RecordSendsResult2 = recordSends((Callback1()))
		local KeyedRouteResult = keyedRoute()
		Count += 1
		local CallbackResult = Callback(KeyedRouteResult, {
			name = "KeyedProbe",
			changingRouteParameters = true,
			routeParameters = { id = "a" }
		})
		RecordSendsResult2()
		CallbackResult.setRouteParameters({ id = "c", stub = true })
		ExpectFunction(RecordSendsResult).toEqual({ "a" })
	end)
end)