local Parent = script:FindFirstAncestor("UserInfoHeaderWidget").Parent
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local BadgeWidthModule = require(script.Parent.badgeWidth)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function _(DisplayName, IsVerified, HasRobloxSubscription)
	return {
		username = "user",
		displayName = DisplayName,
		isVerified = IsVerified,
		hasRobloxSubscription = HasRobloxSubscription
	}
end

DescribeFunction("badgeWidth", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetStoreModule (copy), ExpectFunction (copy), BadgeWidthModule (copy)
	ItFunction("is nil with no user, and with no name at all", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), ExpectFunction (upval), BadgeWidthModule (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		ExpectFunction(BadgeWidthModule(nil, Tokens)).toBeNil()
		ExpectFunction(BadgeWidthModule({
			displayName = "",
			username = "",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)).toBeNil()
	end)
	ItFunction("hugs a short name below the cap, and each mark adds to it", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeWidthModule (upval), ExpectFunction (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeWidthModuleResult: number = BadgeWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)
		local BadgeWidthModuleResult1 = BadgeWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = false
		}, Tokens)
		local BadgeWidthModuleResult2 = BadgeWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}, Tokens)
		ExpectFunction(BadgeWidthModuleResult < 240).toBe(true)
		ExpectFunction(BadgeWidthModuleResult < BadgeWidthModuleResult1).toBe(true)
		ExpectFunction(BadgeWidthModuleResult1 < BadgeWidthModuleResult2).toBe(true)
		ExpectFunction(BadgeWidthModuleResult < BadgeWidthModule({
			displayName = "Ann Marie",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)).toBe(true)
		ExpectFunction(BadgeWidthModuleResult).toBe((math.floor(BadgeWidthModuleResult)))
	end)
	ItFunction("measures a long name wrapped at the room the cap leaves, as lua-apps does (a little under the cap)", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeWidthModule (upval), ExpectFunction (upval)
		Callback()
		local BadgeWidthModuleResult = BadgeWidthModule({
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true,
			displayName = string.rep("W", 80)
		}, (GetStoreModule().getTokens(false)))
		ExpectFunction(BadgeWidthModuleResult > 240 and BadgeWidthModuleResult < 288).toBe(true)
	end)
end)
DescribeFunction("badgeWidth under Classic", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), AwaitThemeFontsLoadedModule (copy), GetStoreModule (copy), BadgeWidthModule (copy), ExpectFunction (copy)
	ItFunction("hugs a short name below the cap", function()
		-- upvalues: Callback (upval), SignalsModule (upval), AwaitThemeFontsLoadedModule (upval), GetStoreModule (upval), BadgeWidthModule (upval), ExpectFunction (upval)
		local config = { name = "Classic", colorMode = "Dark" }
		local _, CallbackResult2 = Callback(nil, { getTheme = SignalsModule.createSignal(config) })
		AwaitThemeFontsLoadedModule(config, CallbackResult2)
		local Tokens = GetStoreModule().getTokens(false)
		local Largest = math.max(240, 288 / Tokens.Config.UI.Scale)
		local BadgeWidthModuleResult = BadgeWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)
		ExpectFunction(BadgeWidthModuleResult < Largest).toBe(true)
		ExpectFunction(BadgeWidthModuleResult < BadgeWidthModule({
			displayName = "Ann Marie",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)).toBe(true)
	end)
end)