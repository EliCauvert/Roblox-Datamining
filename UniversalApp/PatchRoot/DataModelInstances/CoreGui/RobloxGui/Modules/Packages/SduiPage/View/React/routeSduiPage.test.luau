local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local RouteSduiPageModule = require(Parent.SduiPage.routeSduiPage)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEach)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
local Frozen = table.freeze({
	name = "RouteProbe",
	route = "RouteProbe",
	adapter = "sdui",
	data = {
		request = {
			name = "GetRouteProbe",
			method = "POST",
			base = "apis",
			path = "/route-probe/v1",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json"
		}
	},
	sduiPage = {
		surfaceKey = "RouteProbeSurface",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse"
		}
	}
})

local function probePage(p1)
	-- upvalues: Parent (copy)
	local config = { count = 0 }
	local List = {}
	
	return {
		viewModel = function(_)
			-- upvalues: List (copy)
			local config = { probe = true }
			table.insert(List, config)
			
			return config
		end,
		extensions = p1 or {},
		runtime = {
			react = function()
				-- upvalues: config (copy), Parent (upval)
				config.count += 1
				
				return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
			end
		},
		fixtures = function()
			return { probe = "{}" }
		end
	}, config, List
end

local function _(p1)
	local config = { count = 0 }
	
	function p1.transport.request()
		-- upvalues: config (copy)
		config.count += 1
		
		return function() end
	end
	
	return config
end

DescribeFunction("routeSduiPage", function()
	-- upvalues: ItFunction (copy), Callback (copy), probePage (copy), RouteSduiPageModule (copy), Frozen (copy), Callback1 (copy), ExpectFunction (copy), GetFunction (copy)
	ItFunction("SHOULD make the page's own ViewModel, with the SDUI fields, the entry's ViewModel and its one node", function()
		-- upvalues: Callback (upval), probePage (upval), RouteSduiPageModule (upval), Frozen (upval), Callback1 (upval), ExpectFunction (upval), GetFunction (upval)
		local config = { count = 0 }
		
		Callback().transport.request = function()
			-- upvalues: config (copy)
			config.count += 1
			
			return function() end
		end
		
		local ProbePageResult, _, ProbePageResult3 = probePage()
		local CallbackResult = Callback1(RouteSduiPageModule(Frozen, ProbePageResult), { name = "RouteProbe" })
		ExpectFunction(#ProbePageResult3).toBe(1)
		ExpectFunction(CallbackResult.viewModel.probe).toBe(true)
		ExpectFunction(CallbackResult.viewModel.sduiRoot).never.toBeNil()
		local RootsResultEntry = GetFunction().roots()[CallbackResult.entry.key]
		ExpectFunction(RootsResultEntry).never.toBeNil()
		ExpectFunction(#RootsResultEntry.children).toBe(0)
		ExpectFunction(RootsResultEntry.viewModel).toBe(CallbackResult.viewModel)
	end)
	ItFunction("SHOULD send the request at navigate, and none for a stub", function()
		-- upvalues: Callback (upval), RouteSduiPageModule (upval), Frozen (upval), probePage (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local config = { count = 0 }
		
		function CallbackResult.transport.request()
			-- upvalues: config (copy)
			config.count += 1
			
			return function() end
		end
		
		local config1 = { value = true }
		local RouteSduiPageModuleResult = RouteSduiPageModule(Frozen, (probePage({
			isStub = function()
				-- upvalues: config1 (copy)
				return config1.value
			end
		})))
		RouteSduiPageModuleResult.preload({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = {}
		})
		ExpectFunction(config.count).toBe(0)
		config1.value = false
		RouteSduiPageModuleResult.preload({
			key = "entry-2",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = {}
		})
		ExpectFunction(config.count).toBe(1)
	end)
	ItFunction("SHOULD call the preload and entry hooks with the runtime's defaults", function()
		-- upvalues: Callback (upval), RouteSduiPageModule (upval), Frozen (upval), probePage (upval), Callback1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local config = { count = 0 }
		
		function CallbackResult.transport.request()
			-- upvalues: config (copy)
			config.count += 1
			
			return function() end
		end
		
		local List = {}
		local RouteSduiPageModuleResult = RouteSduiPageModule(Frozen, (probePage({
			preload = function(p1, Callback: (any) -> ())
				-- upvalues: List (copy)
				table.insert(List, "preload")
				Callback(p1)
			end,
			createEntryViewModel = function(p1, Callback)
				-- upvalues: List (copy)
				table.insert(List, "createEntryViewModel")
				
				return Callback(p1)
			end
		})))
		RouteSduiPageModuleResult.preload({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = {}
		})
		Callback1(RouteSduiPageModuleResult)
		ExpectFunction(List).toEqual({ "preload", "createEntryViewModel" })
		ExpectFunction(config.count).toBe(1)
	end)
	ItFunction("SHOULD load the React half on the first react() only and keep one component; fixtures pass through", function()
		-- upvalues: Callback (upval), probePage (upval), RouteSduiPageModule (upval), Frozen (upval), ExpectFunction (upval)
		Callback()
		local ProbePageResult, ProbePageResult2 = probePage()
		local RouteSduiPageModuleResult = RouteSduiPageModule(Frozen, ProbePageResult)
		ExpectFunction(ProbePageResult2.count).toBe(0)
		ExpectFunction(RouteSduiPageModuleResult.react()).toBe((RouteSduiPageModuleResult.react()))
		ExpectFunction(ProbePageResult2.count).toBe(1)
		ExpectFunction(RouteSduiPageModuleResult.fixtures).toBe(ProbePageResult.fixtures)
	end)
end)