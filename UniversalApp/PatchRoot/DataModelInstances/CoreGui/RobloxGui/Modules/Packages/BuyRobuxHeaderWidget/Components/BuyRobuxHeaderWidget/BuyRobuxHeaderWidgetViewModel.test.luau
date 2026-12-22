local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local BuyRobuxHeaderWidgetViewModelModule = require(Components.BuyRobuxHeaderWidget.BuyRobuxHeaderWidgetViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function makeContext()
	return {
		inputs = function()
			return {}
		end,
		whileAttached = function(Callback: (any) -> ())
			Callback({})
		end
	}
end

local function _(p1)
	for _, call in p1.calls do
		if call.method == "showDialog" then
			return call.arguments[1]
		end
	end
	return nil
end

DescribeFunction("BuyRobuxHeaderWidgetViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), EncodeJsonModule (copy), BuyRobuxHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy), NavigationTelemetryModule (copy)
	ItFunction("SHOULD show the dot of the one shared badge store, loaded when it is created", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Count = 0
		CallbackResult.respond(function()
			-- upvalues: Count (ref), EncodeJsonModule (upval)
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					is_virtual_item_available = true,
					active_virtual_item_start_time_seconds_utc = 100
				}),
				headers = {}
			}
		end)
		local BuyRobuxHeaderWidgetViewModelModuleResult = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		local BuyRobuxHeaderWidgetViewModelModuleResult1 = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		CallbackResult.advance(0)
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult.showBadge(false)).toBe(true)
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult1.showBadge(false)).toBe(true)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for PurchaseRobux on the press", function()
		-- upvalues: Callback (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		BuyRobuxHeaderWidgetViewModelModule((makeContext())).onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
		ExpectFunction(Argument.routeParameters.surface).toBe("PurchaseRobux")
	end)
	
	local function _(p2, Active_virtual_item_start_time_seconds_utc)
		-- upvalues: EncodeJsonModule (upval)
		p2.respond(function()
			-- upvalues: EncodeJsonModule (upval), Active_virtual_item_start_time_seconds_utc (copy)
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					is_virtual_item_available = true,
					active_virtual_item_start_time_seconds_utc = Active_virtual_item_start_time_seconds_utc
				}),
				headers = {}
			}
		end)
	end
	
	local function clicks(p2)
		-- upvalues: NavigationTelemetryModule (upval)
		local List = {}
		
		for _, value in p2.recorded.telemetry do
			if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
				table.insert(List, value.data)
			end
		end
		return List
	end
	
	ItFunction("SHOULD report buttonClick robux on the root route, not the pushed pages", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), clicks (copy)
		local CallbackResult = Callback()
		CallbackResult.navigation.navigate("Home")
		CallbackResult.navigation.navigate("SearchLandingPage")
		ExpectFunction(#CallbackResult.navigation.analyticsRouteNames(false)).toBe(2)
		BuyRobuxHeaderWidgetViewModelModule((makeContext())).onActivated()
		local ClicksResult = clicks(CallbackResult)
		ExpectFunction(#ClicksResult).toBe(1)
		ExpectFunction(ClicksResult[1].eventContext).toBe(CallbackResult.navigation.analyticsRouteNames(false)[1])
		ExpectFunction(ClicksResult[1].eventContext).never.toBe(CallbackResult.navigation.analyticsRouteNames(false)[2])
		ExpectFunction(ClicksResult[1].customFields).toEqual({ btn = "robux" })
	end)
	ItFunction("SHOULD show the unavailable toast, not the Dialog, when the policy disables the entry point, and still report the click and acknowledge", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), clicks (copy)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.set.policies({ DisableIAPEntryPoint = true })
		local Active_virtual_item_start_time_seconds_utc = 100
		CallbackResult.respond(function()
			-- upvalues: EncodeJsonModule (upval), Active_virtual_item_start_time_seconds_utc (copy)
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					is_virtual_item_available = true,
					active_virtual_item_start_time_seconds_utc = Active_virtual_item_start_time_seconds_utc
				}),
				headers = {}
			}
		end)
		local BuyRobuxHeaderWidgetViewModelModuleResult = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		CallbackResult.advance(0)
		CallbackResult.setWallTimeMillis(300000)
		BuyRobuxHeaderWidgetViewModelModuleResult.onActivated()
		local Argument = nil
		
		for i, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument).toBe(nil)
		local Argument1 = nil
		
		for _, i in CallbackResult.calls do
			if i.method == "showSnackbar" then
				Argument1 = i.arguments[1]
			end
		end
		ExpectFunction(Argument1.title).toBe("CommonUI.Messages.Label.ActionNotAvailableOnVRHeadsetDevice")
		ExpectFunction(Argument1.isLocalized).toBe(false)
		ExpectFunction(#clicks(CallbackResult)).toBe(1)
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult.showBadge(false)).toBe(false)
		ExpectFunction(CallbackResult.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe("300")
	end)
	ItFunction("policy default: DisableIAPEntryPoint (unset opens the Dialog)", function()
		-- upvalues: Callback (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		BuyRobuxHeaderWidgetViewModelModule((makeContext())).onActivated()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				break
			end
		end
		ExpectFunction(Argument.route).toBe("PortPlaceholder")
	end)
	ItFunction("SHOULD clear the dot and save the acknowledge time on the press", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Active_virtual_item_start_time_seconds_utc = 100
		CallbackResult.respond(function()
			-- upvalues: EncodeJsonModule (upval), Active_virtual_item_start_time_seconds_utc (copy)
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					is_virtual_item_available = true,
					active_virtual_item_start_time_seconds_utc = Active_virtual_item_start_time_seconds_utc
				}),
				headers = {}
			}
		end)
		local BuyRobuxHeaderWidgetViewModelModuleResult = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		CallbackResult.advance(0)
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult.showBadge(false)).toBe(true)
		CallbackResult.setWallTimeMillis(300000)
		BuyRobuxHeaderWidgetViewModelModuleResult.onActivated()
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult.showBadge(false)).toBe(false)
		ExpectFunction(CallbackResult.storageValues.VirtualItemRobuxBadgeAcknowledgeTime).toBe("300")
	end)
	ItFunction("SHOULD let a press on a bar created after the fetch acknowledge the shared dot", function()
		-- upvalues: Callback (upval), EncodeJsonModule (upval), BuyRobuxHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Active_virtual_item_start_time_seconds_utc = 100
		CallbackResult.respond(function()
			-- upvalues: EncodeJsonModule (upval), Active_virtual_item_start_time_seconds_utc (copy)
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					is_virtual_item_available = true,
					active_virtual_item_start_time_seconds_utc = Active_virtual_item_start_time_seconds_utc
				}),
				headers = {}
			}
		end)
		local BuyRobuxHeaderWidgetViewModelModuleResult = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		CallbackResult.advance(0)
		local BuyRobuxHeaderWidgetViewModelModuleResult1 = BuyRobuxHeaderWidgetViewModelModule((makeContext()))
		CallbackResult.setWallTimeMillis(300000)
		BuyRobuxHeaderWidgetViewModelModuleResult1.onActivated()
		ExpectFunction(BuyRobuxHeaderWidgetViewModelModuleResult.showBadge(false)).toBe(false)
	end)
end)