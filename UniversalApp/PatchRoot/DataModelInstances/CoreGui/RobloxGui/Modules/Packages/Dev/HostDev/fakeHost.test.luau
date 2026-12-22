local Parent = script:FindFirstAncestor("HostDev").Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local CreateDialogRouteModule = require(Parent.Host.createDialogRoute)
local CreatePageRouteModule = require(Parent.Host.createPageRoute)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DefineIdentityConformanceModule: (any, any, any) -> () = require(Parent.Dev.HostDev.defineIdentityConformance)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
DescribeFunction("createFakeHost", function()
	-- upvalues: ItFunction (copy), CreateFakeHostModule (copy), ExpectFunction (copy), CreatePageRouteModule (copy), SignalsModule (copy), DefaultHostFlagsModule (copy), Jest (copy), Parent (copy), CreateDialogRouteModule (copy)
	ItFunction("reports a throwing web view callback and carries on, as the engine reference does", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local List = {}
		FakeHostModule.webView.onAnyMessage(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		FakeHostModule.webView.open({
			url = "https://a",
			onClosed = function()
				error("closed broke")
			end,
			onMessage = function()
				error("message broke")
			end
		})
		local OpenResult = FakeHostModule.webView.open({ url = "https://b" })
		FakeHostModule.simulateMessage("hi")
		FakeHostModule.simulateWindowClosed()
		ExpectFunction(List).toEqual({ "hi" })
		ExpectFunction(OpenResult.state()).toBe("open")
		ExpectFunction(#FakeHostModule.takeReportedErrors()).toBe(2)
	end)
	ItFunction("queues web view sessions on one window and tells the user's close from close()", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local List = {}
		local List1 = {}
		local OpenResult = FakeHostModule.webView.open({
			url = "https://b",
			onClosed = function()
				-- upvalues: List (copy)
				table.insert(List, "b")
			end
		})
		ExpectFunction(FakeHostModule.webView.open({
			url = "https://a",
			onClosed = function()
				-- upvalues: List (copy)
				table.insert(List, "a")
			end,
			onMessage = function(p1)
				-- upvalues: List1 (copy)
				table.insert(List1, p1)
			end
		}).state()).toBe("open")
		ExpectFunction(OpenResult.state()).toBe("waiting")
		FakeHostModule.simulateMessage("hi")
		FakeHostModule.simulateWindowClosed()
		ExpectFunction(List1).toEqual({ "hi" })
		ExpectFunction(List).toEqual({ "a" })
		ExpectFunction(FakeHostModule.calls[#FakeHostModule.calls]).toEqual({
			hostInterface = "webView",
			method = "closeWindow",
			arguments = { "https://a" }
		})
		ExpectFunction(OpenResult.state()).toBe("open")
		OpenResult.close()
		ExpectFunction(List).toEqual({ "a" })
		ExpectFunction(FakeHostModule.openWebViewUrls()).toEqual({})
		ExpectFunction(FakeHostModule.webView.status().isOpen).toBe(true)
	end)
	ItFunction("keeps the first openedAt while the status is open and closes it on the user's close", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local OpenedAt = FakeHostModule.webView.status().openedAt
		FakeHostModule.webView.open({ url = "https://a" }).close()
		FakeHostModule.advance(5)
		FakeHostModule.webView.open({ url = "https://b" })
		ExpectFunction(FakeHostModule.webView.status().isOpen).toBe(true)
		ExpectFunction(FakeHostModule.webView.status().url).toBe("https://b")
		ExpectFunction(FakeHostModule.webView.status().openedAt).toBe(OpenedAt)
		FakeHostModule.simulateWindowClosed()
		local StatusResult = FakeHostModule.webView.status()
		ExpectFunction(StatusResult.openedAt).toBe(OpenedAt)
		ExpectFunction(StatusResult.isOpen).toBe(false)
		ExpectFunction(StatusResult.closedAt).toBe(FakeHostModule.clock.now())
	end)
	ItFunction("records navigateRoute as a navigate to the token's route and holds the payload under the entry key it makes", function()
		-- upvalues: CreateFakeHostModule (upval), CreatePageRouteModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local WebPage = CreatePageRouteModule("WebPage")
		FakeHostModule.navigation.navigateRoute(WebPage, { url = "a" }, "payload")
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("WebPage")
		ExpectFunction(WebPage.payloadOf("WebPage-1")).toBe("payload")
		ExpectFunction(FakeHostModule.navigation.analyticsRouteNames(false)).toEqual({ "WebPage" })
		ExpectFunction(FakeHostModule.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "WebPage",
				routeParameters = { url = "a" }
			}
		})
	end)
	ItFunction("records calls in order with their arguments", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.navigation.navigate("Profile", { userId = "1" })
		FakeHostModule.analytics.reportError("boom", { page = "Home" })
		ExpectFunction(FakeHostModule.calls).toEqual({
			{
				hostInterface = "navigation",
				method = "navigate",
				arguments = { "Profile", { userId = "1" } }
			},
			{
				hostInterface = "analytics",
				method = "reportError",
				arguments = { "boom", { page = "Home" } }
			}
		})
		ExpectFunction(FakeHostModule.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "Profile",
				routeParameters = { userId = "1" }
			}
		})
		ExpectFunction(FakeHostModule.takeReportedErrors()).toEqual({ "boom" })
		ExpectFunction(FakeHostModule.takeReportedErrors()).toEqual({})
	end)
	ItFunction("records analytics.log* as the engine's TelemetryService calls, in order, with the enum items", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local Config = {
			eventName = "e",
			description = "d",
			backends = { "EventIngest" },
			lastUpdated = { 26, 11, 20 }
		}
		local StandardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		FakeHostModule.analytics.logEvent(Config, {
			standardizedFields = StandardizedFields,
			customFields = { count = 1 }
		})
		FakeHostModule.analytics.logCounter(Config)
		FakeHostModule.analytics.logStat(Config, { customFields = {} }, 3)
		ExpectFunction(FakeHostModule.recorded.telemetry).toEqual({
			{
				method = "LogEvent",
				config = Config,
				data = {
					standardizedFields = StandardizedFields,
					customFields = { count = 1 }
				}
			},
			{ method = "LogCounter", config = Config },
			{
				method = "LogStat",
				value = 3,
				config = Config,
				data = { customFields = {} }
			}
		})
		ExpectFunction(#FakeHostModule.calls).toBe(3)
	end)
	ItFunction("records experiments.logExposure in order", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.experiments.logExposure("Layer.A", "user")
		FakeHostModule.experiments.logExposure("Layer.B", "flagLinked")
		ExpectFunction(FakeHostModule.recorded.exposures).toEqual({
			{ layer = "Layer.A", kind = "user" },
			{ layer = "Layer.B", kind = "flagLinked" }
		})
	end)
	ItFunction("records launchExperience with its options", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.launchExperience(7, { isPrivateServer = true, joinAttemptId = "a" })
		ExpectFunction(FakeHostModule.calls[1]).toEqual({
			hostInterface = "launch",
			method = "launchExperience",
			arguments = { 7, { isPrivateServer = true, joinAttemptId = "a" } }
		})
	end)
	ItFunction("answers experiments.policy from its policies option, else nil", function()
		-- upvalues: ExpectFunction (upval), CreateFakeHostModule (upval)
		ExpectFunction(CreateFakeHostModule().experiments.policy("SearchBar", false)).toBeNil()
		local FakeHostModule = CreateFakeHostModule({ policies = { SearchBar = true } })
		ExpectFunction(FakeHostModule.experiments.policy("SearchBar", false)).toBe(true)
		ExpectFunction(FakeHostModule.experiments.policy("Other", false)).toBeNil()
	end)
	ItFunction("set.policies replaces the policy object and reruns a scoped reader", function()
		-- upvalues: CreateFakeHostModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule({ policies = { SearchBar = false } })
		local Count = 0
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: Count (ref), FakeHostModule (copy)
			Count += 1
			
			return FakeHostModule.experiments.policy("SearchBar", p1)
		end)
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Computed (copy)
			Computed(p1)
		end)
		local Count1: number = Count
		FakeHostModule.set.policies({ SearchBar = true })
		ExpectFunction(Computed(false)).toBe(true)
		ExpectFunction(Count).toBe(Count1 + 1)
		Effect()
	end)
	ItFunction("set.policyUserId moves policyUserId with that key's policies in one batch; set.policies leaves the user", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval), SignalsModule (upval)
		local FakeHostModule = CreateFakeHostModule({ policies = { SearchBar = false } })
		ExpectFunction(FakeHostModule.experiments.policyUserId(false)).toBeNil()
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: FakeHostModule (copy), List (copy)
			table.insert(List, `{FakeHostModule.experiments.policyUserId(p1)}:{FakeHostModule.experiments.policy("SearchBar", p1)}`)
		end)
		FakeHostModule.set.policyUserId(42, { SearchBar = true })
		ExpectFunction(List).toEqual({ "nil:false", "42:true" })
		FakeHostModule.set.policies({ SearchBar = false })
		ExpectFunction(FakeHostModule.experiments.policyUserId(false)).toBe(42)
		FakeHostModule.set.policyUserId(nil)
		ExpectFunction(FakeHostModule.experiments.policyUserId(false)).toBeNil()
		ExpectFunction(FakeHostModule.experiments.policy("SearchBar", false)).toBe(false)
		Effect()
	end)
	ItFunction("answers experiments.variant from its variants option (read at each call), else nil", function()
		-- upvalues: ExpectFunction (upval), CreateFakeHostModule (upval)
		ExpectFunction(CreateFakeHostModule().experiments.variant("Layer", "Parameter")).toBeNil()
		local Variants = {}
		local FakeHostModule = CreateFakeHostModule({ variants = Variants })
		ExpectFunction(FakeHostModule.experiments.variant("Layer", "Parameter")).toBeNil()
		Variants.Layer = { Parameter = "on" }
		ExpectFunction(FakeHostModule.experiments.variant("Layer", "Parameter")).toBe("on")
		ExpectFunction(FakeHostModule.experiments.variant("Layer", "Other")).toBeNil()
	end)
	ItFunction("carries its flags option as a frozen copy (the caller's table stays its own), else frozen defaults", function()
		-- upvalues: ExpectFunction (upval), CreateFakeHostModule (upval), DefaultHostFlagsModule (upval)
		ExpectFunction(CreateFakeHostModule().flags).toEqual(DefaultHostFlagsModule())
		ExpectFunction(table.isfrozen(CreateFakeHostModule().flags)).toBe(true)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagSduiReactionsComponent = true
		local FakeHostModule = CreateFakeHostModule({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(FakeHostModule.flags).toEqual(DefaultHostFlagsModuleResult)
		ExpectFunction(FakeHostModule.flags.FFlagSduiReactionsComponent).toBe(true)
		ExpectFunction(FakeHostModule.flags).never.toBe(DefaultHostFlagsModuleResult)
		ExpectFunction(table.isfrozen(FakeHostModule.flags)).toBe(true)
		ExpectFunction(table.isfrozen(DefaultHostFlagsModuleResult)).toBe(false)
	end)
	ItFunction("turns on only rollout fields in the allOn run: debug flags and config values keep their defaults", function()
		-- upvalues: Jest (upval), Parent (upval), ExpectFunction (upval)
		Jest.resetModules()
		Jest.mock(Parent.PlatformFlags.PlatformFlags, function()
			return { FFlagPlatformFlagsAllOnProbe = true }
		end)
		Jest.mock(Parent.PlatformFlags.readFlagByName, function()
			return function(_)
				return true, true
			end
		end)
		local DefaultFlagsResult = require(script.Parent.Generated.defaultFlags).defaultFlags()
		local v1 = require(script.Parent.applyAllOn)(DefaultFlagsResult)
		Jest.resetModules()
		ExpectFunction(v1.FFlagSduiReactionsComponent).toBe(true)
		ExpectFunction(v1.isSquadEnabled).toBe(true)
		ExpectFunction(v1.FFlagLuaAppEnableStratusStreamingTestOnly).toBe(DefaultFlagsResult.FFlagLuaAppEnableStratusStreamingTestOnly)
		ExpectFunction(v1.FFlagDebugEnablePopForcePicker).toBe(false)
		ExpectFunction(v1.FFlagDebugSquadLogsEnabled).toBe(false)
		ExpectFunction(v1.FFlagDebugLuaArgCheck).toBe(false)
		ExpectFunction(v1.FFlagDebugUnmuteLuaErrors).toBe(false)
		ExpectFunction(v1.FFlagDebugTimeToInteractiveTracker).toBe(false)
		ExpectFunction(v1.FFlagDebugPrintIntervalPerformanceTrackerResults).toBe(false)
		ExpectFunction(v1.FFlagDisableWebViewSupportInStudio).toBe(false)
		ExpectFunction(v1.FIntSduiMaxRetryCount).toBe(DefaultFlagsResult.FIntSduiMaxRetryCount)
		ExpectFunction(v1.FStringTTIMetricsTableName).toBe(DefaultFlagsResult.FStringTTIMetricsTableName)
	end)
	ItFunction("records transient requests and forwards them to the store built for it", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval), CreateDialogRouteModule (upval)
		local List = {}
		local List1 = {}
		local FakeHostModule = CreateFakeHostModule({
			createTransientRequests = function(p1)
				-- upvalues: List (copy), List1 (copy)
				table.insert(List, p1)
				
				return {
					showSnackbar = function()
						-- upvalues: List1 (upval)
						table.insert(List1, "snackbar")
					end,
					showDialog = function()
						-- upvalues: List1 (upval)
						table.insert(List1, "dialog")
						
						return function()
							-- upvalues: List1 (upval)
							table.insert(List1, "close dialog")
						end
					end,
					showSheet = function()
						-- upvalues: List1 (upval)
						table.insert(List1, "sheet")
						
						return function() end
					end,
					showDialogRoute = function()
						-- upvalues: List1 (upval)
						table.insert(List1, "dialog route")
						
						return function() end
					end,
					showSheetRoute = function()
						-- upvalues: List1 (upval)
						table.insert(List1, "sheet route")
						
						return function() end
					end
				}
			end
		})
		ExpectFunction(List).toEqual({ FakeHostModule })
		FakeHostModule.showSnackbar({ title = "a" })
		FakeHostModule.showDialog({ route = "Ask" })()
		FakeHostModule.showSheet("Share")
		FakeHostModule.showDialogRoute(CreateDialogRouteModule("Wizard"), nil, nil, "payload")
		ExpectFunction(List1).toEqual({
			"snackbar",
			"dialog",
			"close dialog",
			"sheet",
			"dialog route"
		})
		ExpectFunction(FakeHostModule.calls[2]).toEqual({
			hostInterface = "transients",
			method = "showDialog",
			arguments = { { route = "Ask" } }
		})
		local FakeHostModule1 = CreateFakeHostModule()
		FakeHostModule1.showDialog({ route = "Ask" })()
		ExpectFunction(#FakeHostModule1.calls).toBe(2)
	end)
	ItFunction("session.getMetadata reads what setMetadata kept on an existing session, nil otherwise, without recording a call", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		ExpectFunction(FakeHostModule.session.getMetadata("homePageSessionInfo", "omniSessionId")).toBeNil()
		FakeHostModule.session.setSession("level1", "homePageSessionInfo", "home")
		ExpectFunction(FakeHostModule.session.getMetadata("homePageSessionInfo", "omniSessionId")).toBeNil()
		FakeHostModule.session.setMetadata("homePageSessionInfo", "omniSessionId", "omni-1")
		ExpectFunction(FakeHostModule.session.getMetadata("homePageSessionInfo", "omniSessionId")).toBe("omni-1")
		ExpectFunction(FakeHostModule.session.getMetadata("homePageSessionInfo", "other")).toBeNil()
		FakeHostModule.session.removeSessionsWithMetadataKey("omniSessionId")
		ExpectFunction(FakeHostModule.session.getMetadata("homePageSessionInfo", "omniSessionId")).toBeNil()
		ExpectFunction(#FakeHostModule.calls).toBe(3)
	end)
	ItFunction("records a Snackbar request's close control", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.showSnackbar({ title = "a", shouldShowCloseAffordance = true })
		ExpectFunction(FakeHostModule.calls[1]).toEqual({
			hostInterface = "transients",
			method = "showSnackbar",
			arguments = { { title = "a", shouldShowCloseAffordance = true } }
		})
	end)
	ItFunction("drives isOnScreen from navigation", function()
		-- upvalues: CreateFakeHostModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local Home = FakeHostModule.navigation.isOnScreen("Home")
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List (copy), Home (copy)
			table.insert(List, Home(p1))
		end)
		FakeHostModule.navigation.navigate("Home")
		FakeHostModule.navigation.navigate("Profile")
		Effect()
		ExpectFunction(List).toEqual({ false, true, false })
		ExpectFunction(Home(false)).toBe(false)
		ExpectFunction(FakeHostModule.navigation.isOnScreen("Home")).toBe(Home)
	end)
	ItFunction("moves currentRoute through navigate, goBack and resetTo, never popping the last route", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.navigation.navigate("Home")
		FakeHostModule.navigation.navigate("Details", { id = 1 })
		FakeHostModule.navigation.navigate("Details", { id = 2 })
		FakeHostModule.navigation.goBack()
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Details")
		FakeHostModule.navigation.goBack()
		FakeHostModule.navigation.goBack()
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Home")
		FakeHostModule.navigation.resetTo("Profile")
		FakeHostModule.navigation.goBack()
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Profile")
		local List = {}
		
		for _, navigation in FakeHostModule.recorded.navigations do
			table.insert(List, navigation.method)
		end
		ExpectFunction(List).toEqual({ "navigate", "navigate", "navigate", "resetTo" })
	end)
	ItFunction("gives analyticsRouteNames as the flat history, root first, following every move", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.navigation.navigate("Home")
		local AnalyticsRouteNamesFunction = FakeHostModule.navigation.analyticsRouteNames
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home" })
		FakeHostModule.navigation.navigate("Details", { id = 1 })
		FakeHostModule.navigation.navigate("Details", { id = 2 })
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home", "Details", "Details" })
		FakeHostModule.navigation.replace("Profile")
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home", "Details", "Profile" })
		FakeHostModule.navigation.goBack()
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home", "Details" })
		FakeHostModule.navigation.resetTo("Profile")
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Profile" })
		FakeHostModule.set.route(nil)
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({})
		FakeHostModule.set.route("Home")
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home" })
		ExpectFunction(FakeHostModule.navigation.analyticsRouteNames).toBe(AnalyticsRouteNamesFunction)
	end)
	ItFunction("replaces the top route, so goBack returns to the one below it", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.navigation.navigate("Home")
		FakeHostModule.navigation.navigate("Details", { id = 1 })
		FakeHostModule.navigation.replace("Details", { id = 2 })
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Details")
		FakeHostModule.navigation.goBack()
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(FakeHostModule.recorded.navigations[3]).toEqual({
			method = "replace",
			route = "Details",
			routeParameters = { id = 2 }
		})
	end)
	ItFunction("serves loadTable from its locale tables by exact id, nil for any other", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local LocaleTables = { ["en-us"] = { Key = "Text" } }
		local FakeHostModule = CreateFakeHostModule({ localeTables = LocaleTables })
		ExpectFunction(FakeHostModule.loadTable("en-us")).toBe(LocaleTables["en-us"])
		ExpectFunction(FakeHostModule.loadTable("en")).toBeNil()
	end)
	ItFunction("echoes an unknown key from its en-us table", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		ExpectFunction(CreateFakeHostModule().loadTable("en-us")["Some.Unknown.Key"]).toBe("Some.Unknown.Key")
	end)
	ItFunction("answers transport requests with the test's responder, its timing fixture included", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local Timing = { roundTripSec = 0.25, isRetried = false }
		FakeHostModule.respond(function(p1)
			-- upvalues: Timing (copy)
			return {
				ok = true,
				status = 200,
				body = p1.url,
				headers = {},
				timing = Timing
			}
		end)
		local v1 = nil
		FakeHostModule.transport.request({ method = "GET", url = "https://example/home" }, function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end)
		ExpectFunction(v1).toEqual({
			ok = true,
			status = 200,
			body = "https://example/home",
			headers = {},
			timing = Timing
		})
	end)
	ItFunction("hide runs the onHide listeners, then clears isAppVisible; show sets it", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local List = {}
		FakeHostModule.lifecycle.onHide(function()
			-- upvalues: List (copy), FakeHostModule (copy)
			table.insert(List, FakeHostModule.lifecycle.isAppVisible(false))
		end)
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(true)
		FakeHostModule.hide()
		FakeHostModule.hide()
		ExpectFunction(List).toEqual({ true })
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(false)
		FakeHostModule.show()
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(true)
	end)
	ItFunction("a throwing onHide listener is reported once; the next listener runs and the app turns hidden", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local List = {}
		FakeHostModule.lifecycle.onHide(function()
			error("listener broke", 0)
		end)
		FakeHostModule.lifecycle.onHide(function()
			-- upvalues: List (copy)
			table.insert(List, "second")
		end)
		FakeHostModule.hide()
		ExpectFunction(List).toEqual({ "second" })
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(false)
		local TakeReportedErrorsResult = FakeHostModule.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("listener broke")
	end)
	ItFunction("linking.isRegistered answers checked per URL, and failed with the scripted detail", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule({ registeredUrls = { "https://a" } })
		ExpectFunction(FakeHostModule.linking.isRegistered("https://a")).toEqual({ status = "checked", registered = true })
		ExpectFunction(FakeHostModule.linking.isRegistered("https://b")).toEqual({ status = "checked", registered = false })
		FakeHostModule.linkingAnswers.registeredFailure = "boom"
		ExpectFunction(FakeHostModule.linking.isRegistered("https://a")).toEqual({ status = "failed", detail = "boom" })
	end)
	ItFunction("starts hidden when asked, and show makes it visible", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule({ shouldStartHidden = true })
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(false)
		FakeHostModule.show()
		ExpectFunction(FakeHostModule.lifecycle.isAppVisible(false)).toBe(true)
	end)
end)
DescribeFunction("createFakeHost identity writers", function()
	-- upvalues: ItFunction (copy), CreateFakeHostModule (copy), ExpectFunction (copy), SignalsModule (copy)
	local function _(UserId)
		return {
			membershipType = 0,
			isUnder13 = false,
			isVerified = false,
			hasRobloxSubscription = false,
			countryCode = "US",
			userId = UserId,
			username = `name{UserId}`,
			displayName = `Name{UserId}`
		}
	end
	
	ItFunction("signs in from unknown in place and records the engine calls as the identity interface", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.identity(nil, "unknown")
		ExpectFunction((FakeHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 5,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `name{5}`,
				displayName = `Name{5}`
			}
		}))).toBe("signedIn")
		ExpectFunction(FakeHostModule.identity.userId(false)).toBe(5)
		ExpectFunction(FakeHostModule.identity.signInState(false)).toBe("signedIn")
		local LocalUserResult = FakeHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("Name5")
		local List = {}
		
		for _, call in FakeHostModule.calls do
			if call.hostInterface == "identity" then
				table.insert(List, call.method)
			end
		end
		ExpectFunction(List).toContain("setLocalPlayer")
		ExpectFunction(List).toContain("notify")
	end)
	ItFunction("signs out and answers the launch check with no user", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.identity.signOut()
		ExpectFunction(FakeHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(FakeHostModule.identity.userId(false)).toBeNil()
		FakeHostModule.set.identity(nil, "unknown")
		FakeHostModule.identity.reportSignedOut()
		ExpectFunction(FakeHostModule.identity.signInState(false)).toBe("signedOut")
	end)
	ItFunction("completes an account switch in place, as the fake cannot relaunch", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		ExpectFunction(FakeHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 9,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `name{9}`,
				displayName = `Name{9}`
			}
		})).toBe("signedIn")
		ExpectFunction(FakeHostModule.identity.userId(false)).toBe(9)
	end)
	ItFunction("reads the signed-in user's facts after a writer, not the set.localUser override", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.localUser({
			displayName = "Override",
			username = "o",
			isVerified = false,
			hasRobloxSubscription = false
		})
		ExpectFunction(FakeHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 9,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `name{9}`,
				displayName = `Name{9}`
			}
		})).toBe("signedIn")
		local LocalUserResult = FakeHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("Name9")
	end)
	ItFunction("drops the set.localUser override on set.identity", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.localUser({
			displayName = "Override",
			username = "o",
			isVerified = false,
			hasRobloxSubscription = false
		})
		FakeHostModule.set.identity(5, "signedIn")
		local LocalUserResult = FakeHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("User5")
	end)
	ItFunction("does not rerun identity readers when a set repeats the same identity", function()
		-- upvalues: CreateFakeHostModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local List = {}
		local List1 = {}
		local List2 = {}
		local list = {
			SignalsModule.createEffect(function(p1)
				-- upvalues: List (copy), FakeHostModule (copy)
				table.insert(List, (tostring(FakeHostModule.identity.userId(p1))))
			end),
			SignalsModule.createEffect(function(p1)
				-- upvalues: List1 (copy), FakeHostModule (copy)
				table.insert(List1, FakeHostModule.identity.signInState(p1))
			end),
			SignalsModule.createEffect(function(p1)
				-- upvalues: FakeHostModule (copy), List2 (copy)
				local LocalUserResult = FakeHostModule.identity.localUser(p1)
				table.insert(List2, if LocalUserResult then LocalUserResult.displayName else "nil")
			end)
		}
		FakeHostModule.set.userId(1)
		FakeHostModule.set.signInState("signedIn")
		FakeHostModule.set.identity(1, "signedIn")
		ExpectFunction(table.concat(List, "|")).toBe("1")
		ExpectFunction(table.concat(List1, "|")).toBe("signedIn")
		ExpectFunction(table.concat(List2, "|")).toBe("User1")
		FakeHostModule.set.userId(2)
		ExpectFunction(table.concat(List, "|")).toBe("1|2")
		ExpectFunction(table.concat(List2, "|")).toBe("User1|User2")
		
		for _, value in list do
			value()
		end
	end)
	ItFunction("logs and keeps the first writer's write when a reader effect throws, as the real hosts do", function()
		-- upvalues: CreateFakeHostModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: FakeHostModule (copy)
			if FakeHostModule.identity.userId(p1) == nil then
				error("reader effect throws once signed out")
			end
		end)
		ExpectFunction(function()
			-- upvalues: FakeHostModule (copy)
			FakeHostModule.identity.signOut()
		end).never.toThrow()
		ExpectFunction(FakeHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(#FakeHostModule.recorded.logs).toBe(1)
		ExpectFunction(FakeHostModule.recorded.logs[1].level).toBe("Warning")
		ExpectFunction(FakeHostModule.recorded.logs[1].message).toContain("reader effect throws")
		Effect()
	end)
	ItFunction("records a refused write in the log", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		ExpectFunction(FakeHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 0,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `name{0}`,
				displayName = `Name{0}`
			}
		})).toBe("refused")
		ExpectFunction(#FakeHostModule.recorded.logs).toBe(1)
		ExpectFunction(FakeHostModule.recorded.logs[1].level).toBe("Warning")
		ExpectFunction(FakeHostModule.recorded.logs[1].message).toContain("not a positive integer")
	end)
	ItFunction("answers takeLaunchSwitch from set.launchSwitch once", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		ExpectFunction(FakeHostModule.identity.takeLaunchSwitch()).toBe(false)
		FakeHostModule.set.launchSwitch(true)
		ExpectFunction(FakeHostModule.identity.takeLaunchSwitch()).toBe(true)
		ExpectFunction(FakeHostModule.identity.takeLaunchSwitch()).toBe(false)
	end)
	ItFunction("answers takeLaunchSwitch without dropping the set.localUser override", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.localUser({
			displayName = "Override",
			username = "o",
			isVerified = false,
			hasRobloxSubscription = false
		})
		FakeHostModule.set.launchSwitch(true)
		ExpectFunction(FakeHostModule.identity.takeLaunchSwitch()).toBe(true)
		local LocalUserResult = FakeHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("Override")
	end)
	ItFunction("keeps the override's facts when the first writer is a same-user sign-in", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.localUser({
			displayName = "Override",
			username = "o",
			isVerified = false,
			hasRobloxSubscription = false
		})
		ExpectFunction(FakeHostModule.identity.completeSignIn({
			method = "startup",
			user = {
				userId = 1,
				username = "o",
				displayName = "Override",
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US"
			}
		})).toBe("unchanged")
		local LocalUserResult = FakeHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("Override")
	end)
	ItFunction("keeps set.identity's invariant", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		ExpectFunction(function()
			-- upvalues: FakeHostModule (copy)
			FakeHostModule.set.identity(nil, "signedIn")
		end).toThrow()
		ExpectFunction(function()
			-- upvalues: FakeHostModule (copy)
			FakeHostModule.set.identity(3, "signedOut")
		end).toThrow()
	end)
