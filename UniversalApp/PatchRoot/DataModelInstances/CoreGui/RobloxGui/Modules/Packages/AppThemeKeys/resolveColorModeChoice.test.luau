local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flag = true
local SystemDark = require(Parent.Signals).createSignal("systemDark")
Jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: Flag (ref), SystemDark (copy)
	local config = {
		isAvailable = function()
			-- upvalues: Flag (upval)
			return Flag
		end,
		systemTheme = SystemDark
	}
	
	return {
		get = function()
			-- upvalues: config (copy)
			return config
		end
	}
end)
local AppThemeKeysExperimentsModule = require(script.Parent.Generated.AppThemeKeysExperiments)
local ResolveColorModeChoiceModule = require(script.Parent.resolveColorModeChoice)
local ResolveStoredColorModeChoiceModule = require(script.Parent.resolveStoredColorModeChoice)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _()
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
	
	return DefaultHostFlagsModuleResult
end

DescribeFunction("resolveColorModeChoice", function()
	-- upvalues: ItFunction (copy), Flag (ref), Callback (copy), ExpectFunction (copy), ResolveColorModeChoiceModule (copy), DefaultHostFlagsModule (copy), AppThemeKeysExperimentsModule (copy), ResolveStoredColorModeChoiceModule (copy)
	ItFunction("follows the order with and without a system theme", function()
		-- upvalues: Flag (upval), Callback (upval), ExpectFunction (upval), ResolveColorModeChoiceModule (upval)
		Flag = true
		local CallbackResult = Callback({})
		local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
		CallbackResult.set.userId(nil)
		GetResult.setAuthenticatedTheme("light")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Dark")
		CallbackResult.set.identity(nil, "unknown")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBeNil()
		CallbackResult.set.userId(1)
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
		GetResult.setAuthenticatedTheme(nil)
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
		GetResult.setDeviceLevelTheme("dark")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Dark")
		GetResult.setDeviceLevelTheme("systemLight")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("System")
		Flag = false
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Dark")
		GetResult.setAuthenticatedTheme("light")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
	end)
	ItFunction("lets the policy default, then the IXP default, fill an empty entry, and the force-theme policy win", function()
		-- upvalues: Flag (upval), Callback (upval), ExpectFunction (upval), ResolveColorModeChoiceModule (upval), DefaultHostFlagsModule (upval), AppThemeKeysExperimentsModule (upval)
		Flag = true
		Callback({ policies = { DefaultTheme = "dark" } })
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Dark")
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		Callback({
			flags = DefaultHostFlagsModuleResult,
			variants = {
				[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
					DefaultThemeEnabled = true,
					DefaultThemeSelection = "system"
				}
			}
		})
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("System")
		Callback({
			policies = { DefaultTheme = "dark", ForceTheme = "light" }
		})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
	end)
	ItFunction("forces a color mode whatever the policy's case, and ignores any other value", function()
		-- upvalues: Callback (upval), ResolveColorModeChoiceModule (upval), ExpectFunction (upval)
		local function resolveWith(ForceTheme, p1)
			-- upvalues: Callback (upval), ResolveColorModeChoiceModule (upval)
			Callback({ policies = { ForceTheme = ForceTheme } })
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme(p1)
			
			return ResolveColorModeChoiceModule(false)
		end
		
		ExpectFunction(resolveWith("Dark", "light")).toBe("Dark")
		ExpectFunction(resolveWith("LIGHT", "dark")).toBe("Light")
		ExpectFunction(resolveWith("", "dark")).toBe("Dark")
	end)
	ItFunction("lets a page's color-mode override win over the stored entry, never the force-theme policy, and never stores it", function()
		-- upvalues: Flag (upval), Callback (upval), ExpectFunction (upval), ResolveColorModeChoiceModule (upval), ResolveStoredColorModeChoiceModule (upval)
		Flag = true
		Callback({})
		local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
		GetResult.setDeviceLevelTheme("light")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
		GetResult.setPageColorModeOverride("Dark")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Dark")
		ExpectFunction(ResolveStoredColorModeChoiceModule(false)).toBe("Light")
		GetResult.setPageColorModeOverride(nil)
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
		Callback({ policies = { ForceTheme = "light" } })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setPageColorModeOverride("Dark")
		ExpectFunction(ResolveColorModeChoiceModule(false)).toBe("Light")
	end)
end)