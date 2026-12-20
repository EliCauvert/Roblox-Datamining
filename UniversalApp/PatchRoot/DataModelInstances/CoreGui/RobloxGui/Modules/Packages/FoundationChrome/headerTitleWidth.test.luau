local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local DrawnTextWidthModule = require(Parent.Dev.LayoutCoreDev.drawnTextWidth)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local HeaderTitleWidthModule = require(script.Parent.headerTitleWidth)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = { name = "Classic", colorMode = "Dark" }
local Object = nil
AfterEachFunction(function()
	-- upvalues: Object (ref)
	if Object then
		Object:Destroy()
		Object = nil
	end
end)
DescribeFunction("headerTitleWidth under Classic", function()
	-- upvalues: ItFunction (copy), Callback (copy), AwaitThemeFontsLoadedModule (copy), config (copy), TokensAtModule (copy), Object (ref), DrawnTextWidthModule (copy), ExpectFunction (copy), HeaderTitleWidthModule (copy)
	for _, value in { "HeadingSmall", "HeadingLarge" } do
		ItFunction(`SHOULD be the drawn width of the {value} title`, function()
			-- upvalues: Callback (upval), AwaitThemeFontsLoadedModule (upval), config (upval), TokensAtModule (upval), value (copy), Object (upval), DrawnTextWidthModule (upval), ExpectFunction (upval), HeaderTitleWidthModule (upval)
			local _, CallbackResult2 = Callback()
			AwaitThemeFontsLoadedModule(config, CallbackResult2)
			local TypographyEntry = TokensAtModule(config, CallbackResult2.getDevice(false), CallbackResult2.getTokenScale(false)).Typography[value]
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = game:GetService("CoreGui")
			Object = ScreenGui
			ExpectFunction(HeaderTitleWidthModule("Notifications and games", TypographyEntry)).toBe((DrawnTextWidthModule(ScreenGui, TypographyEntry.Font, "Notifications and games", math.floor(TypographyEntry.FontSize), nil)))
		end)
	end
end)