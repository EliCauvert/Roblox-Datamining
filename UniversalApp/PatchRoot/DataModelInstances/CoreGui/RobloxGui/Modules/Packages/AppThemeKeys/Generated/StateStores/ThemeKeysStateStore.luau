local AppThemeKeys = script:FindFirstAncestor("AppThemeKeys")
local Parent = AppThemeKeys.Parent
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local ObserveUserIdModule = require(Parent.Data.observeUserId)
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local AppThemeKeysErrorsModule = require(AppThemeKeys.Generated.AppThemeKeysErrors)

local function _()
	return { suppressAccountTheme = false, writeStatus = "Idle" }
end

local function createState(p1)
	-- upvalues: SignalsModule (copy), CreatePersistedValueModule (copy), AppThemeKeysErrorsModule (copy), ObserveUserIdModule (copy), SignalsExperimentalModule (copy)
	local config = { suppressAccountTheme = false, writeStatus = "Idle" }
	local Signal, Signal2 = SignalsModule.createSignal(config.accountKey)
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "AuthenticatedTheme",
		backend = "appStorage",
		scope = "device",
		format = "text",
		identity = "keep",
		onError = function(p2, p3)
			-- upvalues: AppThemeKeysErrorsModule (upval)
			AppThemeKeysErrorsModule.report("storage", p3, {
				source = `AppThemeKeys.ThemeKeys.authenticatedTheme.{p2}`
			})
		end
	})
	
	local function _()
		-- upvalues: PersistedValueModule (copy), config (copy)
		local Success, Result = pcall(PersistedValueModule.read)
		
		return if Success and type(Result) == "string" then Result else config.authenticatedTheme
	end
	
	local CreateSignalFunction1 = SignalsModule.createSignal
	local Success, Result = pcall(PersistedValueModule.read)
	local Signal1, Signal2_1 = CreateSignalFunction1(if Success and type(Result) == "string" then Result else config.authenticatedTheme)
	
	local function setAuthenticatedTheme(Callback)
		-- upvalues: Signal1 (copy), Signal2_1 (copy), PersistedValueModule (copy)
		local SignalResult = Signal1(false)
		local CallbackResult = if typeof(Callback) == "function" then Callback(SignalResult) else Callback
		Signal2_1(CallbackResult)
		
		if CallbackResult == nil then
			PersistedValueModule.clear()
			
			return
		else
			PersistedValueModule.write(CallbackResult)
		end
	end
	
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.debugKidsAccount)
	local Signal4, Signal2_3 = SignalsModule.createSignal(config.debugPlusSubscriber)
	local PersistedValueModule1 = CreatePersistedValueModule(p1, {
		key = "DeviceLevelTheme",
		backend = "appStorage",
		scope = "user",
		format = "text",
		identity = "keep",
		onError = function(p2, p3)
			-- upvalues: AppThemeKeysErrorsModule (upval)
			AppThemeKeysErrorsModule.report("storage", p3, { source = `AppThemeKeys.ThemeKeys.deviceLevelTheme.{p2}` })
		end
	})
	
	local _ = function()
		-- upvalues: PersistedValueModule1 (copy), config (copy)
		local Success, Result = pcall(PersistedValueModule1.read)
		
		return if Success and type(Result) == "string" then Result else config.deviceLevelTheme
	end
	
	local CreateSignalFunction2 = SignalsModule.createSignal
	local Success1, Result1 = pcall(PersistedValueModule1.read)
	local Signal5, Signal2_4 = CreateSignalFunction2(if Success1 and type(Result1) == "string" then Result1 else config.deviceLevelTheme)
	
	local function setDeviceLevelTheme(Callback)
		-- upvalues: Signal5 (copy), Signal2_4 (copy), PersistedValueModule1 (copy)
		local SignalResult = Signal5(false)
		local CallbackResult = if typeof(Callback) == "function" then Callback(SignalResult) else Callback
		Signal2_4(CallbackResult)
		
		if CallbackResult == nil then
			PersistedValueModule1.clear()
			
			return
		else
			PersistedValueModule1.write(CallbackResult)
		end
	end
	
	local PersistedValueModule2 = CreatePersistedValueModule(p1, {
		key = "KidsAccountHasResetToDefaultTheme",
		backend = "appStorage",
		scope = "device",
		format = "text",
		identity = "keep",
		onError = function(p2, p3)
			-- upvalues: AppThemeKeysErrorsModule (upval)
			AppThemeKeysErrorsModule.report("storage", p3, { source = `AppThemeKeys.ThemeKeys.deviceThemeKey.{p2}` })
		end
	})
	
	local _ = function()
		-- upvalues: PersistedValueModule2 (copy), config (copy)
		local Success, Result = pcall(PersistedValueModule2.read)
		
		return if Success and type(Result) == "string" then Result else config.deviceThemeKey
	end
	
	local CreateSignalFunction3 = SignalsModule.createSignal
	local Success2, Result2 = pcall(PersistedValueModule2.read)
	local Signal6, Signal2_5 = CreateSignalFunction3(if Success2 and type(Result2) == "string" then Result2 else config.deviceThemeKey)
	
	local function setDeviceThemeKey(Callback)
		-- upvalues: Signal6 (copy), Signal2_5 (copy), PersistedValueModule2 (copy)
		local SignalResult = Signal6(false)
		local CallbackResult = if typeof(Callback) == "function" then Callback(SignalResult) else Callback
		Signal2_5(CallbackResult)
		
		if CallbackResult == nil then
			PersistedValueModule2.clear()
			
			return
		else
			PersistedValueModule2.write(CallbackResult)
		end
	end
	
	local PersistedValueModule3 = CreatePersistedValueModule(p1, {
		key = "LaunchColorMode",
		backend = "appStorage",
		scope = "device",
		format = "text",
		identity = "keep",
		onError = function(p2, p3)
			-- upvalues: AppThemeKeysErrorsModule (upval)
			AppThemeKeysErrorsModule.report("storage", p3, { source = `AppThemeKeys.ThemeKeys.launchColorMode.{p2}` })
		end
	})
	
	local _ = function()
		-- upvalues: PersistedValueModule3 (copy), config (copy)
		local Success, Result = pcall(PersistedValueModule3.read)
		
		return if Success and type(Result) == "string" then Result else config.launchColorMode
	end
	
	local CreateSignalFunction = SignalsModule.createSignal
	local Success3, Result3 = pcall(PersistedValueModule3.read)
	local Signal7, Signal2_6 = CreateSignalFunction(if Success3 and type(Result3) == "string" then Result3 else config.launchColorMode)
	
	local function setLaunchColorMode(Callback)
		-- upvalues: Signal7 (copy), Signal2_6 (copy), PersistedValueModule3 (copy)
		local SignalResult = Signal7(false)
		local CallbackResult = if typeof(Callback) == "function" then Callback(SignalResult) else Callback
		Signal2_6(CallbackResult)
		
		if CallbackResult == nil then
			PersistedValueModule3.clear()
			
			return
		else
			PersistedValueModule3.write(CallbackResult)
		end
	end
	
	local Signal8, Signal2_7 = SignalsModule.createSignal(config.pageColorModeOverride)
	local Signal9, Signal2_8 = SignalsModule.createSignal(config.previewKey)
	local Signal10, Signal2_9 = SignalsModule.createSignal(config.suppressAccountTheme)
	local Signal11, Signal2_10 = SignalsModule.createSignal(config.writeStatus)
	local Signal12, Signal2_11 = SignalsModule.createSignal(config.writerUserId)
	local Signal13, Signal2_12 = SignalsModule.createSignal(p1.identity.userId(false))
	local ObserveUserIdModuleResult = ObserveUserIdModule(p1.identity, function(p2)
		-- upvalues: SignalsExperimentalModule (upval), Signal2_4 (copy), PersistedValueModule1 (copy), config (copy), Signal2_12 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2_4 (upval), PersistedValueModule1 (upval), config (upval), Signal2_12 (upval), p2 (copy)
			local Success, Result = pcall(PersistedValueModule1.read)
			Signal2_4(if Success and type(Result) == "string" then Result else config.deviceLevelTheme)
			Signal2_12(p2)
		end)
	end)
	local Count = 0
	
	return {
		getAccountKey = Signal,
		setAccountKey = Signal2,
		getAuthenticatedTheme = Signal1,
		setAuthenticatedTheme = setAuthenticatedTheme,
		getDebugKidsAccount = Signal3,
		setDebugKidsAccount = Signal2_2,
		getDebugPlusSubscriber = Signal4,
		setDebugPlusSubscriber = Signal2_3,
		getDeviceLevelTheme = Signal5,
		setDeviceLevelTheme = setDeviceLevelTheme,
		getDeviceThemeKey = Signal6,
		setDeviceThemeKey = setDeviceThemeKey,
		getLaunchColorMode = Signal7,
		setLaunchColorMode = setLaunchColorMode,
		getPageColorModeOverride = Signal8,
		setPageColorModeOverride = Signal2_7,
		getPreviewKey = Signal9,
		setPreviewKey = Signal2_8,
		getSuppressAccountTheme = Signal10,
		setSuppressAccountTheme = Signal2_9,
		getWriteStatus = Signal11,
		setWriteStatus = Signal2_10,
		getWriterUserId = Signal12,
		setWriterUserId = Signal2_11,
		getValuesUserId = Signal13,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), PersistedValueModule (copy), config (copy), Signal2_2 (copy), Signal2_3 (copy), Signal2_4 (copy), PersistedValueModule1 (copy), Signal2_5 (copy), PersistedValueModule2 (copy), Signal2_6 (copy), PersistedValueModule3 (copy), Signal2_7 (copy), Signal2_8 (copy), Signal2_9 (copy), Signal2_10 (copy), Signal2_11 (copy), Signal2_12 (copy), p1 (copy)
			local config1 = { suppressAccountTheme = false, writeStatus = "Idle" }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config1 (copy), Signal2_1 (upval), PersistedValueModule (upval), config (upval), Signal2_2 (upval), Signal2_3 (upval), Signal2_4 (upval), PersistedValueModule1 (upval), Signal2_5 (upval), PersistedValueModule2 (upval), Signal2_6 (upval), PersistedValueModule3 (upval), Signal2_7 (upval), Signal2_8 (upval), Signal2_9 (upval), Signal2_10 (upval), Signal2_11 (upval), Signal2_12 (upval), p1 (upval)
				Signal2(config1.accountKey)
				local Success, Result = pcall(PersistedValueModule.read)
				Signal2_1(if Success and type(Result) == "string" then Result else config.authenticatedTheme)
				Signal2_2(config1.debugKidsAccount)
				Signal2_3(config1.debugPlusSubscriber)
				local Success1, Result1 = pcall(PersistedValueModule1.read)
				Signal2_4(if Success1 and type(Result1) == "string" then Result1 else config.deviceLevelTheme)
				local Success2, Result2 = pcall(PersistedValueModule2.read)
				Signal2_5(if Success2 and type(Result2) == "string" then Result2 else config.deviceThemeKey)
				local Success3, Result3 = pcall(PersistedValueModule3.read)
				Signal2_6(if Success3 and type(Result3) == "string" then Result3 else config.launchColorMode)
				Signal2_7(config1.pageColorModeOverride)
				Signal2_8(config1.previewKey)
				Signal2_9(config1.suppressAccountTheme)
				Signal2_10(config1.writeStatus)
				Signal2_11(config1.writerUserId)
				Signal2_12(p1.identity.userId(false))
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function()
			-- upvalues: ObserveUserIdModuleResult (copy), PersistedValueModule (copy), PersistedValueModule1 (copy), PersistedValueModule2 (copy), PersistedValueModule3 (copy)
			ObserveUserIdModuleResult()
			PersistedValueModule.dispose()
			PersistedValueModule1.dispose()
			PersistedValueModule2.dispose()
			PersistedValueModule3.dispose()
		end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy)
	local State, State2 = createState(p1)
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	local DisposeFunction = State.dispose
	
	function State.dispose()
		-- upvalues: DisposeFunction (copy), Keep (copy), State2 (copy)
		DisposeFunction()
		Keep()
		State2()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("AppThemeKeys.ThemeKeys", create).get
})