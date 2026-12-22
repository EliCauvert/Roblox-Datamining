local Parent = script:FindFirstAncestor("HostDev").Parent.Parent
local VersionModule = require(Parent.Host.Version)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CallGuardedModule = require(Parent.Host.callGuarded)
local CreateHostIdentityModule = require(Parent.Host.createHostIdentity)
local ReportedErrorsModule = require(script.Parent.reportedErrors)
local TelemetrySinkCheckModule = require(script.Parent.telemetrySinkCheck)
local config = {
	__index = function(_, p1)
		return p1
	end
}
local config1 = {
	["en-us"] = { ["CommonUI.Features.Label.Home"] = "Home" }
}
local ApplyAllOnModule = require(script.Parent.applyAllOn)
local DefaultFlagsModule = require(script.Parent.Generated.defaultFlags)

return function(LinkingAnswers)
	-- upvalues: config1 (copy), config (copy), SignalsModule (copy), CreateHostIdentityModule (copy), SignalsExperimentalModule (copy), VersionModule (copy), ReportedErrorsModule (copy), TelemetrySinkCheckModule (copy), Parent (copy), ApplyAllOnModule (copy), DefaultFlagsModule (copy), CallGuardedModule (copy)
	local CreateDisplayStore = if LinkingAnswers then LinkingAnswers.createDisplayStore else nil
	local CreateTransientRequests = if LinkingAnswers then LinkingAnswers.createTransientRequests else nil
	local config2 = { name = "Default", colorMode = "Dark" }
	local LocaleTables = if LinkingAnswers and LinkingAnswers.localeTables then LinkingAnswers.localeTables else config1
	local EnUs = LocaleTables["en-us"]
	
	if EnUs and getmetatable(EnUs) == nil then
		setmetatable(EnUs, config)
	end
	local Calls = {}
	local List1 = {}
	local Telemetry = {}
	local CreateResult = nil
	local Exposures = {}
	local StorageValues = {}
	local StorageExpiries = {}
	local v1 = nil
	local v2 = false
	local Key = nil
	local Callback = nil
	local v3 = nil
	local Count = 0
	local MemoryValues = {}
	local t = {}
	
	local function v31(_)
		return { ok = false, status = 404, body = "", headers = {} }
	end
	
	local function v32(_)
		return nil
	end
	
	local List = nil
	local config3 = { hide = {} }
	local config4 = { experienceJoin = {}, experienceLeave = {} }
	
	local function record(HostInterface, Method, ...)
		-- upvalues: Calls (copy)
		table.insert(Calls, {
			hostInterface = HostInterface,
			method = Method,
			arguments = { ... }
		})
	end
	
	local function _(p1)
		-- upvalues: config3 (copy)
		return function(Value)
			-- upvalues: config3 (upval), p1 (copy)
			table.insert(config3[p1], Value)
			
			return function()
				-- upvalues: config3 (upval), p1 (upval), Value (copy)
				local FoundIndex: number? = table.find(config3[p1], Value)
				
				if FoundIndex then
					table.remove(config3[p1], FoundIndex)
				end
			end
		end
	end
	
	local _ = function(p1)
		-- upvalues: config4 (copy)
		return function(Value)
			-- upvalues: config4 (upval), p1 (copy)
			table.insert(config4[p1], Value)
			
			return function()
				-- upvalues: config4 (upval), p1 (upval), Value (copy)
				local FoundIndex: number? = table.find(config4[p1], Value)
				
				if FoundIndex then
					table.remove(config4[p1], FoundIndex)
				end
			end
		end
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(LinkingAnswers ~= nil and LinkingAnswers.shouldStartInExperience == true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local t1 = {}
	local Signal3, Signal2_2 = SignalsModule.createSignal(not (LinkingAnswers and LinkingAnswers.shouldStartHidden))
	local Tbl = {}
	
	local _ = function(LocalUser)
		return {
			displayName = LocalUser.displayName,
			username = LocalUser.username,
			isVerified = LocalUser.isVerified,
			hasRobloxSubscription = LocalUser.hasRobloxSubscription
		}
	end
	
	local _ = function(UserId)
		return {
			membershipType = 0,
			isUnder13 = false,
			isVerified = false,
			hasRobloxSubscription = false,
			countryCode = "US",
			userId = UserId,
			username = `user{UserId}`,
			displayName = `User{UserId}`
		}
	end
	
	local t2 = {}
	local Flag = false
	local config5 = {
		setLocalPlayer = function(p1)
			-- upvalues: record (copy)
			record("identity", "setLocalPlayer", p1)
		end,
		writeCachedUser = function(p1)
			-- upvalues: record (copy)
			record("identity", "writeCachedUser", p1)
		end,
		writeAccountBlob = function(p1)
			-- upvalues: record (copy)
			record("identity", "writeAccountBlob", p1)
		end,
		writeSwitchStatus = function(p1)
			-- upvalues: record (copy)
			record("identity", "writeSwitchStatus", p1)
		end,
		initializeUserLayers = function(p1)
			-- upvalues: record (copy)
			record("identity", "initializeUserLayers", p1)
		end,
		clearUserLayers = function()
			-- upvalues: record (copy)
			record("identity", "clearUserLayers")
		end,
		flush = function()
			-- upvalues: record (copy)
			record("identity", "flush")
		end,
		notify = function(p1, p2, p3)
			-- upvalues: record (copy)
			record("identity", "notify", p1, p2, p3)
		end,
		hasSavedAccounts = function(): boolean
			return false
		end,
		takeSwitch = function(): boolean
			-- upvalues: record (copy), Flag (ref)
			record("identity", "takeSwitch")
			local Flag1: boolean = Flag
			Flag = false
			
			return Flag1
		end,
		writeSwitchStartupQueryParameters = function(p1)
			-- upvalues: record (copy)
			record("identity", "writeSwitchStartupQueryParameters", p1)
		end,
		canRelaunch = function(): boolean
			return false
		end,
		log = function(Message)
			-- upvalues: t2 (copy)
			t2.log({ level = "Warning", tag = "Identity", message = Message })
		end
	}
	local Signal4, Signal2_3 = SignalsModule.createSignal({ userId = 1, state = "signedIn", identity = nil })
	local Signal5, Signal2_4 = SignalsModule.createSignal({ user = nil })
	
	local function userFor(UserId, LocalUser)
		local config = {
			membershipType = 0,
			isUnder13 = false,
			isVerified = false,
			hasRobloxSubscription = false,
			countryCode = "US",
			userId = UserId,
			username = `user{UserId}`,
			displayName = `User{UserId}`
		}
		
		return if LocalUser == nil then config else {
			userId = UserId,
			username = LocalUser.username,
			displayName = LocalUser.displayName,
			membershipType = config.membershipType,
			isUnder13 = config.isUnder13,
			isVerified = LocalUser.isVerified,
			hasRobloxSubscription = LocalUser.hasRobloxSubscription,
			countryCode = config.countryCode
		}
	end
	
	local function withWriters(Callback)
		-- upvalues: Signal4 (copy), CreateHostIdentityModule (upval), config5 (copy), userFor (copy), Signal5 (copy), Signal2_3 (copy), t2 (copy)
		local SignalResult = Signal4(false)
		
		if SignalResult.identity ~= nil then
			return Callback(SignalResult.identity)
		end
		local HostIdentityModule = CreateHostIdentityModule(config5, {
			state = SignalResult.state,
			cachedUser = if SignalResult.userId == nil then nil else userFor(SignalResult.userId, Signal5(false).user)
		})
		local Success, Result = pcall(Signal2_3, {
			userId = SignalResult.userId,
			state = SignalResult.state,
			identity = HostIdentityModule
		})
		
		if not Success then
			t2.log({
				level = "Warning",
				tag = "Identity",
				message = `a reader failed on the {SignalResult.state} write: {Result}`
			})
		end
		return Callback(HostIdentityModule)
	end
	
	local Signal6, Signal2_5 = SignalsModule.createSignal((table.freeze({})))
	
	local _ = function()
		-- upvalues: Signal2_5 (copy), Tbl (copy)
		Signal2_5(table.freeze(table.clone(Tbl)))
	end
	
	local function setIdentity(UserId: number, State)
		-- upvalues: Signal4 (copy), SignalsExperimentalModule (upval), Signal2_3 (copy)
		if State == "signedIn" then
			assert(UserId ~= nil and (UserId > 0 and UserId % 1 == 0), "a signedIn identity has a positive integer user id")
		else
			assert(UserId == nil, `a {State} identity has no user id`)
		end
		local SignalResult = Signal4(false)
		
		if SignalResult.identity ~= nil or SignalResult.userId ~= UserId or SignalResult.state ~= State then
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2_3 (upval), UserId (copy), State (copy)
				Signal2_3({ identity = nil, userId = UserId, state = State })
			end)
			
			return
		end
	end
	
	local function userId(p1)
		-- upvalues: Signal4 (copy)
		local SignalResult = Signal4(p1)
		
		return if SignalResult.identity == nil then SignalResult.userId else SignalResult.identity.userId(p1)
	end
	
	local function signInState(p1)
		-- upvalues: Signal4 (copy)
		local SignalResult = Signal4(p1)
		
		return if SignalResult.identity == nil then SignalResult.state else SignalResult.identity.signInState(p1)
	end
	
	local Signal7, Signal2_6 = SignalsModule.createSignal(if LinkingAnswers and LinkingAnswers.policies then LinkingAnswers.policies else {})
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: Signal4 (copy), Signal5 (copy)
		local SignalResult = Signal4(p1)
		local UserId = SignalResult.userId
		local LocalUserResult = nil
		
		if SignalResult.identity == nil then
			if UserId == nil then
				LocalUserResult = nil
			else
				local config = {
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					userId = UserId,
					username = `user{UserId}`,
					displayName = `User{UserId}`
				}
				LocalUserResult = {
					displayName = config.displayName,
					username = config.username,
					isVerified = config.isVerified,
					hasRobloxSubscription = config.hasRobloxSubscription
				}
			end
		else
			LocalUserResult = SignalResult.identity.localUser(p1)
		end
		return if LocalUserResult == nil then nil else SignalResult.identity == nil and Signal5(p1).user or LocalUserResult
	end)
	local At = 0
	local WallTimeMillis = 0
	local List2 = {}
	local Tbl1 = {}
	t2.version = VersionModule
	t2.calls = Calls
	local List3 = {}
	
	function t2.takeReportedErrors()
		-- upvalues: List3 (copy)
		local Copy = table.clone(List3)
		table.clear(List3)
		
		return Copy
	end
	
	ReportedErrorsModule.register(t2.takeReportedErrors)
	local Logs = {}
	t2.recorded = {
		navigations = List1,
		telemetry = Telemetry,
		exposures = Exposures,
		logs = Logs
	}
	
	function t2.log(p1)
		-- upvalues: Logs (copy)
		table.insert(Logs, p1)
	end
	
	t2.set = {
		route = function(p1)
			-- upvalues: Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			table.clear(Tbl)
			
			if p1 ~= nil then
				Tbl[1] = p1
			end
			Signal2_5(table.freeze(table.clone(Tbl)))
			Signal2_1(p1)
		end,
		userId = function(UserId)
			-- upvalues: setIdentity (copy), Signal4 (copy)
			local Unknown = nil
			if UserId == nil then
				local SignalResult = Signal4(false)
				local State = if SignalResult.identity == nil then SignalResult.state else SignalResult.identity.signInState(false)
				Unknown = if State == "unknown" then "unknown" else "signedOut"
			else
				Unknown = "signedIn"
			end
			setIdentity(UserId, Unknown)
		end,
		signInState = function(State)
			-- upvalues: setIdentity (copy), Signal4 (copy)
			local UserId = nil
			if State == "signedIn" then
				local SignalResult = Signal4(false)
				UserId = (if SignalResult.identity == nil then SignalResult.userId else SignalResult.identity.userId(false)) or 1
			else
				UserId = nil
			end
			setIdentity(UserId, State)
		end,
		identity = function(UserId, State)
			-- upvalues: SignalsExperimentalModule (upval), setIdentity (copy), Signal5 (copy), Signal2_4 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: setIdentity (upval), UserId (copy), State (copy), Signal5 (upval), Signal2_4 (upval)
				setIdentity(UserId, State)
				
				if Signal5(false).user ~= nil then
					Signal2_4({ user = nil })
				end
			end)
		end,
		launchSwitch = function(p1)
			-- upvalues: Flag (ref)
			Flag = p1
		end,
		localUser = function(User)
			-- upvalues: Signal2_4 (copy)
			Signal2_4({ user = User })
		end,
		policies = function(p1)
			-- upvalues: Signal2_6 (copy)
			Signal2_6(p1)
		end,
		policyUserId = function(p1, p2)
			-- upvalues: SignalsExperimentalModule (upval), Signal2_6 (copy), Signal2_7 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: p2 (copy), Signal2_6 (upval), Signal2_7 (upval), p1 (copy)
				if p2 ~= nil then
					Signal2_6(p2)
				end
				Signal2_7(p1)
			end)
		end,
		session = function(Key, p1)
			-- upvalues: t (copy)
			t[Key] = p1
		end,
		storageRefusal = function(p1, Enabled, p2)
			-- upvalues: v1 (ref), v2 (ref), Key (ref)
			v1 = p1
			v2 = Enabled == true
			Key = p2
		end,
		onStorageRead = function(p1)
			-- upvalues: Callback (ref)
			Callback = p1
		end,
		storageReadRefusal = function(p1, p2)
			-- upvalues: v3 (ref), Count (ref)
			v3 = p1
			Count = p2 or 0
		end
	}
	t2.storageValues = StorageValues
	t2.storageExpiries = StorageExpiries
	t2.memoryValues = MemoryValues
	t2.clock = {
		now = function()
			-- upvalues: At (ref)
			return At
		end,
		delay = function(p1, Callback)
			-- upvalues: At (ref), List2 (copy)
			local config = { isCancelled = false, at = At + p1, callback = Callback }
			table.insert(List2, config)
			
			return function()
				-- upvalues: config (copy)
				config.isCancelled = true
			end
		end,
		wallTimeMillis = function()
			-- upvalues: WallTimeMillis (ref)
			return WallTimeMillis
		end
	}
	
	function t2.setWallTimeMillis(Value)
		-- upvalues: WallTimeMillis (ref)
		WallTimeMillis = Value
	end
	
	t2.restarts = 0
	
	function t2.advance(p1)
		-- upvalues: At (ref), List2 (copy)
		local NewAt = At + p1
		while true do
			local Index = nil
			for i, value in List2 do
				if not value.isCancelled and value.at <= NewAt and (Index == nil or value.at < List2[Index].at) then
					Index = i
				end
			end
			if Index == nil then break end
			local Removed = table.remove(List2, Index)
			At = Removed.at
			Removed.callback()
		end
		At = NewAt
	end
	
	t2.identity = {
		userId = userId,
		signInState = signInState,
		localUser = Computed,
		completeSignIn = function(p2)
			-- upvalues: withWriters (copy)
			return withWriters(function(p3)
				-- upvalues: p2 (copy)
				return p3.completeSignIn(p2)
			end)
		end,
		signOut = function()
			-- upvalues: withWriters (copy)
			withWriters(function(p2)
				p2.signOut()
				
				return nil
			end)
		end,
		reportSignedOut = function()
			-- upvalues: withWriters (copy)
			withWriters(function(p2)
				p2.reportSignedOut()
				
				return nil
			end)
		end,
		takeLaunchSwitch = function()
			-- upvalues: config5 (copy)
			return config5.takeSwitch()
		end
	}
	
	local _ = function(Method, Route, RouteParameters)
		-- upvalues: record (copy), List1 (copy)
		record("navigation", Method, Route, RouteParameters)
		table.insert(List1, {
			method = Method,
			route = Route,
			routeParameters = RouteParameters
		})
	end
	
	local Count1 = 0
	t2.navigation = {
		navigate = function(Route, RouteParameters)
			-- upvalues: record (copy), List1 (copy), Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			record("navigation", "navigate", Route, RouteParameters)
			table.insert(List1, {
				method = "navigate",
				route = Route,
				routeParameters = RouteParameters
			})
			table.insert(Tbl, Route)
			Signal2_5(table.freeze(table.clone(Tbl)))
			Signal2_1(Route)
		end,
		navigateRoute = function(p2, RouteParameters, p3)
			-- upvalues: record (copy), List1 (copy), Count1 (ref), Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			local Route = p2.route
			record("navigation", "navigate", Route, RouteParameters)
			table.insert(List1, {
				method = "navigate",
				route = Route,
				routeParameters = RouteParameters
			})
			Count1 += 1
			p2.attach(p3)(`{p2.route}-{Count1}`)
			table.insert(Tbl, p2.route)
			Signal2_5(table.freeze(table.clone(Tbl)))
			Signal2_1(p2.route)
		end,
		replace = function(Route, RouteParameters)
			-- upvalues: record (copy), List1 (copy), Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			record("navigation", "replace", Route, RouteParameters)
			table.insert(List1, {
				method = "replace",
				route = Route,
				routeParameters = RouteParameters
			})
			
			if #Tbl > 0 then
				Tbl[#Tbl] = Route
			else
				table.insert(Tbl, Route)
			end
			Signal2_5(table.freeze(table.clone(Tbl)))
			Signal2_1(Route)
		end,
		goBack = function()
			-- upvalues: record (copy), Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			record("navigation", "goBack")
			
			if #Tbl > 1 then
				table.remove(Tbl)
				Signal2_5(table.freeze(table.clone(Tbl)))
				Signal2_1(Tbl[#Tbl])
			end
		end,
		dismiss = function(p2): boolean
			-- upvalues: record (copy)
			record("navigation", "dismiss", p2)
			
			return false
		end,
		resetTo = function(Route, RouteParameters)
			-- upvalues: record (copy), List1 (copy), Tbl (copy), Signal2_5 (copy), Signal2_1 (copy)
			record("navigation", "resetTo", Route, RouteParameters)
			table.insert(List1, {
				method = "resetTo",
				route = Route,
				routeParameters = RouteParameters
			})
			table.clear(Tbl)
			table.insert(Tbl, Route)
			Signal2_5(table.freeze(table.clone(Tbl)))
			Signal2_1(Route)
		end,
		currentRoute = Signal1,
		analyticsRouteNames = Signal6,
		isOnScreen = function(Key)
			-- upvalues: t1 (copy), SignalsModule (upval), Signal1 (copy)
			local Entry = t1[Key]
			
			if Entry then
				return Entry
			else
				local Computed = SignalsModule.createComputed(function(p2): boolean
					-- upvalues: Signal1 (upval), Key (copy)
					return Signal1(p2) == Key
				end)
				t1[Key] = Computed
				
				return Computed
			end
		end
	}
	local v4 = "hide"
	
	local function OnHide(Value)
		-- upvalues: config3 (copy), v4 (copy)
		table.insert(config3[v4], Value)
		
		return function()
			-- upvalues: config3 (upval), v4 (upval), Value (copy)
			local FoundIndex: number? = table.find(config3[v4], Value)
			
			if FoundIndex then
				table.remove(config3[v4], FoundIndex)
			end
		end
	end
	
	local v5 = "experienceJoin"
	
	local function OnExperienceJoin(Value)
		-- upvalues: config4 (copy), v5 (copy)
		table.insert(config4[v5], Value)
		
		return function()
			-- upvalues: config4 (upval), v5 (upval), Value (copy)
			local FoundIndex: number? = table.find(config4[v5], Value)
			
			if FoundIndex then
				table.remove(config4[v5], FoundIndex)
			end
		end
	end
	
	local v6 = "experienceLeave"
	t2.lifecycle = {
		markReadyToRender = function()
			-- upvalues: record (copy)
			record("lifecycle", "markReadyToRender")
		end,
		markPageLoaded = function(p2)
			-- upvalues: record (copy)
			record("lifecycle", "markPageLoaded", p2)
		end,
		markInteractive = function()
			-- upvalues: record (copy)
			record("lifecycle", "markInteractive")
		end,
		onHide = OnHide,
		isAppVisible = Signal3,
		isInExperience = Signal,
		onExperienceJoin = OnExperienceJoin,
		onExperienceLeave = function(Value)
			-- upvalues: config4 (copy), v6 (copy)
			table.insert(config4[v6], Value)
			
			return function()
				-- upvalues: config4 (upval), v6 (upval), Value (copy)
				local FoundIndex: number? = table.find(config4[v6], Value)
				
				if FoundIndex then
					table.remove(config4[v6], FoundIndex)
				end
			end
		end,
		restartApp = function()
			-- upvalues: record (copy), t2 (copy)
			record("lifecycle", "restartApp")
			t2.restarts += 1
		end,
		onScriptError = function(Key)
			-- upvalues: Tbl1 (copy)
			Tbl1[Key] = true
			
			return function()
				-- upvalues: Tbl1 (upval), Key (copy)
				Tbl1[Key] = nil
			end
		end
	}
	local config6 = { level1 = {} }
	t2.session = {
		setSession = function(p2, Key, p3)
			-- upvalues: record (copy), config6 (copy)
			record("session", "setSession", p2, Key, p3)
			config6[Key] = {}
		end,
		replaceSession = function(Key, p2)
			-- upvalues: record (copy), config6 (copy)
			record("session", "replaceSession", Key, p2)
			config6[Key] = {}
		end,
		removeSession = function(Key)
			-- upvalues: record (copy), config6 (copy)
			record("session", "removeSession", Key)
			config6[Key] = nil
		end,
		removeSessionsWithMetadataKey = function(p2)
			-- upvalues: record (copy), config6 (copy)
			record("session", "removeSessionsWithMetadataKey", p2)
			
			for i, value in config6 do
				if value[p2] ~= nil then
					config6[i] = nil
				end
			end
		end,
		setMetadata = function(p3, Key, p4)
			-- upvalues: record (copy), config6 (copy)
			record("session", "setMetadata", p3, Key, p4)
			local Entry = config6[p3]
			
			if Entry ~= nil then
				Entry[Key] = p4
			end
		end,
		sessionExists = function(p3): boolean
			-- upvalues: config6 (copy)
			return config6[p3] ~= nil
		end,
		getSession = function(p3)
			-- upvalues: t (copy)
			return t[p3]
		end,
		getMetadata = function(p3, p4)
			-- upvalues: config6 (copy)
			local Entry = config6[p3]
			
			return if Entry == nil then nil else Entry[p4]
		end
	}
	t2.storage = {
		get = function(Key)
			-- upvalues: Callback (ref), v3 (ref), Count (ref), StorageExpiries (copy), WallTimeMillis (ref), StorageValues (copy)
			if Callback ~= nil then
				Callback(Key)
			end
			if v3 ~= nil then
				if Count <= 0 then
					error(v3, 0)
				end
				Count -= 1
			end
			local StorageExpiry = StorageExpiries[Key]
			
			if StorageExpiry ~= nil and StorageExpiry <= WallTimeMillis then
				StorageValues[Key] = nil
				StorageExpiries[Key] = nil
			end
			return StorageValues[Key]
		end,
		set = function(Key1, p3, p4)
			-- upvalues: record (copy), v1 (ref), Key (ref), StorageValues (copy), StorageExpiries (copy)
			record("storage", "set", Key1, p3, p4)
			
			if v1 ~= nil and (Key == nil or Key == Key1) then
				error(v1, 0)
			end
			StorageValues[Key1] = p3
			StorageExpiries[Key1] = if p4 then p4.expiresAtMillis else nil
		end,
		remove = function(Key1)
			-- upvalues: record (copy), v1 (ref), Key (ref), v2 (ref), StorageValues (copy), StorageExpiries (copy)
			record("storage", "remove", Key1)
			
			if v1 ~= nil and (Key == nil or Key == Key1) and not v2 then
				error(v1, 0)
			end
			StorageValues[Key1] = nil
			StorageExpiries[Key1] = nil
		end,
		memoryGet = function(p3)
			-- upvalues: MemoryValues (copy)
			return MemoryValues[p3]
		end,
		memorySet = function(Key, p3)
			-- upvalues: MemoryValues (copy)
			MemoryValues[Key] = p3
		end
	}
	local Copy = if LinkingAnswers and LinkingAnswers.prefetchSessionIds then table.clone(LinkingAnswers.prefetchSessionIds) else {}
	t2.prefetch = {
		popPendingSessionId = function(Key)
			-- upvalues: record (copy), Copy (copy)
			record("prefetch", "popPendingSessionId", Key)
			Copy[Key] = nil
			
			return Copy[Key]
		end,
		writeDescriptor = function(p3, p4)
			-- upvalues: record (copy)
			record("prefetch", "writeDescriptor", p3, p4)
		end
	}
	
	local function recordTelemetry(Text: string, Config, Data, Value)
		-- upvalues: record (copy), CreateResult (ref), TelemetrySinkCheckModule (upval), Parent (upval), List3 (copy), t2 (copy), Telemetry (copy)
		record("analytics", `log{string.sub(Text, 4)}`, Config, Data, Value)
		
		if CreateResult == nil then
			CreateResult = TelemetrySinkCheckModule.create(TelemetrySinkCheckModule.declarations(Parent), function(p3)
				-- upvalues: List3 (upval)
				table.insert(List3, p3)
			end, true, function(p3)
				-- upvalues: t2 (upval)
				local Flag = t2.flags[p3]
				
				return if typeof(Flag) == "string" then Flag else nil
			end)
		end
		CreateResult.sent(Text, Config, Data)
		table.insert(Telemetry, {
			method = Text,
			config = Config,
			data = Data,
			value = Value
		})
	end
	
	t2.analytics = {
		logEvent = function(p3, p4)
			-- upvalues: recordTelemetry (copy)
			recordTelemetry("LogEvent", p3, p4, nil)
		end,
		logCounter = function(p3, p4, p5)
			-- upvalues: recordTelemetry (copy)
			recordTelemetry("LogCounter", p3, p4, p5)
		end,
		logStat = function(p3, p4, p5)
			-- upvalues: recordTelemetry (copy)
			recordTelemetry("LogStat", p3, p4, p5)
		end,
		reportError = function(p3, p4)
			-- upvalues: record (copy), List3 (copy)
			record("analytics", "reportError", p3, p4)
			table.insert(List3, (tostring(p3)))
		end
	}
	local List4 = {}
	local t3 = {}
	t2.content = {
		watchAssetFetchFailure = function(Uri, Callback: (any) -> ())
			-- upvalues: record (copy), t3 (copy), List4 (copy)
			record("content", "watchAssetFetchFailure", Uri)
			local config = { uri = Uri, onFailure = Callback }
			local Entry = t3[Uri]
			
			if Entry == nil then
				table.insert(List4, config)
				
				return function()
					-- upvalues: List4 (upval), config (copy)
					local FoundIndex: number? = table.find(List4, config)
					
					if FoundIndex ~= nil then
						table.remove(List4, FoundIndex)
					end
				end
			else
				Callback(Entry)
				
				return function() end
			end
		end
	}
	
	function t2.failAssetFetch(Key, p3)
		-- upvalues: t3 (copy), List4 (copy)
		t3[Key] = p3
		
		for _, value in table.clone(List4) do
			local FoundIndex: number? = table.find(List4, value)
			
			if value.uri == Key and FoundIndex ~= nil then
				table.remove(List4, FoundIndex)
				value.onFailure(p3)
			end
		end
	end
	
	function t2.assetWatchCount(): number
		-- upvalues: List4 (copy)
		return #List4
	end
	
	t2.device = {
		systemInfo = if LinkingAnswers and LinkingAnswers.systemInfo then LinkingAnswers.systemInfo else function()
			return {
				platform = "test",
				locale = "en-us",
				manufacturer = "TestMaker",
				deviceName = "TestDevice",
				maxMemory = "8192",
				availRAM = "4096"
			}
		end,
		defaultsToGridPageLayout = function(): boolean
			-- upvalues: LinkingAnswers (copy)
			return LinkingAnswers ~= nil and LinkingAnswers.defaultsToGridPageLayout == true
		end
	}
	t2.flags = table.freeze(table.clone(if LinkingAnswers and LinkingAnswers.flags then LinkingAnswers.flags else ApplyAllOnModule(DefaultFlagsModule.defaultFlags())))
	t2.experiments = {
		variant = function(p4, p5)
			-- upvalues: record (copy), LinkingAnswers (copy)
			record("experiments", "variant", p4, p5)
			local Variant = if LinkingAnswers and LinkingAnswers.variants then LinkingAnswers.variants[p4] else nil
			
			return if Variant then Variant[p5] else nil
		end,
		logExposure = function(Layer, Kind)
			-- upvalues: record (copy), Exposures (copy)
			record("experiments", "logExposure", Layer, Kind)
			table.insert(Exposures, { layer = Layer, kind = Kind })
		end,
		policy = function(p4, p5)
			-- upvalues: record (copy), Signal7 (copy)
			record("experiments", "policy", p4)
			
			return Signal7(p5)[p4]
		end,
		policyUserId = function(p4)
			-- upvalues: Signal8 (copy)
			return Signal8(p4)
		end
	}
	local v7 = nil
	
	function t2.showSnackbar(p4)
		-- upvalues: record (copy), v7 (ref)
		record("transients", "showSnackbar", p4)
		
		if v7 then
			v7.showSnackbar(p4)
		end
	end
	
	function t2.showDialog(p4)
		-- upvalues: record (copy), v7 (ref)
		record("transients", "showDialog", p4)
		local ShowDialogResult = if v7 then v7.showDialog(p4) else function() end
		
		return function()
			-- upvalues: record (upval), ShowDialogResult (copy)
			record("transients", "closeDialog")
			ShowDialogResult()
		end
	end
	
	function t2.showSheet(p4, p5, p6)
		-- upvalues: record (copy), v7 (ref)
		record("transients", "showSheet", p4, p5, p6)
		local ShowSheetResult = if v7 then v7.showSheet(p4, p5, p6) else function() end
		
		return function()
			-- upvalues: record (upval), ShowSheetResult (copy)
			record("transients", "closeSheet")
			ShowSheetResult()
		end
	end
	
	function t2.showDialogRoute(p4, p5, p6, p7)
		-- upvalues: record (copy), v7 (ref)
		record("transients", "showDialog", p4, p5, p6, p7)
		local ShowDialogRouteResult = if v7 then v7.showDialogRoute(p4, p5, p6, p7) else function() end
		
		return function()
			-- upvalues: record (upval), ShowDialogRouteResult (copy)
			record("transients", "closeDialog")
			ShowDialogRouteResult()
		end
	end
	
	function t2.showSheetRoute(p4, p5, p6, p7)
		-- upvalues: record (copy), v7 (ref)
		record("transients", "showSheet", p4, p5, p6, p7)
		local ShowSheetRouteResult = if v7 then v7.showSheetRoute(p4, p5, p6, p7) else function() end
		
		return function()
			-- upvalues: record (upval), ShowSheetRouteResult (copy)
			record("transients", "closeSheet")
			ShowSheetRouteResult()
		end
	end
	
	local LinkingAnswers1 = {
		registeredUrls = {},
		registeredFailure = if LinkingAnswers then LinkingAnswers.registeredFailure else nil,
		routeUrlResult = if LinkingAnswers and LinkingAnswers.routeUrlResult then LinkingAnswers.routeUrlResult else { status = "sent", intent = "seeded" },
		browserOpenResult = if LinkingAnswers and LinkingAnswers.browserOpenResult then LinkingAnswers.browserOpenResult else "opened"
	}
	
	if LinkingAnswers and LinkingAnswers.registeredUrls then
		for _, registeredUrl in LinkingAnswers.registeredUrls do
			LinkingAnswers1.registeredUrls[registeredUrl] = true
		end
	end
	t2.linkingAnswers = LinkingAnswers1
	t2.linking = {
		isRegistered = function(p4)
			-- upvalues: record (copy), LinkingAnswers1 (copy)
			record("linking", "isRegistered", p4)
			local RegisteredFailure = LinkingAnswers1.registeredFailure
			
			return if RegisteredFailure == nil then {
				status = "checked",
				registered = LinkingAnswers1.registeredUrls[p4] == true
			} else { status = "failed", detail = RegisteredFailure }
		end,
		routeUrl = function(p4)
			-- upvalues: record (copy), LinkingAnswers1 (copy)
			record("linking", "routeUrl", p4)
			
			return LinkingAnswers1.routeUrlResult
		end,
		openInBrowser = function(p4)
			-- upvalues: record (copy), LinkingAnswers1 (copy)
			record("linking", "openInBrowser", p4)
			
			return LinkingAnswers1.browserOpenResult
		end
	}
	local List5 = {}
	local t4 = {}
	local Count2 = 0
	local config7 = { isOpen = false }
	local Callback1 = nil
	
	local function finishWebView(Value, p4)
		-- upvalues: config7 (ref), t2 (copy), List5 (copy), CallGuardedModule (upval), Callback1 (ref)
		if Value.state == "closed" then return end
		if Value.state == "open" and p4 then
			config7 = {
				isOpen = false,
				url = config7.url,
				openedAt = config7.openedAt,
				closedAt = if config7.isOpen or config7.closedAt == nil then t2.clock.now() else config7.closedAt
			}
		end
		Value.state = "closed"
		table.remove(List5, table.find(List5, Value))
		
		if p4 and Value.request.onClosed then
			CallGuardedModule(t2.analytics.reportError, "FakeHost.webView", Value.request.onClosed)
		end
		Callback1()
	end
	
	Callback1 = function()
		-- upvalues: List5 (copy), config7 (ref), t2 (copy)
		local Entry = List5[1]
		
		if Entry ~= nil and Entry.state == "waiting" then
			Entry.state = "open"
			config7 = {
				isOpen = true,
				url = Entry.request.url,
				openedAt = if config7.isOpen and config7.openedAt ~= nil then config7.openedAt else t2.clock.now(),
				closedAt = config7.closedAt
			}
		end
	end
	
	t2.webView = {
		open = function(Request)
			-- upvalues: record (copy), List5 (copy), Callback1 (ref), finishWebView (copy)
			record("webView", "open", Request.url)
			local config = {
				state = "waiting",
				request = Request,
				isVisible = Request.isVisible ~= false
			}
			table.insert(List5, config)
			Callback1()
			
			return {
				setVisible = function(IsVisible)
					-- upvalues: record (upval), Request (copy), config (copy)
					record("webView", "setVisible", Request.url, IsVisible)
					config.isVisible = IsVisible
				end,
				close = function()
					-- upvalues: record (upval), Request (copy), finishWebView (upval), config (copy)
					record("webView", "close", Request.url)
					finishWebView(config, false)
				end,
				state = function()
					-- upvalues: config (copy)
					return config.state
				end
			}
		end,
		onAnyMessage = function(p4)
			-- upvalues: Count2 (ref), t4 (copy)
			Count2 += 1
			local Count: number = Count2
			t4[Count] = p4
			
			return function()
				-- upvalues: t4 (upval), Count (copy)
				t4[Count] = nil
			end
		end,
		status = function()
			-- upvalues: config7 (ref)
			return config7
		end
	}
	
	function t2.openWebViewUrls()
		-- upvalues: List5 (copy)
		local List = {}
		
		for _, value in List5 do
			table.insert(List, value.request.url)
		end
		return List
	end
	
	function t2.simulateWindowClosed()
		-- upvalues: List5 (copy), record (copy), finishWebView (copy)
		local Entry = List5[1]
		
		if Entry ~= nil and Entry.state == "open" then
			record("webView", "closeWindow", Entry.request.url)
			finishWebView(Entry, true)
		end
	end
	
	function t2.simulateMessage(p4)
		-- upvalues: List5 (copy), CallGuardedModule (upval), t2 (copy), t4 (copy)
		local Entry = List5[1]
		
		if Entry ~= nil and Entry.state == "open" and Entry.request.onMessage then
			CallGuardedModule(t2.analytics.reportError, "FakeHost.webView", Entry.request.onMessage, p4)
		end
		for _, value in t4 do
			CallGuardedModule(t2.analytics.reportError, "FakeHost.webView", value, p4)
		end
	end
	
	function t2.launchExperience(p5, p6)
		-- upvalues: record (copy)
		record("launch", "launchExperience", p5, p6)
	end
	
	t2.transport = {
		request = function(p5, Callback: (any) -> ())
			-- upvalues: record (copy), v31 (ref), v32 (ref), List (ref)
			record("transport", "request", p5)
			local v8 = v31(p5)
			local v9 = v32(p5)
			local OnMessageFunction: (any) -> () = p5.onMessage
			
			if v9 and OnMessageFunction then
				for _, value in v9 do
					OnMessageFunction(value)
				end
			end
			if List then
				table.insert(List, function()
					-- upvalues: Callback (copy), v8 (copy)
					Callback(v8)
				end)
			else
				Callback(v8)
			end
			return function() end
		end
	}
	t2.getTheme = if LinkingAnswers and LinkingAnswers.getTheme then LinkingAnswers.getTheme else SignalsModule.createSignal(config2)
	local v10 = nil
	
	function t2.getDisplayStore()
		-- upvalues: v10 (ref), CreateDisplayStore (copy)
		if v10 == nil then
			if CreateDisplayStore == nil then
				error("fake host has no display store: use HostDev.createFakeHost({ createDisplayStore = AdaptivityDev.createTestDisplayStore })", 2)
			end
			v10 = CreateDisplayStore()
		end
		return v10
	end
	
	function t2.loadTable(p6)
		-- upvalues: LocaleTables (copy)
		return LocaleTables[p6]
	end
	
	if CreateTransientRequests then
		v7 = CreateTransientRequests(t2)
	end
	function t2.hold()
		-- upvalues: List (ref)
		local t = {}
		List = t
		
		return function()
			-- upvalues: List (upval), t (copy)
			if List == t then
				List = nil
			end
			for _, value in t do
				value()
			end
		end
	end
	
	function t2.respond(p6)
		-- upvalues: v31 (ref)
		v31 = p6
	end
	
	function t2.respondChunks(p6)
		-- upvalues: v32 (ref)
		v32 = p6
	end
	
	function t2.emit(p6, p7)
		-- upvalues: config3 (copy), CallGuardedModule (upval), t2 (copy), config4 (copy), Signal2 (copy)
		local CloneFunction = table.clone
		local Entry = config3[p6] or {}
		for _, value in CloneFunction(Entry) do
			CallGuardedModule(t2.analytics.reportError, "FakeHost.emit", value)
		end
		local CloneFunction1 = table.clone
		local Entry1 = config4[p6] or {}
		for _, value1 in CloneFunction1(Entry1) do
			CallGuardedModule(t2.analytics.reportError, "FakeHost.emit", value1, p7 or 1818)
		end
		if p6 == "experienceJoin" then
			Signal2(true)
			
			return
		end
		if p6 == "experienceLeave" then
			Signal2(false)
		end
	end
	
	function t2.hide()
		-- upvalues: Signal3 (copy), t2 (copy), Signal2_2 (copy)
		if Signal3(false) then
			t2.emit("hide")
			Signal2_2(false)
			
			return
		end
	end
	
	function t2.show()
		-- upvalues: Signal2_2 (copy)
		Signal2_2(true)
	end
	
	function t2.fire(p8, p9)
		-- upvalues: Tbl1 (copy)
		for i in table.clone(Tbl1) do
			i(p8, p9)
		end
	end
	
	return t2
end