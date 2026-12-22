local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SetAccountThemeModule = require(script.Parent.setAccountTheme)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function _()
	return require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
end

DescribeFunction("setAccountTheme", function()
	-- upvalues: ItFunction (copy), Callback (copy), SetAccountThemeModule (copy), ExpectFunction (copy), Parent (copy), Jest (copy)
	ItFunction("shows the key at once, is Pending until the server answers, then Idle", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, `{p1.method} {p1.url}`)
			
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		SetAccountThemeModule("Classic")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Pending")
		ExpectFunction(#List).toBe(1)
		HoldResult()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Idle")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
	end)
	ItFunction("ignores a write while one is Pending", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		local Count = 0
		CallbackResult.respond(function(_)
			-- upvalues: Count (ref)
			Count += 1
			
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		SetAccountThemeModule("Classic")
		SetAccountThemeModule("Halloween2026")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		ExpectFunction(Count).toBe(1)
		HoldResult()
	end)
	ItFunction("restores the previous key and sets Error when the write fails", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAccountKey("Classic")
		CallbackResult.respond(function(_)
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		SetAccountThemeModule("Halloween2026")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Classic")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Error")
		CallbackResult.respond(function(_)
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		SetAccountThemeModule("Default")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Default")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Idle")
	end)
	ItFunction("logs the failure's response code and message, not a table address", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		SetAccountThemeModule("Halloween2026")
		local List = {}
		
		for _, log in CallbackResult.recorded.logs do
			if log.level == "Warning" and log.tag == "AppThemeKeys" then
				table.insert(List, log)
			end
		end
		ExpectFunction(#List).toBe(1)
		local Context = List[1].context
		ExpectFunction(Context.responseCode).toBe(500)
		ExpectFunction(Context.error).toBeNil()
	end)
	ItFunction("logs the error text when the write fails with something that is not a request failure", function()
		-- upvalues: Callback (upval), Parent (upval), Jest (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		Jest.spyOn(require(Parent.UserSettings.Generated.StateStores.UserSettingsStateStore).get(), "setAccountTheme").mockImplementation(function()
			error("store write bug", 0)
		end)
		SetAccountThemeModule("Halloween2026")
		Jest.restoreAllMocks()
		local List = {}
		
		for _, log in CallbackResult.recorded.logs do
			if log.level == "Warning" and log.tag == "AppThemeKeys" then
				table.insert(List, log)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].context.error).toContain("store write bug")
	end)
	ItFunction("records the user who started the write beside Pending, and clears it when the write ends", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(7)
		CallbackResult.respond(function(_)
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		SetAccountThemeModule("Classic")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriterUserId(false)).toBe(7)
		HoldResult()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriterUserId(false)).toBeNil()
	end)
	ItFunction("leaves a newer synced theme in place when its own write fails", function()
		-- upvalues: Callback (upval), SetAccountThemeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		CallbackResult.set.userId(1)
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAccountKey("Classic")
		CallbackResult.respond(function(_)
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		SetAccountThemeModule("Halloween2026")
		require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().setAccountKey("Bee")
		HoldResult()
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getWriteStatus(false)).toBe("Error")
		ExpectFunction(require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getAccountKey(false)).toBe("Bee")
	end)
end)