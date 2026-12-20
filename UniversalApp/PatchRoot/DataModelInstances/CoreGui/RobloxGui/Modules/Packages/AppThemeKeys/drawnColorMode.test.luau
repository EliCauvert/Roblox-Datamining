local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SystemDark, SystemDark2 = SignalsModule.createSignal("systemDark")
local Tbl = {}
local Flag = false
local Flag1 = true
local List = {}
Jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: Flag1 (ref), SystemDark (copy), Flag (ref), Tbl (copy), List (copy)
	local config = {
		isAvailable = function()
			-- upvalues: Flag1 (upval)
			return Flag1
		end,
		systemTheme = SystemDark,
		setTheme = function(p1): boolean
			-- upvalues: Flag (upval), Tbl (upval)
			if Flag then
				return false
			else
				table.insert(Tbl, p1)
				
				return true
			end
		end,
		onSetTheme = function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
			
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
local list = { "keysLate", "keysWithId" }
local List1 = {}
Jest.mock(Parent.Data.observeUserId, function()
	-- upvalues: List1 (copy)
	return function(Identity, Callback)
		-- upvalues: List1 (upval)
		local config = {
			identity = Identity,
			callback = Callback,
			last = Identity.userId(false)
		}
		table.insert(List1, config)
		
		return function()
			-- upvalues: List1 (upval), config (copy)
			local FoundIndex: number? = table.find(List1, config)
			
			if FoundIndex ~= nil then
				table.remove(List1, FoundIndex)
			end
		end
	end
end)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function deliverUserWatchers()
	-- upvalues: List1 (copy)
	for _, value in table.clone(List1) do
		local UserIdResult = value.identity.userId(false)
		
		if UserIdResult ~= value.last then
			value.last = UserIdResult
			value.callback(UserIdResult)
		end
	end
end

local function _(p1, Callback: () -> ())
	-- upvalues: deliverUserWatchers (copy), SignalsExperimentalModule (copy)
	if p1 == "keysLate" then
		Callback()
		deliverUserWatchers()
		
		return
	else
		SignalsExperimentalModule.batch(function()
			-- upvalues: Callback (copy), deliverUserWatchers (upval)
			Callback()
			deliverUserWatchers()
		end)
	end
end

local AppThemeKeysExperimentsModule = require(script.Parent.Generated.AppThemeKeysExperiments)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local _ = function()
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
	
	return DefaultHostFlagsModuleResult
end

local _ = function()
	return require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
end

local _ = function()
	return require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get()
end

local _ = function(p1)
	-- upvalues: List (copy)
	for _, value in List do
		value(p1)
	end
end

local _ = function()
	-- upvalues: Tbl (copy), List (copy)
	for _, value in table.clone(Tbl) do
		for _, value1 in List do
			value1(value)
		end
	end
end

local Effects = {}
AfterEachFunction(function()
	-- upvalues: Effects (copy), Tbl (copy), Flag (ref), Flag1 (ref), List (copy), List1 (copy)
	for _, effect in Effects do
		effect()
	end
	table.clear(Effects)
	table.clear(Tbl)
	Flag = false
	Flag1 = true
	table.clear(List)
	table.clear(List1)
end)

local _ = function()
	-- upvalues: Effects (copy), SignalsModule (copy)
	local ColorModes = {}
	table.insert(Effects, SignalsModule.createEffect(function(p2)
		-- upvalues: ColorModes (copy)
		table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
	end))
	
	return ColorModes
end

DescribeFunction("drawnColorMode", function()
	-- upvalues: ItFunction (copy), SystemDark2 (copy), Callback (copy), DefaultHostFlagsModule (copy), SignalsExperimentalModule (copy), deliverUserWatchers (copy), Effects (copy), SignalsModule (copy), ExpectFunction (copy), AppThemeKeysExperimentsModule (copy), Tbl (copy), List (copy), list (copy), Flag1 (ref), Flag (ref), Parent (copy)
	ItFunction("draws the stored choice from the first frame and never switches while launch inputs land", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), DefaultHostFlagsModule (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), AppThemeKeysExperimentsModule (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		local Policies = {}
		local Variants = {}
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			policies = Policies,
			variants = Variants
		})
		
		local function v35()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "unknown")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v35 (copy), deliverUserWatchers (upval)
			v35()
			deliverUserWatchers()
		end)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		Policies.DefaultTheme = "dark"
		Variants[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
			DefaultThemeEnabled = true,
			DefaultThemeSelection = "dark"
		}
		
		local function v37()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(1, "signedIn")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v37 (copy), deliverUserWatchers (upval)
			v37()
			deliverUserWatchers()
		end)
		ExpectFunction(Tbl).toEqual({ "dark" })
		
		for _, value in List do
			value("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("dark")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
	end)
	ItFunction("keeps the theme keys on disk: a new launch reads them, a user's entry is that user's", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		local CallbackResult = Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("dark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		local CreateResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).create(CallbackResult)
		ExpectFunction(CreateResult.getLaunchColorMode(false)).toBe("Light")
		ExpectFunction(CreateResult.getAuthenticatedTheme(false)).toBe("dark")
		ExpectFunction(CreateResult.getDeviceLevelTheme(false)).toBe("systemDark")
		
		local function v40()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(2)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v40 (copy), deliverUserWatchers (upval)
			v40()
			deliverUserWatchers()
		end)
		ExpectFunction(CreateResult.getDeviceLevelTheme(false)).toBeNil()
		ExpectFunction(CreateResult.getLaunchColorMode(false)).toBe("Light")
		CreateResult.dispose()
	end)
	ItFunction("draws the fresh choice at a sign-out and a sign-in after launch", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		SystemDark2("systemDark")
		local Policies = { DefaultTheme = "dark" }
		local CallbackResult = Callback({ policies = Policies })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
		
		local function v44()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(nil)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v44 (copy), deliverUserWatchers (upval)
			v44()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		Policies.DefaultTheme = nil
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("light")
		
		local function v45()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(1)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v45 (copy), deliverUserWatchers (upval)
			v45()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark", "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
	end)
	ItFunction("draws the signed-out choice when the state passes through unknown between a sign-in and a sign-out", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		SystemDark2("systemDark")
		local CallbackResult = Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		
		local function v48()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "unknown")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v48 (copy), deliverUserWatchers (upval)
			v48()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light" })
		
		local function v49()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "signedOut")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v49 (copy), deliverUserWatchers (upval)
			v49()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
	end)
	ItFunction("does not draw at the launch's unknown to signed-in: it is no safe point", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		local CallbackResult = Callback({})
		
		local function v51()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "unknown")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v51 (copy), deliverUserWatchers (upval)
			v51()
			deliverUserWatchers()
		end)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		
		local function v53()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(1, "signedIn")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v53 (copy), deliverUserWatchers (upval)
			v53()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light" })
	end)
	ItFunction("draws the fresh choice when the signed-in user id changes with no sign-out between", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		SystemDark2("systemDark")
		local CallbackResult = Callback({ policies = { DefaultTheme = "dark" } })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		
		local function v56()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(2)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v56 (copy), deliverUserWatchers (upval)
			v56()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
	end)
	
	for _, value in list do
		ItFunction(`does not draw when a sign-out check ends with the same user still signed in: it is no safe point ({value})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), value (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({ policies = { DefaultTheme = "dark" } })
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			ExpectFunction(ColorModes).toEqual({ "Light" })
			
			local function v59()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.identity(nil, "unknown")
			end
			
			if value == "keysLate" then
				CallbackResult.set.identity(nil, "unknown")
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v59 (copy), deliverUserWatchers (upval)
					v59()
					deliverUserWatchers()
				end)
			end
			local function v60()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.identity(1, "signedIn")
			end
			
			if value == "keysLate" then
				CallbackResult.set.identity(1, "signedIn")
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v60 (copy), deliverUserWatchers (upval)
					v60()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(ColorModes).toEqual({ "Light" })
		end)
	end
	ItFunction("draws nothing while the sign-out check is unknown, even when the force-theme policy resolves", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		SystemDark2("systemDark")
		local CallbackResult = Callback({ policies = { ForceTheme = "light" } })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		
		local function v63()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "unknown")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v63 (copy), deliverUserWatchers (upval)
			v63()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		
		local function v64()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "signedOut")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v64 (copy), deliverUserWatchers (upval)
			v64()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Dark", "Light" })
	end)
	
	for _, value1 in list do
		ItFunction(`draws the new user's stored entry when the signed-in user id changes with no sign-out between ({value1})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value1 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v66()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value1 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v66 (copy), deliverUserWatchers (upval)
					v66()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
			
			local function v67()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value1 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v67 (copy), deliverUserWatchers (upval)
					v67()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			ExpectFunction(ColorModes).toEqual({ "Light" })
			
			local function v69()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value1 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v69 (copy), deliverUserWatchers (upval)
					v69()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		end)
	end
	for _, value2 in list do
		ItFunction(`asks the engine for the new user's saved theme when the signed-in user changes ({value2})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value2 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v71()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value2 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v71 (copy), deliverUserWatchers (upval)
					v71()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
			
			local function v72()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value2 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v72 (copy), deliverUserWatchers (upval)
					v72()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("light")
			end
			table.clear(Tbl)
			
			local function v74()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value2 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v74 (copy), deliverUserWatchers (upval)
					v74()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(Tbl).toEqual({ "dark" })
			
			for _, value1 in List do
				value1("dark")
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("dark")
		end)
	end
	ItFunction("draws the user's own engine reply at once, after storing it", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "light" })
		
		for _, value in List do
			value("light")
		end
		ExpectFunction(ColorModes).toEqual({ "Light" })
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
		ExpectFunction(Tbl).toEqual({ "light", "dark" })
		ExpectFunction(ColorModes).toEqual({ "Light" })
		
		for _, value1 in List do
			value1("dark")
		end
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("dark")
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
	end)
	ItFunction("with no system theme, the user's own choice draws at once and is stored as the account theme", function()
		-- upvalues: Flag1 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval)
		Flag1 = false
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
		ExpectFunction(ColorModes).toEqual({ "Dark", "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAuthenticatedTheme(false)).toBe("light")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
		ExpectFunction(Tbl).toEqual({})
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
		ExpectFunction(ColorModes).toEqual({ "Dark", "Light", "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAuthenticatedTheme(false)).toBe("dark")
	end)
	ItFunction("with no system theme, a System choice changes nothing", function()
		-- upvalues: Flag1 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval)
		Flag1 = false
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("System")
		ExpectFunction(Tbl).toEqual({})
		ExpectFunction(ColorModes).toEqual({ "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAuthenticatedTheme(false)).toBe("light")
	end)
	ItFunction("a reply to a request never made here is the hosting app's user choice: saved and drawn", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "light" })
		
		for _, value in List do
			value("light")
		end
		for _, value1 in List do
			value1("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("dark")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
	end)
	ItFunction("the hosting app's choice ends the device follow, and the next launch draws what this session settled on", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("System")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		
		for _, value in List do
			value("systemDark")
		end
		table.clear(Tbl)
		
		for _, value1 in List do
			value1("light")
		end
		SystemDark2("systemLight")
		SystemDark2("systemDark")
		ExpectFunction(Tbl).toEqual({})
		ExpectFunction(ColorModes).toEqual({ "Dark", "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
	end)
	ItFunction("keeps the user's outstanding choice when the device switches before the engine replies", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("System")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		
		for _, value in List do
			value("systemDark")
		end
		table.clear(Tbl)
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
		SystemDark2("systemLight")
		ExpectFunction(Tbl).toEqual({ "light" })
		
		for _, value1 in List do
			value1("light")
		end
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
		ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Light")
	end)
	ItFunction("follows the device with the user's own System choice while its reply is outstanding", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		
		for _, value in List do
			value("light")
		end
		table.clear(Tbl)
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("System")
		SystemDark2("systemLight")
		ExpectFunction(Tbl).toEqual({ "systemDark", "systemLight" })
		
		for _, value1 in List do
			value1("systemDark")
		end
		for _, value2 in List do
			value2("systemLight")
		end
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemLight")
		ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("System")
		ExpectFunction(ColorModes).toEqual({ "Light" })
	end)
	
	for _, value3 in list do
		ItFunction(`drops a reply to the user before when it arrives after the keys moved to another user ({value3})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value3 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v83()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value3 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v83 (copy), deliverUserWatchers (upval)
					v83()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
			
			local function v84()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value3 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v84 (copy), deliverUserWatchers (upval)
					v84()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("light")
			end
			table.clear(Tbl)
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
			
			local function v86()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value3 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v86 (copy), deliverUserWatchers (upval)
					v86()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(Tbl).toEqual({ "dark", "systemDark" })
			local LaunchColorMode = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)
			
			for _, value1 in List do
				value1("dark")
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemDark")
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe(LaunchColorMode)
			
			for _, value2 in List do
				value2("systemDark")
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemDark")
		end)
	end
	for _, value4 in list do
		ItFunction(`answers a reply for the user before with that user's request, not this user's ({value4})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value4 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v89()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value4 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v89 (copy), deliverUserWatchers (upval)
					v89()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			
			local function v90()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value4 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v90 (copy), deliverUserWatchers (upval)
					v90()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("light")
			end
			table.clear(Tbl)
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
			
			local function v92()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value4 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v92 (copy), deliverUserWatchers (upval)
					v92()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
			ExpectFunction(Tbl).toEqual({ "dark", "light", "dark" })
			local DrawnChoice = require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)
			
			for _, value1 in List do
				value1("dark")
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe(DrawnChoice)
			
			for _, value2 in List do
				value2("light")
			end
			for _, value3 in List do
				value3("dark")
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("dark")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Dark")
		end)
	end
	for _, value5 in list do
		ItFunction(`puts the engine back on a returning user's waiting Light choice ({value5})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value5 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v95()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v95 (copy), deliverUserWatchers (upval)
					v95()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
			
			local function v96()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v96 (copy), deliverUserWatchers (upval)
					v96()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Dark")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("dark")
			end
			table.clear(Tbl)
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
			
			local function v98()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v98 (copy), deliverUserWatchers (upval)
					v98()
					deliverUserWatchers()
				end)
			end
			local function v99()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v99 (copy), deliverUserWatchers (upval)
					v99()
					deliverUserWatchers()
				end)
			end
			for _, value1 in table.clone(Tbl) do
				for _, value2 in List do
					value2(value1)
				end
			end
			ExpectFunction(Tbl[#Tbl]).toBe("light")
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Light")
		end)
		ItFunction(`puts the engine back on a returning user's waiting System choice, on the device's theme now ({value5})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value5 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v101()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v101 (copy), deliverUserWatchers (upval)
					v101()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			
			local function v102()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v102 (copy), deliverUserWatchers (upval)
					v102()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("light")
			end
			table.clear(Tbl)
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("System")
			
			local function v104()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v104 (copy), deliverUserWatchers (upval)
					v104()
					deliverUserWatchers()
				end)
			end
			SystemDark2("systemLight")
			
			local function v105()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value5 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v105 (copy), deliverUserWatchers (upval)
					v105()
					deliverUserWatchers()
				end)
			end
			for _, value1 in table.clone(Tbl) do
				for _, value2 in List do
					value2(value1)
				end
			end
			ExpectFunction(Tbl[#Tbl]).toBe("systemLight")
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemLight")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("System")
		end)
	end
	for _, value6 in list do
		ItFunction(`leaves no failed send waiting: it never holds back the user's return ({value6})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value6 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), Flag (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v107()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value6 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v107 (copy), deliverUserWatchers (upval)
					v107()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			
			local function v108()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value6 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v108 (copy), deliverUserWatchers (upval)
					v108()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("System")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("systemDark")
			end
			table.clear(Tbl)
			Flag = true
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
			Flag = false
			
			local function v110()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value6 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v110 (copy), deliverUserWatchers (upval)
					v110()
					deliverUserWatchers()
				end)
			end
			local function v111()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value6 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v111 (copy), deliverUserWatchers (upval)
					v111()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(Tbl).toEqual({ "light", "systemDark" })
			
			for _, value1 in table.clone(Tbl) do
				for _, value2 in List do
					value2(value1)
				end
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemDark")
		end)
	end
	ItFunction("leaves no failed send waiting: a later reply with its name is the hosting app's choice", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Flag (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		Flag = true
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		Flag = false
		ExpectFunction(Tbl).toEqual({})
		
		for _, value in List do
			value("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
	end)
	ItFunction("answers one outstanding request per reply, the oldest", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "dark" })
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
		
		for _, value in List do
			value("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light" })
		
		for _, value1 in List do
			value1("light")
		end
		for _, value2 in List do
			value2("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
	end)
	ItFunction("reads the force-theme policy again at the user's own choice, with no user change", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), List (upval)
		SystemDark2("systemDark")
		local Policies = { ForceTheme = "light" }
		Callback({ policies = Policies })
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		Policies.ForceTheme = nil
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
		
		for _, value in List do
			value("dark")
		end
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
	end)
	ItFunction("reads the force-theme policy again at each safe point", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval)
		SystemDark2("systemDark")
		local Policies = { ForceTheme = "light" }
		local CallbackResult = Callback({ policies = Policies })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		Policies.ForceTheme = nil
		
		local function v119()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(nil)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v119 (copy), deliverUserWatchers (upval)
			v119()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		
		local function v120()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(1)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v120 (copy), deliverUserWatchers (upval)
			v120()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark", "Light" })
	end)
	ItFunction("resolves once from what the inputs hold when nothing is stored, and stores it", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("System")
		SystemDark2("systemLight")
		ExpectFunction(ColorModes).toEqual({ "Dark", "Light" })
		ExpectFunction(Tbl).toEqual({ "systemDark", "systemLight" })
	end)
	ItFunction("draws Dark with nothing stored while the check has not answered, and stores the answer's choice", function()
		-- upvalues: Callback (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		
		local function v123()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(nil, "unknown")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v123 (copy), deliverUserWatchers (upval)
			v123()
			deliverUserWatchers()
		end)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
		
		local function v125()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.identity(1, "signedIn")
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v125 (copy), deliverUserWatchers (upval)
			v125()
			deliverUserWatchers()
		end)
		ExpectFunction(ColorModes).toEqual({ "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
	end)
	ItFunction("stores a ForceTheme change as the launch choice when the policy is set again, without drawing it", function()
		-- upvalues: Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ policies = {} })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
		CallbackResult.set.policies({ ForceTheme = "dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
		ExpectFunction(ColorModes).toEqual({ "Light" })
	end)
	ItFunction("stores an IXP default theme that landed after launch when the app goes to the background", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), AppThemeKeysExperimentsModule (upval)
		local Variants = {}
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			variants = Variants
		})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAuthenticatedTheme("light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
		Variants[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
			DefaultThemeEnabled = true,
			DefaultThemeSelection = "dark"
		}
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
		CallbackResult.hide()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Dark")
		ExpectFunction(ColorModes).toEqual({ "Light" })
	end)
	ItFunction("stops the theme driver when the host's stores are disposed", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Tbl (upval), Parent (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		local _ = require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get()
		table.clear(Tbl)
		require(Parent.Host.RuntimeHost).setRuntimeHost(nil)
		SystemDark2("systemLight")
		ExpectFunction(Tbl).toEqual({})
	end)
	ItFunction("logs the IXP exposure once when the IXP default stands in for an empty entry", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), AppThemeKeysExperimentsModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			variants = {
				[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
					DefaultThemeEnabled = true,
					DefaultThemeSelection = "dark"
				}
			}
		})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({
			{
				kind = "browserTracker",
				layer = AppThemeKeysExperimentsModule.DefaultTheme.layer
			}
		})
		ExpectFunction(Tbl).toEqual({ "dark" })
	end)
	ItFunction("logs no second IXP exposure when a returning user's waiting choice decides the request", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), AppThemeKeysExperimentsModule (upval), SignalsExperimentalModule (upval), deliverUserWatchers (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			variants = {
				[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
					DefaultThemeEnabled = true,
					DefaultThemeSelection = "dark"
				}
			}
		})
		
		local function v138()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(2)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v138 (copy), deliverUserWatchers (upval)
			v138()
			deliverUserWatchers()
		end)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("dark")
		
		local function v139()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(1)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v139 (copy), deliverUserWatchers (upval)
			v139()
			deliverUserWatchers()
		end)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(#CallbackResult.recorded.exposures).toBe(1)
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
		
		local function v141()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(2)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v141 (copy), deliverUserWatchers (upval)
			v141()
			deliverUserWatchers()
		end)
		
		local function v142()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(1)
		end
		
		SignalsExperimentalModule.batch(function()
			-- upvalues: v142 (copy), deliverUserWatchers (upval)
			v142()
			deliverUserWatchers()
		end)
		ExpectFunction(#CallbackResult.recorded.exposures).toBe(1)
	end)
	ItFunction("logs no IXP exposure when the force-theme policy decides over an IXP default", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), AppThemeKeysExperimentsModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDefaultThemeEnabled = true
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			policies = { ForceTheme = "light" },
			variants = {
				[AppThemeKeysExperimentsModule.DefaultTheme.layer] = {
					DefaultThemeEnabled = true,
					DefaultThemeSelection = "dark"
				}
			}
		})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "light" })
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({})
	end)
	ItFunction("draws the driver's own reply that lands after the hosting app's choice drew: the engine's last reply", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "light" })
		
		for _, value in List do
			value("dark")
		end
		for _, value1 in List do
			value1("light")
		end
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
		ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Light")
	end)
	
	for _, value7 in list do
		ItFunction(`draws the new user's launch reply that lands after the hosting app's choice drew ({value7})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value7 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v148()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value7 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v148 (copy), deliverUserWatchers (upval)
					v148()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			
			local function v149()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value7 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v149 (copy), deliverUserWatchers (upval)
					v149()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			local function v151()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value7 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v151 (copy), deliverUserWatchers (upval)
					v151()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(Tbl).toEqual({ "light", "light" })
			
			for _, value in List do
				value("dark")
			end
			for _, value1 in table.clone(Tbl) do
				for _, value2 in List do
					value2(value1)
				end
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Light")
		end)
	end
	ItFunction("follows the device when it switches before the reply to a launch request for the device's theme", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), DefaultHostFlagsModule (upval), AppThemeKeysExperimentsModule (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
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
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("System")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "systemDark" })
		SystemDark2("systemLight")
		ExpectFunction(Tbl).toEqual({ "systemDark", "systemLight" })
		
		for _, value in table.clone(Tbl) do
			for _, value1 in List do
				value1(value)
			end
		end
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("systemLight")
	end)
	
	for _, value8 in list do
		ItFunction(`drops a reply for a user who is gone: not saved, not drawn, not asked again on return ({value8})`, function()
			-- upvalues: SystemDark2 (upval), Callback (upval), value8 (copy), deliverUserWatchers (upval), SignalsExperimentalModule (upval), Effects (upval), SignalsModule (upval), List (upval), Tbl (upval), ExpectFunction (upval)
			SystemDark2("systemDark")
			local CallbackResult = Callback({})
			
			local function v155()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value8 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v155 (copy), deliverUserWatchers (upval)
					v155()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			
			local function v156()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value8 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v156 (copy), deliverUserWatchers (upval)
					v156()
					deliverUserWatchers()
				end)
			end
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("light")
			require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
			local ColorModes = {}
			table.insert(Effects, SignalsModule.createEffect(function(p2)
				-- upvalues: ColorModes (copy)
				table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
			end))
			
			for _, value in List do
				value("light")
			end
			table.clear(Tbl)
			require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Dark")
			
			local function v158()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(2)
			end
			
			if value8 == "keysLate" then
				CallbackResult.set.userId(2)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v158 (copy), deliverUserWatchers (upval)
					v158()
					deliverUserWatchers()
				end)
			end
			for _, value1 in table.clone(Tbl) do
				for _, value2 in List do
					value2(value1)
				end
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
			table.clear(Tbl)
			
			local function v159()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.userId(1)
			end
			
			if value8 == "keysLate" then
				CallbackResult.set.userId(1)
				deliverUserWatchers()
			else
				SignalsExperimentalModule.batch(function()
					-- upvalues: v159 (copy), deliverUserWatchers (upval)
					v159()
					deliverUserWatchers()
				end)
			end
			ExpectFunction(Tbl).never.toContain("dark")
			
			for _, value3 in table.clone(Tbl) do
				for _, value4 in List do
					value4(value3)
				end
			end
			ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getDeviceLevelTheme(false)).toBe("light")
			ExpectFunction(require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getDrawnChoice(false)).toBe("Light")
		end)
	end
	ItFunction("drops a request the engine never answered once a later one is answered", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval), Tbl (upval), List (upval)
		SystemDark2("systemDark")
		Callback({})
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setDeviceLevelTheme("systemDark")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("System")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(Tbl).toEqual({ "systemDark" })
		require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().chooseColorMode("Light")
		
		for _, value in List do
			value("light")
		end
		SystemDark2("systemLight")
		ExpectFunction(Tbl).toEqual({ "systemDark", "light" })
	end)
	ItFunction("draws a page's color-mode override at once and back when it clears, never storing it for the next launch", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({ policies = { DefaultTheme = "light" } })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes).toEqual({ "Light" })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setPageColorModeOverride("Dark")
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setPageColorModeOverride(nil)
		ExpectFunction(ColorModes).toEqual({ "Light", "Dark", "Light" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
	end)
	ItFunction("draws a page's override that was set before the store's first read", function()
		-- upvalues: SystemDark2 (upval), Callback (upval), Effects (upval), SignalsModule (upval), ExpectFunction (upval)
		SystemDark2("systemDark")
		Callback({ policies = { DefaultTheme = "light" } })
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setLaunchColorMode("Light")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setPageColorModeOverride("Dark")
		local ColorModes = {}
		table.insert(Effects, SignalsModule.createEffect(function(p2)
			-- upvalues: ColorModes (copy)
			table.insert(ColorModes, require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(p2))
		end))
		ExpectFunction(ColorModes[#ColorModes]).toBe("Dark")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getLaunchColorMode(false)).toBe("Light")
	end)
end)