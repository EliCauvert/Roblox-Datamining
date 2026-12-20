local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local CaptionsFitFunction = require(script.Parent.navigationRailExpand).captionsFit
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local config = { name = "Classic", colorMode = "Dark" }
DescribeFunction("navigationRailExpand.captionsFit under Classic", function()
	-- upvalues: ItFunction (copy), Callback (copy), AwaitThemeFontsLoadedModule (copy), config (copy), TokensAtModule (copy), ExpectFunction (copy), CaptionsFitFunction (copy)
	ItFunction("SHOULD fit short labels and not a long one", function()
		-- upvalues: Callback (upval), AwaitThemeFontsLoadedModule (upval), config (upval), TokensAtModule (upval), ExpectFunction (upval), CaptionsFitFunction (upval)
		local _, CallbackResult2 = Callback()
		AwaitThemeFontsLoadedModule(config, CallbackResult2)
		local KensAtModule = TokensAtModule(config, CallbackResult2.getDevice(false), CallbackResult2.getTokenScale(false))
		ExpectFunction(CaptionsFitFunction({ "Home", "Chat" }, KensAtModule)).toBe(true)
		ExpectFunction(CaptionsFitFunction({
			"Home",
			"A label far too long for the rail's caption box"
		}, KensAtModule)).toBe(false)
	end)
end)