local Parent = script:FindFirstAncestor("LayoutCore").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local Jest = JestGlobalsModule.jest
local Flag = false
local Signal, Signal2 = SignalsModule.createSignal(true)
Jest.mock(script.Parent.preloadThemeFonts, function()
	-- upvalues: Jest (copy), Flag (ref), SignalsModule (copy), Signal (copy)
	local RequireActualResult = Jest.requireActual(script.Parent.preloadThemeFonts)
	
	return function(...)
		-- upvalues: RequireActualResult (copy), Flag (upval), SignalsModule (upval), Signal (upval)
		local RequireActualResultResult = RequireActualResult(...)
		
		return if Flag then SignalsModule.createComputed(function(p1)
			-- upvalues: Signal (upval), RequireActualResultResult (copy)
			return Signal(p1) and RequireActualResultResult(p1)
		end) else RequireActualResultResult
	end
end)
local v1 = nil
Jest.mock(Parent.DesignTokens.tokensAt, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.DesignTokens.tokensAt)
	
	return function(...)
		-- upvalues: v1 (upval), RequireActualResult (copy)
		return if v1 == nil then RequireActualResult(...) else v1
	end
end)
local HoldThemeForFontsModule = require(script.Parent.holdThemeForFonts)
local TextWidthModule = require(script.Parent.textWidth)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local t = {}

local function awaitTrue(Callback)
	-- upvalues: SignalsModule (copy), t (copy)
	if not Callback(false) then
		local CurrentThread = coroutine.running()
		local Flag = false
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Callback (copy), Flag (ref), CurrentThread (copy)
			if Callback(p1) and not Flag then
				Flag = true
				task.defer(CurrentThread)
			end
		end)
		t[Effect] = true
		coroutine.yield()
		t[Effect] = nil
		Effect()
		
		return
	end
end

local config = { name = "Default", colorMode = "Dark" }
local config1 = { name = "Default", colorMode = "Light" }
local config2 = { name = "Classic", colorMode = "Dark" }
DescribeFunction("LayoutCore.holdThemeForFonts", function()
	-- upvalues: AfterEachFunction (copy), Flag (ref), v1 (ref), Signal2 (copy), ItFunction (copy), Callback (copy), SignalsModule (copy), config (copy), HoldThemeForFontsModule (copy), ExpectFunction (copy), config2 (copy), awaitTrue (copy), Jest (copy), TokensAtModule (copy), TextWidthModule (copy), config1 (copy), AwaitThemeFontsLoadedModule (copy)
	AfterEachFunction(function()
		-- upvalues: Flag (upval), v1 (upval), Signal2 (upval)
		Flag = false
		v1 = nil
		Signal2(true)
	end)
	ItFunction("SHOULD keep drawing the current theme until Classic's faces load, then draw Classic and measure it", function()
		-- upvalues: Callback (upval), SignalsModule (upval), config (upval), HoldThemeForFontsModule (upval), ExpectFunction (upval), Flag (upval), Signal2 (upval), config2 (upval), awaitTrue (upval), Jest (upval), TokensAtModule (upval), TextWidthModule (upval)
		local _, CallbackResult2 = Callback()
		local Signal, Signal2_1 = SignalsModule.createSignal(config)
		local HoldThemeForFontsModuleResult = HoldThemeForFontsModule(Signal, CallbackResult2)
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config)
		Flag = true
		Signal2(false)
		Signal2_1(config2)
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config)
		awaitTrue(Jest.requireActual(script.Parent.preloadThemeFonts)(config2, CallbackResult2))
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config)
		Signal2(true)
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config2)
		ExpectFunction((typeof(TextWidthModule("Home", TokensAtModule(HoldThemeForFontsModuleResult.getTheme(false), CallbackResult2.getDevice(false), CallbackResult2.getTokenScale(false)).Typography.BodyLarge, 1e999)))).toBe("number")
		HoldThemeForFontsModuleResult.stop()
	end)
	ItFunction("SHOULD replace a pending theme with a newer one", function()
		-- upvalues: Callback (upval), SignalsModule (upval), config (upval), HoldThemeForFontsModule (upval), Flag (upval), Signal2 (upval), config2 (upval), config1 (upval), ExpectFunction (upval), awaitTrue (upval)
		local _, CallbackResult2 = Callback()
		local Signal, Signal2_1 = SignalsModule.createSignal(config)
		local HoldThemeForFontsModuleResult = HoldThemeForFontsModule(Signal, CallbackResult2)
		Flag = true
		Signal2(false)
		Signal2_1(config2)
		Signal2_1(config1)
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config)
		Signal2(true)
		awaitTrue(SignalsModule.createComputed(function(p1): boolean
			-- upvalues: HoldThemeForFontsModuleResult (copy)
			return HoldThemeForFontsModuleResult.getTheme(p1).colorMode == "Light"
		end))
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config1)
		HoldThemeForFontsModuleResult.stop()
	end)
	ItFunction("SHOULD drop the pending theme when the wanted theme changes back to the drawn one", function()
		-- upvalues: Callback (upval), SignalsModule (upval), config (upval), HoldThemeForFontsModule (upval), Flag (upval), Signal2 (upval), config2 (upval), awaitTrue (upval), Jest (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local Signal, Signal2_1 = SignalsModule.createSignal(config)
		local HoldThemeForFontsModuleResult = HoldThemeForFontsModule(Signal, CallbackResult2)
		Flag = true
		Signal2(false)
		Signal2_1(config2)
		Signal2_1(config)
		awaitTrue(Jest.requireActual(script.Parent.preloadThemeFonts)(config2, CallbackResult2))
		Signal2(true)
		task.wait()
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config)
		HoldThemeForFontsModuleResult.stop()
	end)
	ItFunction("SHOULD still draw a theme whose face fails to load", function()
		-- upvalues: Callback (upval), SignalsModule (upval), config (upval), HoldThemeForFontsModule (upval), v1 (upval), config2 (upval), awaitTrue (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(config)
		local HoldThemeForFontsModuleResult = HoldThemeForFontsModule(Signal, CallbackResult2)
		v1 = {
			Typography = {
				Missing = {
					FontSize = 12,
					Font = Font.new("rbxasset://fonts/families/NoSuchFamily.json")
				}
			}
		}
		Signal2(config2)
		awaitTrue(SignalsModule.createComputed(function(p1): boolean
			-- upvalues: HoldThemeForFontsModuleResult (copy)
			return HoldThemeForFontsModuleResult.getTheme(p1).name == "Classic"
		end))
		v1 = nil
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config2)
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		HoldThemeForFontsModuleResult.stop()
	end)
	ItFunction("SHOULD pass a color-mode change straight through, its faces already loaded", function()
		-- upvalues: Callback (upval), AwaitThemeFontsLoadedModule (upval), config (upval), SignalsModule (upval), HoldThemeForFontsModule (upval), config1 (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		AwaitThemeFontsLoadedModule(config, CallbackResult2)
		local Signal, Signal2 = SignalsModule.createSignal(config)
		local HoldThemeForFontsModuleResult = HoldThemeForFontsModule(Signal, CallbackResult2)
		Signal2(config1)
		ExpectFunction(HoldThemeForFontsModuleResult.getTheme(false)).toEqual(config1)
		HoldThemeForFontsModuleResult.stop()
	end)
end)