end)
DescribeFunction("fakeRuntimeHosts", function()
	-- upvalues: ItFunction (copy), CreateFakeHostModule (copy), ExpectFunction (copy), FakeRuntimeHostsModule (copy), GetRuntimeHostFunction (copy)
	ItFunction("counts restartApp calls and changes nothing else", function()
		-- upvalues: CreateFakeHostModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule()
		FakeHostModule.set.route("Home")
		FakeHostModule.lifecycle.restartApp()
		ExpectFunction(FakeHostModule.restarts).toBe(1)
		ExpectFunction(FakeHostModule.navigation.currentRoute(false)).toBe("Home")
	end)
	ItFunction("installs a fresh fake on this and the given Host modules, and resets them all after each test", function()
		-- upvalues: FakeRuntimeHostsModule (upval), ExpectFunction (upval), GetRuntimeHostFunction (upval)
		local function v95() end
		
		local FakeRuntimeHostsModuleResult = FakeRuntimeHostsModule(function(p1)
			-- upvalues: v95 (ref)
			v95 = p1
		end)
		local config = { current = nil }
		local FakeRuntimeHostsModuleResultResult = FakeRuntimeHostsModuleResult(nil, {
			setRuntimeHost = function(Current)
				-- upvalues: config (copy)
				config.current = Current
			end
		})
		ExpectFunction(GetRuntimeHostFunction()).toBe(FakeRuntimeHostsModuleResultResult)
		ExpectFunction(config.current).toBe(FakeRuntimeHostsModuleResultResult)
		ExpectFunction(FakeRuntimeHostsModuleResult()).never.toBe(FakeRuntimeHostsModuleResultResult)
		v95()
		ExpectFunction(function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction()
		end).toThrow("no runtime host is set")
		ExpectFunction(config.current).toBeNil()
	end)
end)
DefineIdentityConformanceModule({
	describe = function(p1, p2)
		-- upvalues: DescribeFunction (copy)
		DescribeFunction(p1, p2)
	end,
	it = function(p1, Callback)
		-- upvalues: ItFunction (copy)
		ItFunction(p1, function()
			-- upvalues: Callback (copy)
			Callback()
		end)
	end
}, "fake host", function()
	-- upvalues: CreateFakeHostModule (copy)
	local FakeHostModule = CreateFakeHostModule()
	
	return {
		identity = FakeHostModule.identity,
		feed = FakeHostModule.set.identity
	}
end)