local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local RouteSduiPageModule = require(Parent.SduiPage.routeSduiPage)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEach)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function definitionFor(Name, p1)
	local Data = {
		request = {
			method = "POST",
			base = "apis",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json",
			name = `Get{Name}`,
			path = `/{Name}/v1`
		}
	}
	
	if p1 then
		Data.recover = {
			persisted = {
				key = "SduiBeforePageBuildRestore",
				version = 1,
				timeToLiveDays = 30,
				payload = {
					build = function(): string
						return "stored"
					end,
					restore = function()
						return { request_id = "req-disk" }
					end,
					onStorageError = function() end
				}
			}
		}
	end
	return table.freeze({
		adapter = "sdui",
		name = Name,
		route = Name,
		data = Data,
		sduiPage = {
			surfaceKey = `{Name}Surface`,
			proto = {
				package = "apppageplatform.home.home_page",
				response = "HomePageResponse"
			}
		}
	})
end

local function recorder(Definition)
	-- upvalues: CreatePageFunction (copy)
	local List = {}
	
	return {
		beforePageBuild = function(p1, RouteParameters, IsStoredCopy)
			-- upvalues: CreatePageFunction (upval), Definition (copy), List (copy)
			table.insert(List, {
				requestId = p1.request_id,
				routeParameters = RouteParameters,
				isStoredCopy = IsStoredCopy,
				status = CreatePageFunction({ adapter = nil, key = nil, definition = Definition }).uiStatus(false)
			})
		end
	}, List
end

local function _(p1)
	local List = {}
	
	function p1.transport:request(Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			complete = function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end,
			fail = function()
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 500, body = "", headers = {} })
			end
		})
		
		return function() end
	end
	
	return List
end

local function pageWith(Extensions)
	-- upvalues: Parent (copy)
	return {
		viewModel = function()
			return { probe = true }
		end,
		extensions = Extensions,
		runtime = {
			react = function()
				-- upvalues: Parent (upval)
				return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
			end
		},
		fixtures = function()
			return { probe = "{}" }
		end
	}
end

DescribeFunction("routeSduiPage beforePageBuild", function()
	-- upvalues: ItFunction (copy), Callback (copy), definitionFor (copy), recorder (copy), RouteSduiPageModule (copy), pageWith (copy), ExpectFunction (copy), Callback1 (copy)
	ItFunction("SHOULD run through the preload with the response and route parameters before the page data publishes", function()
		-- upvalues: Callback (upval), definitionFor (upval), recorder (upval), RouteSduiPageModule (upval), pageWith (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local PreloadHook = definitionFor("PreloadHook", false)
		local RecorderResult, RecorderResult2 = recorder(PreloadHook)
		RouteSduiPageModule(PreloadHook, (pageWith(RecorderResult))).preload({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = { id = "7" }
		})
		ExpectFunction(#List).toBe(1)
		List[1].complete("{\"request_id\":\"req-live\"}")
		ExpectFunction(RecorderResult2).toEqual({
			{
				requestId = "req-live",
				isStoredCopy = false,
				status = "Loading",
				routeParameters = { id = "7" }
			}
		})
	end)
	ItFunction("SHOULD run through the entry's mount when no preload created the resource", function()
		-- upvalues: Callback (upval), definitionFor (upval), recorder (upval), RouteSduiPageModule (upval), pageWith (upval), Callback1 (upval), ExpectFunction (upval)
		local List = {}
		
		Callback().transport.request = function(_, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local MountHook = definitionFor("MountHook", false)
		local RecorderResult, RecorderResult2 = recorder(MountHook)
		Callback1(RouteSduiPageModule(MountHook, (pageWith(RecorderResult))), { name = "MountHook", routeParameters = { id = "8" } })
		ExpectFunction(#List).toBe(1)
		List[1].complete("{\"request_id\":\"req-live\"}")
		ExpectFunction(RecorderResult2).toEqual({
			{
				requestId = "req-live",
				isStoredCopy = false,
				status = "Loading",
				routeParameters = { id = "8" }
			}
		})
	end)
	ItFunction("SHOULD pass isStoredCopy = true when the page recovers from its disk copy", function()
		-- upvalues: Callback (upval), definitionFor (upval), recorder (upval), RouteSduiPageModule (upval), pageWith (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		CallbackResult.setWallTimeMillis(1000000)
		CallbackResult.storageValues.SduiBeforePageBuildRestore = `\{"{CallbackResult.identity.userId(false)}":\{"data":"stored","lastUpdatedTime":1000,"version":1}}`
		local RecoverHook = definitionFor("RecoverHook", true)
		local RecorderResult, RecorderResult2 = recorder(RecoverHook)
		RouteSduiPageModule(RecoverHook, (pageWith(RecorderResult))).preload({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = { id = "9" }
		})
		List[1].fail()
		ExpectFunction(RecorderResult2).toEqual({
			{
				requestId = "req-disk",
				isStoredCopy = true,
				status = "Loading",
				routeParameters = { id = "9" }
			}
		})
		CallbackResult.takeReportedErrors()
	end)
end)
DescribeFunction("routeSduiPage preload", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), definitionFor (copy), RouteSduiPageModule (copy), pageWith (copy), CreatePageFunction (copy), ExpectFunction (copy)
	ItFunction("SHOULD give the preloaded page's contexts the route entry holding the resource", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), definitionFor (upval), RouteSduiPageModule (upval), pageWith (upval), CreatePageFunction (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		InstallTestEnvironmentModule()
		local List = {}
		
		function CallbackResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local PreloadEntry = definitionFor("PreloadEntry", false)
		RouteSduiPageModule(PreloadEntry, (pageWith({}))).preload({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			scope = { onDispose = function() end },
			routeParameters = { id = "7" }
		})
		List[1].complete("{\"request_id\":\"r\",\"page_entries\":[{\"page_entry\":{\"roblox_component\":\"Title\",\"identifier\":\"\"},\"input_data\":{\"sandbox_content\":{\"entry_map\":{\"alpha\":{\"title\":\"a1\"}}}}}],\"templates\":{\"t\":{\"roblox_component\":\"Title\",\"template\":{\"text\":{\"shared\":{\"component_type\":\"UI_COMPONENT_TYPE_TEXT\"},\"props\":{\"text\":{\"literal\":\"x\"}}}}}}}")
		local _, Value = next(CreatePageFunction({ adapter = nil, key = nil, definition = PreloadEntry }).data(false).entries)
		local SduiRouteInfo = Value.config.hostBuilderConfig.getSduiRouteInfo()
		ExpectFunction(SduiRouteInfo).never.toBeNil()
		ExpectFunction(SduiRouteInfo.entry).never.toBeNil()
		ExpectFunction(SduiRouteInfo.entry.key).toBe("entry-1")
	end)
end)