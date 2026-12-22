local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateDisplayStoreModule = require(Parent.Adaptivity.Display.createDisplayStore)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local ThemeSourceModule = require(Parent.AppTheme.themeSource)
local HoldThemeForFontsModule = require(Parent.LayoutCore.holdThemeForFonts)
local VersionModule = require(Parent.Host.Version)
local CallGuardedModule = require(Parent.Host.callGuarded)
local CreateEngineLinkingModule = require(Parent.Host.createEngineLinking)
local CreateEngineWebViewModule = require(Parent.Host.createEngineWebView)
local CreateHostIdentityModule = require(Parent.Host.createHostIdentity)
local CreateReportErrorModule = require(Parent.Host.createReportError)
local SignalsModule = require(Parent.Signals)
local MessageBusModule = require(Parent.MessageBus.messageBus)
local list = { "manufacturer", "deviceName", "maxMemory", "availRAM" }
local FlagsModule = require(script.Parent.Flags)
local IsSubjectToDesktopPoliciesModule = require(Parent.PageRuntime.isSubjectToDesktopPolicies)
local BindAppPolicyModule = require(script.Parent.bindAppPolicy)
local ConnectScriptErrorsModule = require(script.Parent.connectScriptErrors)
local FormatLogEntryModule = require(script.Parent.formatLogEntry)
local FormatReportedErrorModule = require(script.Parent.formatReportedError)
local LogAllowlistedResponseModule = require(script.Parent.logAllowlistedResponse)
local CaptureModule = require(script.Parent.Flags.Capture)
local CreateSduiCaptureModule = require(script.Parent.createSduiCapture)
local CreateExternalIdentityWritersModule = require(script.Parent.createExternalIdentityWriters)
local CreateStubIdentityEngineModule = require(script.Parent.createStubIdentityEngine)
local MountCapturePanelModule = require(script.Parent.mountCapturePanel)
local Frozen = table.freeze({
	displayName = "Roblox",
	username = "Roblox",
	isVerified = true,
	hasRobloxSubscription = false
})
local Frozen1 = table.freeze({
	userId = 1,
	membershipType = 0,
	isUnder13 = false,
	countryCode = "US",
	username = Frozen.username,
	displayName = Frozen.displayName,
	isVerified = Frozen.isVerified,
	hasRobloxSubscription = Frozen.hasRobloxSubscription
})

local function log(_, ...) end

local function _(p1, p2)
	-- upvalues: Parent (copy)
	local CreateResult = nil
	
	return function(p3, p4, p5)
		-- upvalues: CreateResult (ref), Parent (upval), p1 (copy), p2 (copy)
		if CreateResult == nil then
			local Dev = Parent:FindFirstChild("Dev")
			local HostDev = if Dev == nil then nil else Dev:FindFirstChild("HostDev")
			local TelemetrySinkCheck = if HostDev == nil then nil else HostDev:FindFirstChild("telemetrySinkCheck")
			local v1 = false
			local v2 = nil
			
			if TelemetrySinkCheck ~= nil then
				v1, v36 = pcall(require, TelemetrySinkCheck)
			end
			if not v1 then
				CreateResult = false
				
				return
			end
			local Tbl = {}
			
			if p1 then
				local ReportedErrors = HostDev:FindFirstChild("reportedErrors")
				local v3 = false
				local v4 = nil
				
				if ReportedErrors ~= nil then
					v3, v40 = pcall(require, ReportedErrors)
				end
				if v3 then
					v4.register(function()
						-- upvalues: Tbl (copy)
						local Copy = table.clone(Tbl)
						table.clear(Tbl)
						
						return Copy
					end)
				end
			end
			CreateResult = v2.create(v2.declarations(Parent), function(p6)
				-- upvalues: p1 (upval), Tbl (copy)
				warn(`[RobloxAppHost] analytics parity: {p6}`)
				
				if p1 then
					table.insert(Tbl, `analytics parity: {p6}`)
				end
			end, p1, p2)
		end
		if CreateResult ~= false then
			CreateResult.sent(p3, p4, p5)
		end
	end
end

local _ = function(Text: string): string
	return (string.gsub(string.gsub(Text, "^%a+://[^/]*", ""), "%?.*$", ""))
