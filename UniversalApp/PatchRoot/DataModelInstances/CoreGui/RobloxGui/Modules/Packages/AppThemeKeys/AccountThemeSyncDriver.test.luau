local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local SetAccountThemeModule = require(script.Parent.setAccountTheme)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
local SystemLight = SignalsModule.createSignal("systemLight")
Jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: SystemLight (copy), Tbl (copy)
	local config = {
		isAvailable = function(): boolean
			return true
		end,
		systemTheme = SystemLight,
		setTheme = function(p1): boolean
			-- upvalues: Tbl (upval)
			table.insert(Tbl, p1)
			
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
local GetServiceFunction = game.GetService
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _()
	require(script.Parent.Generated.StateStores.AccountThemeSyncStateStore).get()
end

local Callback = FakeRuntimeHostsModule(AfterEach)

local _ = function()
	return require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
end

local function startedHost(Policies, p1)
	-- upvalues: Callback (copy), EncodeJsonModule (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Tbl (copy)
	local CallbackResult = Callback({ policies = Policies })
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), EncodeJsonModule (upval), p1 (copy)
		Count += 1
		
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({ accountTheme = p1.value }),
			headers = {}
		}
	end)
	v1 = CreateFakeNotificationServiceModule()
	table.clear(Tbl)
	require(script.Parent.Generated.StateStores.AccountThemeSyncStateStore).get()
	CallbackResult.advance(0)
	
	return CallbackResult, function()
		-- upvalues: Count (ref)
		return Count
	end
end

