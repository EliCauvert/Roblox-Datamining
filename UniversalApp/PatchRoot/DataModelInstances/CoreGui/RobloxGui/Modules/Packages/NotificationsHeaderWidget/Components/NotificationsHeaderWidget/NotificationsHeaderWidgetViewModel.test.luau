local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local OverrideHostScopeModule = require(Parent.Dev.HostDev.overrideHostScope)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local NotificationsHeaderWidgetStateStoreFakesModule = require(Parent.Dev.NotificationsHeaderWidgetDev.Generated.NotificationsHeaderWidgetStateStoreFakes)
local EventNames = require(Parent.NotificationsHeaderWidget.Generated.NotificationsTelemetry).eventNames
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local NotificationsHeaderWidgetViewModelModule = require(Components.NotificationsHeaderWidget.NotificationsHeaderWidgetViewModel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local function overrideStores(UnreadCount, Restricted)
	-- upvalues: NotificationsHeaderWidgetStateStoreFakesModule (copy), OverrideHostScopeModule (copy)
	local UnreadCountResult = NotificationsHeaderWidgetStateStoreFakesModule.UnreadCount({ unreadCount = UnreadCount })
	local FriendRestrictionResult = NotificationsHeaderWidgetStateStoreFakesModule.FriendRestriction({ restricted = Restricted })
	OverrideHostScopeModule("NotificationsHeaderWidget.UnreadCount", UnreadCountResult)
	OverrideHostScopeModule("NotificationsHeaderWidget.FriendRestriction", FriendRestrictionResult)
	
	return UnreadCountResult, FriendRestrictionResult
end

local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function makeContext()
	-- upvalues: SignalsModule (copy), List (copy)
	local List1 = {}
	local Tbl = {}
	
	local function detach()
		-- upvalues: Tbl (copy)
		for _, value in Tbl do
			value()
		end
		table.clear(Tbl)
	end
	
	local function attach()
		-- upvalues: Tbl (copy), List1 (copy), SignalsModule (upval)
		for _, value in Tbl do
			value()
		end
		table.clear(Tbl)
		
		for _, value1 in List1 do
			value1({
				effect = function(p1)
					-- upvalues: Tbl (upval), SignalsModule (upval)
					table.insert(Tbl, SignalsModule.createEffect(p1))
				end
			})
		end
	end
	
	table.insert(List, detach)
	
	return {
		attach = attach,
		detach = detach,
		whileAttached = function(p1)
			-- upvalues: List1 (copy), attach (copy)
			table.insert(List1, p1)
			attach()
		end,
		inputs = function()
			return {}
		end
	}
end

local function eventsNamed(p1, NsOpenCTAShown)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == NsOpenCTAShown then
			table.insert(List, {
				context = value.data.eventContext,
				fields = value.data.customFields
			})
		end
	end
	return List
end

local function _(p2)
	for _, call in p2.calls do
		if call.method == "showDialog" then
			return call.arguments[1]
		end
	end
	return nil
end

DescribeFunction("NotificationsHeaderWidgetViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), TelemetrySinkCheckModule (copy), NotificationsHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy), overrideStores (copy), eventsNamed (copy), EventNames (copy), NavigationTelemetryModule (copy)
	ItFunction("SHOULD open the PortPlaceholder Dialog for NotificationStream on the press", function()
		-- upvalues: Callback (upval), TelemetrySinkCheckModule (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		TelemetrySinkCheckModule.markInput()
		NotificationsHeaderWidgetViewModelModule((makeContext())).onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
		ExpectFunction(Argument.routeParameters.surface).toBe("NotificationStream")
	end)
	ItFunction("SHOULD show the host-wide unread count as the badge and follow its changes", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		Callback()
		local OverrideStoresResult = overrideStores(4, false)
		local NotificationsHeaderWidgetViewModelModuleResult = NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(4)
		OverrideStoresResult.setUnreadCount(0)
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(0)
	end)
	ItFunction("SHOULD show no badge while friend communication is restricted and follow the status", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		Callback()
		local _, OverrideStoresResult2 = overrideStores(4, true)
		local NotificationsHeaderWidgetViewModelModuleResult = NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(0)
		OverrideStoresResult2.setRestricted(false)
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(4)
		OverrideStoresResult2.setRestricted(true)
		ExpectFunction(NotificationsHeaderWidgetViewModelModuleResult.badge(false)).toBe(0)
	end)
	ItFunction("SHOULD send nsOpenContent with the count and the route names joined by / on the press, then open the placeholder", function()
		-- upvalues: Callback (upval), overrideStores (upval), TelemetrySinkCheckModule (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval), NavigationTelemetryModule (upval)
		local CallbackResult = Callback()
		CallbackResult.navigation.navigate("Home")
		CallbackResult.navigation.navigate("Charts")
		overrideStores(4, false)
		TelemetrySinkCheckModule.markInput()
		NotificationsHeaderWidgetViewModelModule((makeContext())).onActivated()
		ExpectFunction((eventsNamed(CallbackResult, EventNames.nsOpenContent))).toEqual({
			{
				context = "click",
				fields = {
					countOfUnreadNotification = 4,
					sendrVersion = 0,
					entryPoint = "Home/Charts",
					streamContext = "InApp"
				}
			}
		})
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
		ExpectFunction(#eventsNamed(CallbackResult, NavigationTelemetryModule.eventNames.buttonClick)).toBe(0)
	end)
	ItFunction("SHOULD send the unread count on the press even while friend communication is restricted", function()
		-- upvalues: Callback (upval), overrideStores (upval), TelemetrySinkCheckModule (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		overrideStores(7, true)
		TelemetrySinkCheckModule.markInput()
		NotificationsHeaderWidgetViewModelModule((makeContext())).onActivated()
		ExpectFunction(eventsNamed(CallbackResult, EventNames.nsOpenContent)[1].fields.countOfUnreadNotification).toBe(7)
	end)
	ItFunction("SHOULD send nsOpenCTAShown on creation while the count is above 0, and on each change above 0", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		CallbackResult.navigation.navigate("Home")
		local OverrideStoresResult = overrideStores(3, false)
		NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction((eventsNamed(CallbackResult, EventNames.nsOpenCTAShown))).toEqual({
			{
				context = "seen",
				fields = {
					count = 3,
					sendrVersion = 0,
					entryPoint = "Home",
					streamContext = "InApp"
				}
			}
		})
		OverrideStoresResult.setUnreadCount(5)
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(2)
		ExpectFunction(eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)[2].fields.count).toBe(5)
		OverrideStoresResult.setUnreadCount(0)
		CallbackResult.navigation.navigate("Charts")
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(2)
	end)
	ItFunction("SHOULD NOT resend nsOpenCTAShown when the bar attaches again with the same count, and send once for a change made while detached", function()
		-- upvalues: Callback (upval), overrideStores (upval), makeContext (upval), NotificationsHeaderWidgetViewModelModule (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		local OverrideStoresResult = overrideStores(3, false)
		local Context = makeContext()
		NotificationsHeaderWidgetViewModelModule(Context)
		Context.detach()
		Context.attach()
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(1)
		Context.detach()
		OverrideStoresResult.setUnreadCount(6)
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(1)
		Context.attach()
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(2)
		ExpectFunction(eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)[2].fields.count).toBe(6)
	end)
	ItFunction("SHOULD send no nsOpenCTAShown while the count is 0", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		overrideStores(0, false)
		NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(0)
	end)
	ItFunction("SHOULD send nsOpenCTAShown even while friend communication is restricted (the badge is hidden, the send is not)", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		overrideStores(2, true)
		NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(1)
	end)
	ItFunction("SHOULD send nsOpenCTAShown once per bar's ViewModel", function()
		-- upvalues: Callback (upval), overrideStores (upval), NotificationsHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), eventsNamed (upval), EventNames (upval)
		local CallbackResult = Callback()
		overrideStores(2, false)
		NotificationsHeaderWidgetViewModelModule((makeContext()))
		NotificationsHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(#eventsNamed(CallbackResult, EventNames.nsOpenCTAShown)).toBe(2)
	end)
end)