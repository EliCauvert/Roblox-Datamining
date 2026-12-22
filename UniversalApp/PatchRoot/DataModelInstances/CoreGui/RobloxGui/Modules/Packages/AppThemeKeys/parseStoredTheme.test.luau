local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.mock(Parent.DesignTokens.SystemTheme, function()
	local config = {
		isAvailable = function(): boolean
			return true
		end
	}
	
	return {
		get = function()
			-- upvalues: config (copy)
			return config
		end
	}
end)
local ParseStoredThemeModule = require(script.Parent.parseStoredTheme)
local ResolveColorModeChoiceModule = require(script.Parent.resolveColorModeChoice)
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("parseStoredTheme", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), ParseStoredThemeModule (copy), ResolveColorModeChoiceModule (copy)
	ItFunction("narrows the known names without a report", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), ParseStoredThemeModule (upval)
		local CallbackResult = Callback({})
		ExpectFunction(ParseStoredThemeModule.parseLaunchColorMode("System")).toBe("System")
		ExpectFunction(ParseStoredThemeModule.parseDeviceLevelTheme("systemDark")).toBe("systemDark")
		ExpectFunction(ParseStoredThemeModule.parseAuthenticatedTheme("light")).toBe("light")
		ExpectFunction(ParseStoredThemeModule.parseDeviceLevelTheme(nil)).toBeNil()
		ExpectFunction(ParseStoredThemeModule.parseDeviceLevelTheme("")).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(0)
	end)
	ItFunction("logs an unknown value and treats it as absent", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), ParseStoredThemeModule (upval)
		local CallbackResult = Callback({})
		ExpectFunction(ParseStoredThemeModule.parseLaunchColorMode("light")).toBeNil()
		ExpectFunction(ParseStoredThemeModule.parseDeviceLevelTheme("Dark")).toBeNil()
		ExpectFunction(ParseStoredThemeModule.parseAuthenticatedTheme("systemLight")).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(3)
	end)
	ItFunction("keeps an unknown stored value out of the resolver", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), ResolveColorModeChoiceModule (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
		GetResult.setDeviceLevelTheme("bogus")
		GetResult.setAuthenticatedTheme("bogus")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(2)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("unknown stored value \"bogus\"")
		ExpectFunction(TakeReportedErrorsResult[2]).toContain("unknown stored value \"bogus\"")
	end)
end)