end

return function(p1)
	-- upvalues: CaptureModule (copy), CreateSduiCaptureModule (copy), MountCapturePanelModule (copy), SignalsModule (copy), log (copy), CreateDisplayStoreModule (copy), FlagsModule (copy), Parent (copy), CreateHostIdentityModule (copy), CreateStubIdentityEngineModule (copy), Frozen1 (copy), Frozen (copy), CreateExternalIdentityWritersModule (copy), BindAppPolicyModule (copy), VersionModule (copy), CreateEngineLinkingModule (copy), CreateEngineWebViewModule (copy), ConnectScriptErrorsModule (copy), CreateReportErrorModule (copy), FormatReportedErrorModule (copy), MessageBusModule (copy), list (copy), IsSubjectToDesktopPoliciesModule (copy), FormatLogEntryModule (copy), LogAllowlistedResponseModule (copy), HoldThemeForFontsModule (copy), ThemeSourceModule (copy), CreateTransientRequestsModule (copy), CallGuardedModule (copy)
	local Fixtures = if p1 and p1.fixtures then p1.fixtures else {}
	local FixtureChunks = if p1 and p1.fixtureChunks then p1.fixtureChunks else {}
	local Transport = if p1 then p1.transport else nil
	local SduiCaptureModule = if Transport and CaptureModule.FFlagDebugCaptureSduiResponses then CreateSduiCaptureModule({ transport = Transport }) else nil
	
	if SduiCaptureModule then
		local Success, Result = pcall(MountCapturePanelModule, SduiCaptureModule, game:GetService("CoreGui"))
		
		if not Success then
			warn(`[RobloxAppHost] the SDUI capture panel did not mount: {Result}`)
		end
	end
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local t = {}
	local t1 = {}
	local t2 = {}
	local t3 = {}
	local Flag = false
	local config = { level1 = {} }
	
	local function _(p2)
		-- upvalues: log (upval)
		return function(_)
			-- upvalues: log (upval), p2 (copy)
			log(`listen {p2}`)
			
			return function() end
		end
	end
	
	local Tbl = {}
	local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
	local Signal1, Signal2_1 = SignalsModule.createSignal(true)
	local Signal3 = SignalsModule.createSignal(false)
	AppLifecycleObserverService.OnUnhide:Connect(function()
		-- upvalues: log (upval), Signal2_1 (copy)
		log("unhide")
		Signal2_1(true)
	end)
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local Copy = if p1 and p1.flags then table.clone(p1.flags) else FlagsModule
	local v4: boolean = p1 ~= nil and p1.inTest == true
	
	local function v67(p2)
		-- upvalues: Copy (copy)
		local Entry = Copy[p2]
		
		return if typeof(Entry) == "string" then Entry else nil
	end
	
	local Enabled = nil
	
	local function v68(p2, p3, p4)
		-- upvalues: Enabled (ref), Parent (upval), v4 (copy), v67 (copy)
		if Enabled == nil then
			local Dev = Parent:FindFirstChild("Dev")
			local HostDev = if Dev == nil then nil else Dev:FindFirstChild("HostDev")
			local TelemetrySinkCheck = if HostDev == nil then nil else HostDev:FindFirstChild("telemetrySinkCheck")
			local v5 = false
			local v6 = nil
			
			if TelemetrySinkCheck ~= nil then
				v5, v36 = pcall(require, TelemetrySinkCheck)
			end
			if not v5 then
				Enabled = false
				
				return
			end
			local Tbl = {}
			
			if v4 then
				local ReportedErrors = HostDev:FindFirstChild("reportedErrors")
				local v7 = false
				local v8 = nil
				
				if ReportedErrors ~= nil then
					v7, v40 = pcall(require, ReportedErrors)
				end
				if v7 then
					v8.register(function()
						-- upvalues: Tbl (copy)
						local Copy = table.clone(Tbl)
						table.clear(Tbl)
						
						return Copy
					end)
				end
			end
			Enabled = v6.create(v6.declarations(Parent), function(p5)
				-- upvalues: v4 (upval), Tbl (copy)
				warn(`[RobloxAppHost] analytics parity: {p5}`)
				
				if v4 then
					table.insert(Tbl, `analytics parity: {p5}`)
				end
			end, v4, v67)
		end
		if Enabled ~= false then
			Enabled.sent(p2, p3, p4)
		end
	end
	
	v4 = nil
	
	local function logIdentity(Message)
		-- upvalues: v4 (ref)
		if v4 == nil then
			warn(`[RobloxAppHost] {Message}`)
			
			return
		else
			v4.log({
				level = "Warning",
				tag = "RobloxAppHost",
				message = Message
			})
		end
	end
	
	local Flag1 = false
	local Flag2 = false
	local config1 = {
		getItem = function(Key)
			-- upvalues: t3 (copy), Flag1 (ref)
			if t3[Key] ~= nil then
				return t3[Key]
			end
			local Success, Result = pcall(function()
				-- upvalues: Key (copy)
				return game:GetService("MemStorageService"):GetItem(Key)
			end)
			
			if Success then
				return if type(Result) == "string" and Result ~= "" then Result else nil
			end
			if not Flag1 then
				Flag1 = true
				warn(`[RobloxAppHost] reading the app policy from MemStorageService failed: {Result}`)
			end
			return nil
		end,
		bindAndFire = function(Key, Callback)
			-- upvalues: Flag2 (ref)
			local Success, Result = pcall(function()
				-- upvalues: Key (copy), Callback (copy)
				return game:GetService("MemStorageService"):BindAndFire(Key, Callback)
			end)
			
			if Success then
				return function()
					-- upvalues: Result (copy)
					Result:Disconnect()
				end
			end
			if not Flag2 then
				Flag2 = true
				warn(`[RobloxAppHost] binding the app policy in MemStorageService failed: {Result}`)
			end
			return function() end
		end,
		storeKey = function(): string
			local LocalPlayer = game:GetService("Players").LocalPlayer
			
			return `GUAC:{(if LocalPlayer and LocalPlayer.UserId > 0 then LocalPlayer.UserId else nil) or -1}:app-policy`
		end,
		storeUserId = function()
			local LocalPlayer = game:GetService("Players").LocalPlayer
			
			return if LocalPlayer and LocalPlayer.UserId > 0 then LocalPlayer.UserId else nil
		end,
		onStoreKeyChanged = function(Callback: () -> ())
			local Players = game:GetService("Players")
			local Connection = nil
			Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
				-- upvalues: Connection (ref), Players (copy), Callback (copy)
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				local LocalPlayer = Players.LocalPlayer
				
				if LocalPlayer then
					Connection = LocalPlayer:GetPropertyChangedSignal("UserId"):Connect(Callback)
				end
				Callback()
			end)
			
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			local LocalPlayer = Players.LocalPlayer
			
			if LocalPlayer then
				Connection = LocalPlayer:GetPropertyChangedSignal("UserId"):Connect(Callback)
			end
			Callback()
		end
	}
	local v5 = nil
	
	local _ = function()
		-- upvalues: v5 (ref), BindAppPolicyModule (upval), config1 (copy)
		local V74 = v5 or BindAppPolicyModule(config1, warn)
		v5 = V74
		
		return V74
	end
	
	local v6 = "experienceJoin"
	
	local function OnExperienceJoin(_)
		-- upvalues: log (upval), v6 (copy)
		log(`listen {v6}`)
		
		return function() end
	end
	
	local v7 = "experienceLeave"
	local config2 = {
		version = VersionModule,
		clock = {
			now = os.clock,
			wallTimeMillis = function()
				return DateTime.now().UnixTimestampMillis
			end,
			delay = function(Delay, Callback)
				local Flag = false
				local DelayedThread = task.delay(Delay, function()
					-- upvalues: Flag (ref), Callback (copy)
					Flag = true
					Callback()
				end)
				
				return function()
					-- upvalues: Flag (ref), DelayedThread (copy)
					if not Flag then
						task.cancel(DelayedThread)
					end
				end
			end
		},
		identity = (function()
			-- upvalues: p1 (copy), v4 (ref), CreateHostIdentityModule (upval), CreateStubIdentityEngineModule (upval), logIdentity (copy), Frozen1 (upval), SignalsModule (upval), Frozen (upval), CreateExternalIdentityWritersModule (upval)
			if p1 == nil or p1.identityEngine == nil or p1.signInState ~= nil then
				if p1 == nil or p1.signInState == nil and p1.localUserId == nil and p1.localUser == nil then
					return CreateHostIdentityModule(CreateStubIdentityEngineModule(logIdentity), { state = "signedIn", cachedUser = Frozen1 })
				end
				local LocalUserId = if p1 then p1.localUserId else nil
				
				local function _()
					-- upvalues: LocalUserId (copy)
					if LocalUserId == nil then
						return 1
					else
						local LocalUserIdResult: number = LocalUserId()
						
						return if LocalUserIdResult == nil or LocalUserIdResult <= 0 then nil else LocalUserIdResult
					end
				end
				local SignInStateFunction = nil
				
				if p1 and p1.signInState then
					SignInStateFunction = p1.signInState
				else
					local CreateSignalFunction = SignalsModule.createSignal
					local v8 = nil
					
					if LocalUserId == nil then
						v8 = 1
					else
						local LocalUserIdResult: number = LocalUserId()
						v8 = if LocalUserIdResult == nil or LocalUserIdResult <= 0 then nil else LocalUserIdResult
					end
					SignInStateFunction = CreateSignalFunction(if v8 == nil then "signedOut" else "signedIn")
				end
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: SignInStateFunction (copy), LocalUserId (copy)
					if SignInStateFunction(p2) ~= "signedIn" then
						return nil
					elseif LocalUserId == nil then
						return 1
					else
						local LocalUserIdResult: number = LocalUserId()
						
						return if LocalUserIdResult == nil or LocalUserIdResult <= 0 then nil else LocalUserIdResult
					end
				end)
				local LocalUser = if p1 then p1.localUser else nil
				local Computed1 = SignalsModule.createComputed(function(p2)
					-- upvalues: Computed (copy), LocalUserId (copy), Frozen (upval), LocalUser (copy)
					return if Computed(p2) == nil then nil elseif LocalUserId == nil then Frozen elseif LocalUser then LocalUser() else nil
				end)
				local ExternalIdentityWritersModule = CreateExternalIdentityWritersModule(logIdentity)
				
				return {
					userId = Computed,
					signInState = SignInStateFunction,
					localUser = Computed1,
					completeSignIn = ExternalIdentityWritersModule.completeSignIn,
					signOut = ExternalIdentityWritersModule.signOut,
					reportSignedOut = ExternalIdentityWritersModule.reportSignedOut,
					takeLaunchSwitch = ExternalIdentityWritersModule.takeLaunchSwitch
				}
			else
				local IdentityEngine = p1.identityEngine
				local CachedUser = nil
				
				if p1.launchUser ~= nil then
					local Success, Result = pcall(p1.launchUser)
					
					if Success then
						CachedUser = Result
					else
						local Message: string = `the launch user could not be read, starting signed out: {Result}`
						
						if v4 == nil then
							warn(`[RobloxAppHost] {Message}`)
						else
							v4.log({
								level = "Warning",
								tag = "RobloxAppHost",
								message = Message
							})
						end
					end
				end
				if CachedUser ~= nil then
					local Success1, Result1 = pcall(IdentityEngine.setLocalPlayer, CachedUser)
					
					if not Success1 then
						local Message: string = `the engine's local player could not be set: {Result1}`
						
						if v4 == nil then
							warn(`[RobloxAppHost] {Message}`)
						else
							v4.log({
								level = "Warning",
								tag = "RobloxAppHost",
								message = Message
							})
						end
					end
					local Success2, Result2 = pcall(IdentityEngine.initializeUserLayers, CachedUser.userId)
					
					if not Success2 then
						local Message: string = `the user layers could not be initialized: {Result2}`
						
						if v4 == nil then
							warn(`[RobloxAppHost] {Message}`)
						else
							v4.log({
								level = "Warning",
								tag = "RobloxAppHost",
								message = Message
							})
						end
					end
				end
				return CreateHostIdentityModule(p1.identityEngine, if CachedUser == nil then { state = "signedOut", cachedUser = nil } else { state = "signedIn", cachedUser = CachedUser })
			end
		end)(),
		linking = CreateEngineLinkingModule(function(Name)
			return game:GetEngineFeature(Name)
		end),
		webView = CreateEngineWebViewModule(function(Name)
			return game:GetEngineFeature(Name)
		end, function()
			-- upvalues: v4 (ref)
			return if v4 == nil then os.clock() else v4.clock.now()
		end, function(p2, p3)
			-- upvalues: v4 (ref)
			if v4 ~= nil then
				v4.analytics.reportError(p2, p3)
			end
		end),
		navigation = {
			navigate = function(p2, p3)
				-- upvalues: log (upval), Signal2 (copy)
				log(`navigate {p2}`, p3)
				Signal2(p2)
			end,
			navigateRoute = function(p2, p3)
				-- upvalues: log (upval), Signal2 (copy)
				log(`navigateRoute {p2.route}`, p3)
				Signal2(p2.route)
			end,
			replace = function(p2, p3)
				-- upvalues: log (upval), Signal2 (copy)
				log(`replace {p2}`, p3)
				Signal2(p2)
			end,
			goBack = function()
				-- upvalues: log (upval)
				log("goBack")
			end,
			dismiss = function(p2): boolean
				-- upvalues: log (upval)
				log(`dismiss {p2}`)
				
				return false
			end,
			resetTo = function(p2, p3)
				-- upvalues: log (upval), Signal2 (copy)
				log(`resetTo {p2}`, p3)
				Signal2(p2)
			end,
			currentRoute = Signal,
			analyticsRouteNames = SignalsModule.createComputed(function(p2)
				-- upvalues: Signal (copy)
				local SignalResult = Signal(p2)
				
				return if SignalResult == nil then {} else { SignalResult }
			end),
			isOnScreen = function(Key)
				-- upvalues: t (copy), SignalsModule (upval), Signal (copy)
				local Entry = t[Key]
				
				if Entry then
					return Entry
				else
					local Computed = SignalsModule.createComputed(function(p2): boolean
						-- upvalues: Signal (upval), Key (copy)
						return Signal(p2) == Key
					end)
					t[Key] = Computed
					
					return Computed
				end
			end
		},
		lifecycle = {
			markReadyToRender = function()
				-- upvalues: log (upval)
				log("markReadyToRender")
			end,
			markPageLoaded = function(p2)
				-- upvalues: log (upval)
				log(`markPageLoaded {p2}`)
			end,
			markInteractive = function()
				-- upvalues: Flag (ref), log (upval)
				if not Flag then
					Flag = true
					log("markInteractive")
					
					return
				end
			end,
			onHide = function(Key)
				-- upvalues: Tbl (copy)
				Tbl[Key] = true
				
				return function()
					-- upvalues: Tbl (upval), Key (copy)
					Tbl[Key] = nil
				end
			end,
			isAppVisible = Signal1,
			isInExperience = Signal3,
			onExperienceJoin = OnExperienceJoin,
			onExperienceLeave = function(_)
				-- upvalues: log (upval), v7 (copy)
				log(`listen {v7}`)
				
				return function() end
			end,
			restartApp = function()
				-- upvalues: log (upval)
				log("restartApp")
				local GuiService = game:GetService("GuiService")
				GuiService:BroadcastNotification("", GuiService:GetNotificationTypeList().RESTART_LUA_APP)
			end,
			onScriptError = ConnectScriptErrorsModule
		},
		session = {
			setSession = function(p2, Key, p3)
				-- upvalues: log (upval), config (copy)
				log(`setSession {p2} {Key} {p3}`)
				config[Key] = {}
			end,
			replaceSession = function(Key, p2)
				-- upvalues: log (upval), config (copy)
				log(`replaceSession {Key} {p2}`)
				config[Key] = {}
			end,
			removeSession = function(Key)
				-- upvalues: log (upval), config (copy)
				log(`removeSession {Key}`)
				config[Key] = nil
			end,
			removeSessionsWithMetadataKey = function(p2)
				-- upvalues: log (upval), config (copy)
				log(`removeSessionsWithMetadataKey {p2}`)
				
				for i, value in config do
					if value[p2] ~= nil then
						config[i] = nil
					end
				end
			end,
			setMetadata = function(p3, Key, p4)
				-- upvalues: log (upval), config (copy)
				log(`setMetadata {p3} {Key}`, p4)
				local Entry = config[p3]
				
				if Entry ~= nil then
					Entry[Key] = p4
				end
			end,
			sessionExists = function(p3): boolean
				-- upvalues: config (copy)
				return config[p3] ~= nil
			end,
			getSession = function(_)
				return nil
			end,
			getMetadata = function(p3, p4)
				-- upvalues: config (copy)
				local Entry = config[p3]
				
				return if Entry == nil then nil else Entry[p4]
			end
		},
		storage = {
			get = function(Key)
				-- upvalues: t2 (copy), t1 (copy)
				local Entry = t2[Key]
				
				if Entry ~= nil and Entry <= DateTime.now().UnixTimestampMillis then
					t1[Key] = nil
					t2[Key] = nil
				end
				return t1[Key]
			end,
			set = function(Key, p3, p4)
				-- upvalues: t1 (copy), t2 (copy)
				t1[Key] = p3
				t2[Key] = if p4 then p4.expiresAtMillis else nil
			end,
			remove = function(Key)
				-- upvalues: t1 (copy), t2 (copy)
				t1[Key] = nil
				t2[Key] = nil
			end,
			memoryGet = function(p3)
				-- upvalues: t3 (copy)
				return t3[p3]
			end,
			memorySet = function(Key, p3)
				-- upvalues: t3 (copy)
				t3[Key] = p3
			end
		},
		prefetch = {
			popPendingSessionId = function(_)
				return nil
			end,
			writeDescriptor = function(p3, p4)
				-- upvalues: log (upval)
				log(`writeDescriptor {p3}`, p4)
			end
		},
		analytics = {
			logEvent = function(p3, p4)
				-- upvalues: log (upval), v68 (copy)
				log(`telemetry LogEvent {p3.eventName}`, p4)
				v68("LogEvent", p3, p4)
			end,
			logCounter = function(p3, Data, Value)
				-- upvalues: log (upval), v68 (copy)
				log(`telemetry LogCounter {p3.eventName}`, { data = Data, value = Value })
				v68("LogCounter", p3, Data)
			end,
			logStat = function(p3, Data, Value)
				-- upvalues: log (upval), v68 (copy)
				log(`telemetry LogStat {p3.eventName}`, { data = Data, value = Value })
				v68("LogStat", p3, Data)
			end,
			reportError = CreateReportErrorModule({
				report = function(p3, p4)
					-- upvalues: log (upval), FormatReportedErrorModule (upval)
					log(`reportError {FormatReportedErrorModule(p3, p4)}`, p4)
					task.spawn(function()
						-- upvalues: FormatReportedErrorModule (upval), p3 (copy), p4 (copy)
						error(FormatReportedErrorModule(p3, p4), 0)
					end)
				end,
				getFlags = function()
					-- upvalues: Copy (copy)
					return Copy
				end
			})
		},
		content = {
			watchAssetFetchFailure = function(Text: string, Callback)
				-- upvalues: v4 (ref)
				local ContentProvider = game:GetService("ContentProvider")
				local Flag = false
				local Connection = nil
				
				local function finish()
					-- upvalues: Flag (ref), Connection (ref)
					Flag = true
					
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
				end
				
				local function onStatus(AssetFetchStatus)
					-- upvalues: Flag (ref), Connection (ref), Callback (copy)
					if Flag or AssetFetchStatus ~= Enum.AssetFetchStatus.Failure and AssetFetchStatus ~= Enum.AssetFetchStatus.TimedOut then return end
					Flag = true
					
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					Callback(AssetFetchStatus.Name)
				end
				
				local Success, Result = pcall(function()
					-- upvalues: Connection (ref), ContentProvider (copy), Text (copy), onStatus (copy), Flag (ref), Callback (copy)
					Connection = ContentProvider:GetAssetFetchStatusChangedSignal(Text):Connect(onStatus)
					local AssetFetchStatus = ContentProvider:GetAssetFetchStatus(Text)
					
					if not Flag then
						if AssetFetchStatus ~= Enum.AssetFetchStatus.Failure and AssetFetchStatus ~= Enum.AssetFetchStatus.TimedOut then return end
						Flag = true
						
						if Connection ~= nil then
							Connection:Disconnect()
							Connection = nil
						end
						Callback(AssetFetchStatus.Name)
					end
				end)
				
				if not Success then
					Flag = true
					
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					if v4 ~= nil then
						v4.analytics.reportError(Result, {
							source = "RobloxAppHost.watchAssetFetchFailure",
							uri = string.match(Text, "^[^?&]*")
						})
					end
				end
				return finish
			end
		},
		device = {
			systemInfo = function()
				-- upvalues: MessageBusModule (upval), list (upval)
				local CallResult = MessageBusModule.call(MessageBusModule.getMessageId("SystemInfo", "getSystemInfo"), list)
				local config = { platform = "studio-preview" }
				
				if typeof(CallResult) == "table" then
					for i, value in CallResult do
						config[i] = value
					end
				end
				return config
			end,
			defaultsToGridPageLayout = function()
				-- upvalues: IsSubjectToDesktopPoliciesModule (upval)
				return game:GetService("VRService"):IsVRAppBuild() or IsSubjectToDesktopPoliciesModule()
			end
		},
		experiments = {
			variant = function(_, _)
				return nil
			end,
			logExposure = function(p3, p4)
				-- upvalues: log (upval)
				log(`logExposure {p3}`, p4)
			end,
			policy = function(p3, p4)
				-- upvalues: p1 (copy), v5 (ref), BindAppPolicyModule (upval), config1 (copy)
				if p1 and p1.policies then
					return p1.policies[p3]
				else
					local V74 = v5 or BindAppPolicyModule(config1, warn)
					v5 = V74
					
					return V74.policy(p3, p4)
				end
			end,
			policyUserId = function(p3)
				-- upvalues: p1 (copy), v5 (ref), BindAppPolicyModule (upval), config1 (copy)
				if p1 and p1.policies then
					return nil
				else
					local V74 = v5 or BindAppPolicyModule(config1, warn)
					v5 = V74
					
					return V74.policyUserId(p3)
				end
			end
		},
		flags = Copy,
		log = function(Replaced)
			-- upvalues: FormatLogEntryModule (upval)
			if Replaced.level == "Error" or Replaced.level == "Warning" then
				warn(FormatLogEntryModule(Replaced))
				
				return
			end
			if Replaced.level == "Info" then
				print(FormatLogEntryModule(Replaced))
			end
		end,
		showSnackbar = function(p3)
			-- upvalues: log (upval), v3 (ref)
			log(`showSnackbar {p3.title}`, p3)
			v3.showSnackbar(p3)
		end,
		showDialog = function(p3)
			-- upvalues: log (upval), v3 (ref)
			log("showDialog", p3)
			local ShowDialogResult = v3.showDialog(p3)
			
			return function()
				-- upvalues: log (upval), ShowDialogResult (copy)
				log("closeDialog")
				ShowDialogResult()
			end
		end,
		showSheet = function(p3, p4, p5)
			-- upvalues: log (upval), v3 (ref)
			log(`showSheet {p3}`, p4, p5)
			local ShowSheetResult = v3.showSheet(p3, p4, p5)
			
			return function()
				-- upvalues: log (upval), ShowSheetResult (copy)
				log("closeSheet")
				ShowSheetResult()
			end
		end,
		showDialogRoute = function(p3, p4, p5, p6)
			-- upvalues: log (upval), v3 (ref)
			log(`showDialog {p3.route}`, p4, p5)
			local ShowDialogRouteResult = v3.showDialogRoute(p3, p4, p5, p6)
			
			return function()
				-- upvalues: log (upval), ShowDialogRouteResult (copy)
				log("closeDialog")
				ShowDialogRouteResult()
			end
		end,
		showSheetRoute = function(p3, p4, p5, p6)
			-- upvalues: log (upval), v3 (ref)
			log(`showSheet {p3.route}`, p4, p5)
			local ShowSheetRouteResult = v3.showSheetRoute(p3, p4, p5, p6)
			
			return function()
				-- upvalues: log (upval), ShowSheetRouteResult (copy)
				log("closeSheet")
				ShowSheetRouteResult()
			end
		end,
		launchExperience = function(p3, p4)
			-- upvalues: log (upval)
			log(`launchExperience {p3}`, p4)
		end,
		transport = {
			request = function(p3, Callback3: (any) -> ())
				-- upvalues: Transport (copy), SduiCaptureModule (copy), log (upval), LogAllowlistedResponseModule (upval), Fixtures (copy), FixtureChunks (copy)
				if Transport then
					local v8 = p3
					local OnMessage = nil
					
					if SduiCaptureModule then
						v8, OnMessage = SduiCaptureModule.prepare(p3)
					end
					return Transport.request(v8, function(p4)
						-- upvalues: log (upval), p3 (copy), LogAllowlistedResponseModule (upval), SduiCaptureModule (upval), OnMessage (ref), Callback3 (copy)
						log(`request {p3.method} {p3.url}: {p4.status}`)
						LogAllowlistedResponseModule.log(string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", ""), p4.body)
						
						if SduiCaptureModule and OnMessage then
							SduiCaptureModule.complete(OnMessage, p4)
						end
						Callback3(p4)
					end)
				else
					local OnMessage = Fixtures
					local OnMessageEntry = OnMessage[string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", "")]
					
					if OnMessageEntry == nil then
						OnMessage = log
						OnMessage(`request {p3.method} {p3.url}: no fixture, responding 501`)
						OnMessage = Callback3
						OnMessage({ ok = false, status = 501, body = "", headers = {} })
					else
						OnMessage = log
						OnMessage(`request {p3.method} {p3.url}: fixture {OnMessageEntry.status}`)
						OnMessage = p3.onMessage
						local Chunks = OnMessageEntry.chunks or FixtureChunks[string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", "")]
						
						if Chunks and OnMessage then
							for _, chunk in Chunks do
								OnMessage(chunk)
							end
						end
						Callback3({
							ok = OnMessageEntry.status >= 200 and OnMessageEntry.status < 300,
							status = OnMessageEntry.status,
							body = OnMessageEntry.body,
							headers = {}
						})
					end
					OnMessage = function() end
					
					return OnMessage
				end
			end
		},
		getDisplayStore = function()
			-- upvalues: v1 (ref), p1 (copy), CreateDisplayStoreModule (upval)
			local v9 = v1
			
			if v9 == nil then
				local DisplayStore = if p1 and p1.createDisplayStore then p1.createDisplayStore() else CreateDisplayStoreModule()
				v1 = DisplayStore
				
				return DisplayStore
			else
				return v9
			end
		end,
		getTheme = function(p4)
			-- upvalues: v2 (ref), HoldThemeForFontsModule (upval), ThemeSourceModule (upval), v1 (ref), p1 (copy), CreateDisplayStoreModule (upval)
			local v9 = v2
			
			if v9 == nil then
				local GetTheme = ThemeSourceModule.getTheme
				local v10 = v1
				local v11 = nil
				
				if v10 == nil then
					local DisplayStore = if p1 and p1.createDisplayStore then p1.createDisplayStore() else CreateDisplayStoreModule()
					v1 = DisplayStore
					v11 = DisplayStore
				else
					v11 = v10
				end
				v9 = HoldThemeForFontsModule(GetTheme, v11)
				v2 = v9
			end
			return v9.getTheme(p4)
		end,
		loadTable = function(ChildName)
			local RobloxGui = game:GetService("CoreGui"):FindFirstChild("RobloxGui")
			local Modules = RobloxGui and RobloxGui:FindFirstChild("Modules")
			local Common = Modules and Modules:FindFirstChild("Common")
			local Locales = Common and Common:FindFirstChild("Locales")
			local ChildName1 = Locales and Locales:FindFirstChild(ChildName)
			
			return if ChildName1 == nil or not ChildName1:IsA("ModuleScript") then nil else require(ChildName1)
		end
	}
	v4 = config2
	
	if not table.isfrozen(config2.flags) then
		table.freeze(config2.flags)
	end
	v3 = CreateTransientRequestsModule(config2)
	AppLifecycleObserverService.OnHide:Connect(function()
		-- upvalues: log (upval), Tbl (copy), CallGuardedModule (upval), config2 (copy), Signal2_1 (copy)
		log("hide")
		
		for i in table.clone(Tbl) do
			CallGuardedModule(config2.analytics.reportError, "RobloxAppHost.onHide", i)
		end
		Signal2_1(false)
	end)
	
	return config2
end