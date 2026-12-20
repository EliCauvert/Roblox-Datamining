local Parent = script:FindFirstAncestor("Adaptivity").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local FoundationModule = require(Parent.Foundation)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function reactTokensUnder()
	-- upvalues: UseTokensFunction (copy), UseColorModeModule (copy), UseDeviceModule (copy), UseFoundationPreferencesModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy)
	local v1 = nil
	
	local function Probe()
		-- upvalues: UseTokensFunction (upval), v1 (ref)
		v1 = UseTokensFunction()
		
		return nil
	end
	
	ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: UseColorModeModule (upval), UseDeviceModule (upval), UseFoundationPreferencesModule (upval), TypedReactModule (upval), FoundationModule (upval), Probe (copy)
		return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
			theme = UseColorModeModule(),
			device = UseDeviceModule(),
			preferences = { scale = UseFoundationPreferencesModule().scale }
		}, { Probe = TypedReactModule.createElement(Probe) })
	end))
	
	return function()
		-- upvalues: v1 (ref)
		return v1
	end
end

DescribeFunction("the design tokens", function()
	-- upvalues: ItFunction (copy), Callback (copy), reactTokensUnder (copy), ExpectFunction (copy), GetStoreModule (copy), TokenScaleAtPreferenceModule (copy), TokensAtModule (copy)
	ItFunction("SHOULD equal Foundation's useTokens under the FoundationProvider fed the same scale, device and color mode", function()
		-- upvalues: Callback (upval), reactTokensUnder (upval), ExpectFunction (upval), GetStoreModule (upval)
		local _, CallbackResult2 = Callback()
		local ReactTokensUnderResult = reactTokensUnder()
		ExpectFunction(CallbackResult2.getDevice(false)).toBe("Desktop")
		ExpectFunction(ReactTokensUnderResult()).toEqual(GetStoreModule().getTokens(false))
		CallbackResult2.setTokenScale(1.5)
		task.wait()
		ExpectFunction(ReactTokensUnderResult()).toEqual(GetStoreModule().getTokens(false))
	end)
	ItFunction("SHOULD equal useTokens on Console, drawn at Foundation's 1.5 Console scale", function()
		-- upvalues: Callback (upval), reactTokensUnder (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval), GetStoreModule (upval), TokensAtModule (upval)
		local _, CallbackResult2 = Callback({ device = "Console" })
		local ReactTokensUnderResult = reactTokensUnder()
		ExpectFunction(CallbackResult2.getDevice(false)).toBe("Console")
		ExpectFunction(CallbackResult2.getPlatformScale(false)).toBe(TokenScaleAtPreferenceModule(1.5))
		ExpectFunction(ReactTokensUnderResult()).toEqual(GetStoreModule().getTokens(false))
		
		if TokenScaleAtPreferenceModule(1.5) == 1.5 then
			ExpectFunction(GetStoreModule().getTokens(false)).never.toEqual(TokensAtModule({ name = "Default", colorMode = "Dark" }, "Desktop", 1))
		end
	end)
end)