local Parent = script:FindFirstAncestor("AppTheme").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Signal = require(Parent.Signals).createSignal(nil)
JestGlobalsModule.jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: Signal (copy)
	local config = {
		isAvailable = function(): boolean
			return false
		end,
		systemTheme = Signal,
		setTheme = function(): boolean
			return true
		end,
		onSetTheme = function()
			return function() end
		end,
		dispose = function() end
	}
	
	return {
		get = function()
			-- upvalues: config (copy)
			return config
		end
	}
end)
local GetThemeModule = require(script.Parent.getTheme)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("getTheme", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), GetThemeModule (copy), Parent (copy)
	ItFunction("is Default and Dark with no keys, and follows them", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), GetThemeModule (upval), Parent (upval)
		local CallbackResult = Callback({ policies = { AppThemesAccess = "Enabled" } })
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		ExpectFunction(GetThemeModule(false).name).toBe("Default")
		local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
		GetResult.setAccountKey("Classic")
		ExpectFunction(GetThemeModule(false).name).toBe("Classic")
		GetResult.setSuppressAccountTheme(true)
		ExpectFunction(GetThemeModule(false).name).toBe("Default")
	end)
	ItFunction("draws Default with no signed-in user and the Kids theme for a kids account with no key", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), GetThemeModule (upval)
		local CallbackResult = Callback({
			policies = { AppThemesAccess = "Enabled", CoreContentAppMode = "Kids" }
		})
		CallbackResult.set.userId(nil)
		ExpectFunction(GetThemeModule(false)).toEqual({ name = "Default", colorMode = "Dark" })
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		ExpectFunction(GetThemeModule(false).name).toBe("Kids")
	end)
	ItFunction("draws the stored launch color mode from the first read", function()
		-- upvalues: Callback (upval), Parent (upval), ExpectFunction (upval), GetThemeModule (upval)
		Callback()
		require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		ExpectFunction(GetThemeModule(false).colorMode).toBe("Light")
	end)
end)