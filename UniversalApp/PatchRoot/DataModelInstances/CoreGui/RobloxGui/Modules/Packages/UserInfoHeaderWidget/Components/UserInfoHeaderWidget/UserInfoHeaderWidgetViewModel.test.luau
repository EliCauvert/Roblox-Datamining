local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local UserInfoHeaderWidgetSheetRoutesModule = require(Components.Parent.Generated.UserInfoHeaderWidgetSheetRoutes)
local UserInfoHeaderWidgetViewModelModule = require(Components.UserInfoHeaderWidget.UserInfoHeaderWidgetViewModel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function makeContext(Form)
	-- upvalues: List (copy), SignalsModule (copy)
	return {
		inputs = function()
			-- upvalues: Form (copy)
			return {
				form = function()
					-- upvalues: Form (upval)
					return Form or "full"
				end
			}
		end,
		whileAttached = function(Callback: (any) -> ())
			-- upvalues: List (upval), SignalsModule (upval)
			Callback({
				effect = function(p1)
					-- upvalues: List (upval), SignalsModule (upval)
					table.insert(List, SignalsModule.createEffect(p1))
				end,
				onDispose = function(p1)
					-- upvalues: List (upval)
					table.insert(List, p1)
				end
			})
		end
	}
end

local config = {
	displayName = "Seven",
	username = "seven",
	isVerified = true,
	hasRobloxSubscription = false
}
DescribeFunction("UserInfoHeaderWidget ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), config (copy), UserInfoHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy), UserInfoHeaderWidgetSheetRoutesModule (copy), SignalsModule (copy)
	ItFunction("reads the name and marks from the host's local user on the first read, then opens the profile Sheet on press", function()
		-- upvalues: Callback (upval), config (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), UserInfoHeaderWidgetSheetRoutesModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser(config)
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.displayName(false)).toBe("Seven")
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.isVerified(false)).toBe(true)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.isRobloxSubscriber(false)).toBe(false)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.shouldOpenProfile(false)).toBe(true)
		UserInfoHeaderWidgetViewModelModuleResult.onActivated()
		local List = {}
		
		for _, call in CallbackResult.calls do
			if call.method == "showSheet" then
				table.insert(List, call.arguments)
			end
		end
		ExpectFunction(List).toEqual({
			{
				UserInfoHeaderWidgetSheetRoutesModule.Routes.ProfilePeek,
				{ userId = "7", source = "homePageSelfWidget" }
			}
		})
	end)
	ItFunction("reports the source of the page whose header draws the badge (lua-apps HomeContainerPage.lua:451-457)", function()
		-- upvalues: Callback (upval), config (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser(config)
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		
		local function pressedSource(p1)
			-- upvalues: CallbackResult (copy), UserInfoHeaderWidgetViewModelModuleResult (copy)
			CallbackResult.navigation.navigate(p1)
			table.clear(CallbackResult.calls)
			UserInfoHeaderWidgetViewModelModuleResult.onActivated()
			
			for _, call in CallbackResult.calls do
				if call.method == "showSheet" then
					return call.arguments[2].source
				end
			end
			return "none"
		end
		
		ExpectFunction((pressedSource("Games"))).toBe("chartsPageSelfWidget")
		ExpectFunction((pressedSource("Home"))).toBe("homePageSelfWidget")
	end)
	ItFunction("falls back to the username when the display name is empty (init.lua:49)", function()
		-- upvalues: Callback (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser({
			displayName = "",
			username = "seven",
			isVerified = false,
			hasRobloxSubscription = true
		})
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.displayName(false)).toBe("seven")
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.isRobloxSubscriber(false)).toBe(true)
	end)
	ItFunction("has no name, and no placeholder, while the host has no local user", function()
		-- upvalues: Callback (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		Callback().set.identity(nil, "signedOut")
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.displayName(false)).toBeNil()
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.isVerified(false)).toBe(false)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.isRobloxSubscriber(false)).toBe(false)
	end)
	ItFunction("takes no press on the ten-foot interface", function()
		-- upvalues: Callback (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ device = "Console" })
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.shouldOpenProfile(false)).toBe(false)
		UserInfoHeaderWidgetViewModelModuleResult.onActivated()
		
		for _, call in CallbackResult.calls do
			ExpectFunction(call.method).never.toBe("showSheet")
		end
	end)
	ItFunction("draws the headshot alone only in the header fit's avatar form", function()
		-- upvalues: Callback (upval), config (upval), ExpectFunction (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser(config)
		
		for _, value in {
			{ form = "full", isAvatarOnly = false },
			{ form = "ellipsized", isAvatarOnly = false },
			{ form = "avatar", isAvatarOnly = true }
		} do
			ExpectFunction(UserInfoHeaderWidgetViewModelModule((makeContext(value.form))).isAvatarOnly(false)).toBe(value.isAvatarOnly)
		end
	end)
	ItFunction("shows the marks only in the full form, and is as wide as the headshot and name alone without them", function()
		-- upvalues: Callback (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser({
			displayName = "Seven",
			username = "seven",
			isVerified = true,
			hasRobloxSubscription = true
		})
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext("full")))
		local UserInfoHeaderWidgetViewModelModuleResult1 = UserInfoHeaderWidgetViewModelModule((makeContext("ellipsized")))
		local UserInfoHeaderWidgetViewModelModuleResult2 = UserInfoHeaderWidgetViewModelModule((makeContext("avatar")))
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult.showMarks(false)).toBe(true)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult1.showMarks(false)).toBe(false)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult2.showMarks(false)).toBe(false)
		ExpectFunction(UserInfoHeaderWidgetViewModelModuleResult1.width(false) < UserInfoHeaderWidgetViewModelModuleResult.width(false)).toBe(true)
	end)
	ItFunction("derives its width again when the preferred text size changes (the name is measured at the engine's text size)", function()
		-- upvalues: Callback (upval), config (upval), UserInfoHeaderWidgetViewModelModule (upval), makeContext (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		CallbackResult.set.userId(7)
		CallbackResult.set.localUser(config)
		local UserInfoHeaderWidgetViewModelModuleResult = UserInfoHeaderWidgetViewModelModule((makeContext()))
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: UserInfoHeaderWidgetViewModelModuleResult (copy), Count (ref)
			UserInfoHeaderWidgetViewModelModuleResult.width(p1)
			Count += 1
		end)
		local Count1: number = Count
		CallbackResult2.setTextSizeOffset(6)
		ExpectFunction(Count1 < Count).toBe(true)
		Effect()
	end)
end)