DescribeFunction("AccountThemeSync", function()
	-- upvalues: ItFunction (copy), startedHost (copy), ExpectFunction (copy), SignalsExperimentalModule (copy), v1 (ref), EncodeJsonModule (copy), Tbl (copy), SignalsModule (copy), SetAccountThemeModule (copy), Callback (copy), CreateFakeNotificationServiceModule (copy)
	ItFunction("fetches the account theme for an Enabled user and sets the key", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval)
		local _, StartedHostResult2 = startedHost({ AppThemesAccess = "Enabled" }, { value = "Classic" })
		ExpectFunction(StartedHostResult2()).toBe(1)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
	end)
	ItFunction("sends nothing and holds no key for a user whose access is not Enabled", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval)
		local _, StartedHostResult2 = startedHost({ AppThemesAccess = "Eligible" }, { value = "Classic" })
		ExpectFunction(StartedHostResult2()).toBe(0)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBeNil()
	end)
	ItFunction("clears the key when the user signs out", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval)
		local StartedHostResult = startedHost({ AppThemesAccess = "Enabled" }, { value = "Classic" })
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		StartedHostResult.set.userId(nil)
		StartedHostResult.advance(0)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBeNil()
	end)
	ItFunction("fetches the next user's theme on a direct account switch, not the previous user's cached one", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval)
		local config = { value = "Classic" }
		local StartedHostResult, StartedHostResult2 = startedHost({ AppThemesAccess = "Enabled" }, config)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		config.value = "Bee"
		StartedHostResult.set.userId(2)
		StartedHostResult.advance(0)
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(2)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Bee")
	end)
	ItFunction("fetches the next user's theme on a direct switch from a user without Enabled access", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval), SignalsExperimentalModule (upval)
		local StartedHostResult, StartedHostResult2 = startedHost({ AppThemesAccess = "Eligible" }, { value = "Bee" })
		ExpectFunction(StartedHostResult2()).toBe(0)
		local HoldResult: () -> () = StartedHostResult.hold()
		SignalsExperimentalModule.batch(function()
			-- upvalues: StartedHostResult (copy)
			StartedHostResult.set.localUser({
				displayName = "User2",
				username = "user2",
				isVerified = false,
				hasRobloxSubscription = true
			})
			StartedHostResult.set.userId(2)
		end)
		StartedHostResult.advance(0)
		StartedHostResult.advance(0)
		HoldResult()
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(1)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Bee")
	end)
	ItFunction("resets the key when the server holds no theme", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval), v1 (upval), EncodeJsonModule (upval)
		local config = { value = "Classic" }
		local StartedHostResult, StartedHostResult2 = startedHost({ AppThemesAccess = "Enabled" }, config)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		config.value = nil
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AccountTheme" } }), "")
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(2)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBeNil()
	end)
	ItFunction("asks for Dark when a synced theme becomes Halloween2026, not when it stays", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval), Tbl (upval), v1 (upval), EncodeJsonModule (upval)
		local StartedHostResult = startedHost({ AppThemesAccess = "Enabled" }, { value = "Halloween2026" })
		ExpectFunction(Tbl).toContain("dark")
		table.clear(Tbl)
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AccountTheme" } }), "")
		StartedHostResult.advance(0)
		ExpectFunction(Tbl).never.toContain("dark")
	end)
	ItFunction("refetches on an AccountTheme event, a resume and a missed-events resync, not on other settings or a reconnect", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval), v1 (upval), EncodeJsonModule (upval)
		local StartedHostResult, StartedHostResult2 = startedHost({ AppThemesAccess = "Enabled" }, { value = "Classic" })
		ExpectFunction(StartedHostResult2()).toBe(1)
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AdConsent" } }), "")
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(1)
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AccountTheme" } }), "")
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(2)
		StartedHostResult.hide()
		StartedHostResult.show()
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(3)
		v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
		v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(3)
	end)
	ItFunction("keeps a theme the user is saving over an older answer that lands while the write is pending", function()
		-- upvalues: startedHost (upval), SignalsModule (upval), v1 (upval), EncodeJsonModule (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local config = { value = "Classic" }
		local StartedHostResult = startedHost({ AppThemesAccess = "Enabled" }, config)
		local AccountKeys = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: AccountKeys (copy)
			table.insert(AccountKeys, require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(p1) or "none")
		end)
		local HoldResult: () -> () = StartedHostResult.hold()
		config.value = "Default"
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AccountTheme" } }), "")
		StartedHostResult.advance(0)
		SetAccountThemeModule("Bee")
		config.value = "Bee"
		HoldResult()
		StartedHostResult.advance(0)
		ExpectFunction(AccountKeys).never.toContain("Default")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Bee")
		Effect()
	end)
	ItFunction("does not make the next user wait for the previous user's pending write", function()
		-- upvalues: startedHost (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local config = { value = "Classic" }
		local StartedHostResult = startedHost({ AppThemesAccess = "Enabled" }, config)
		local HoldResult: () -> () = StartedHostResult.hold()
		SetAccountThemeModule("Bee")
		StartedHostResult.hold()()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Pending")
		config.value = "Dark"
		StartedHostResult.set.userId(2)
		StartedHostResult.advance(0)
		StartedHostResult.advance(0)
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Dark")
		HoldResult()
	end)
	ItFunction("asks again when the write ends, whichever of the writer and the status the keys clear first", function()
		-- upvalues: startedHost (upval), ExpectFunction (upval)
		local StartedHostResult, StartedHostResult2 = startedHost({ AppThemesAccess = "Enabled" }, { value = "Classic" })
		ExpectFunction(StartedHostResult2()).toBe(1)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setWriterUserId(1)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setWriteStatus("Pending")
		StartedHostResult.advance(0)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setWriterUserId(nil)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setWriteStatus("Idle")
		StartedHostResult.advance(0)
		ExpectFunction(StartedHostResult2()).toBe(2)
	end)
	ItFunction("keeps a saved theme over an older fetch that lands after the write has ended", function()
		-- upvalues: Callback (upval), v1 (upval), CreateFakeNotificationServiceModule (upval), EncodeJsonModule (upval), SignalsModule (upval), ExpectFunction (upval), SetAccountThemeModule (upval)
		local CallbackResult = Callback({ policies = { AppThemesAccess = "Enabled" } })
		CallbackResult.set.userId(1)
		local List = {}
		
		function CallbackResult.transport.request(p1, Complete)
			-- upvalues: List (copy)
			table.insert(List, { method = p1.method, complete = Complete })
			
			return function() end
		end
		
		v1 = CreateFakeNotificationServiceModule()
		require(script.Parent.Generated.StateStores.AccountThemeSyncStateStore).get()
		CallbackResult.advance(0)
		
		local function answer(p1, p2)
			-- upvalues: EncodeJsonModule (upval), CallbackResult (copy)
			p1.complete({
				ok = true,
				status = 200,
				body = EncodeJsonModule(p2),
				headers = {}
			})
			task.wait()
			CallbackResult.advance(0)
		end
		
		answer(List[1], { accountTheme = "Classic" })
		local AccountKeys = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: AccountKeys (copy)
			table.insert(AccountKeys, require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(p1) or "none")
		end)
		v1.fire("UserSettingsChanged", EncodeJsonModule({ SettingsChanged = { "AccountTheme" } }), "")
		CallbackResult.advance(0)
		local Entry = List[2]
		ExpectFunction(Entry.method).toBe("GET")
		SetAccountThemeModule("Bee")
		local Entry1 = List[3]
		ExpectFunction(Entry1.method).toBe("POST")
		answer(Entry1, {})
		ExpectFunction(#List).toBe(4)
		ExpectFunction(List[4].method).toBe("GET")
		answer(Entry, { accountTheme = "Default" })
		ExpectFunction(AccountKeys).never.toContain("Default")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Bee")
		Effect()
	end)
	ItFunction("never gives the next user the previous user's theme on a direct account switch", function()
		-- upvalues: startedHost (upval), SignalsModule (upval), ExpectFunction (upval)
		local StartedHostResult = startedHost({ AppThemesAccess = "Enabled" }, { value = "Classic" })
		local AccountKeys = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: AccountKeys (copy)
			table.insert(AccountKeys, require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(p1) or "none")
		end)
		local HoldResult: () -> () = StartedHostResult.hold()
		StartedHostResult.set.userId(2)
		StartedHostResult.advance(0)
		StartedHostResult.advance(0)
		ExpectFunction(AccountKeys[#AccountKeys]).toBe("none")
		HoldResult()
		Effect()
	end)
	ItFunction("drops a response for a user who has since left", function()
		-- upvalues: Callback (upval), v1 (upval), CreateFakeNotificationServiceModule (upval), ExpectFunction (upval), EncodeJsonModule (upval)
		local CallbackResult = Callback({ policies = { AppThemesAccess = "Enabled" } })
		CallbackResult.set.userId(1)
		local List = {}
		
		function CallbackResult.transport:request(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
		
		v1 = CreateFakeNotificationServiceModule()
		require(script.Parent.Generated.StateStores.AccountThemeSyncStateStore).get()
		CallbackResult.advance(0)
		ExpectFunction(#List).toBe(1)
		CallbackResult.set.userId(nil)
		CallbackResult.advance(0)
		List[1]({
			ok = true,
			status = 200,
			body = EncodeJsonModule({ accountTheme = "Classic" }),
			headers = {}
		})
		task.wait()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBeNil()
	end)
end)