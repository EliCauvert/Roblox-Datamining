local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local JestGlobalsModule = require(RobloxAppHost.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateAppStorageIdentityEngineModule = require(RobloxAppHost.createAppStorageIdentityEngine)
local config = {
	userId = 7,
	username = "seven",
	displayName = "Seven",
	membershipType = 2,
	isUnder13 = false,
	isVerified = true,
	hasRobloxSubscription = true,
	countryCode = "US"
}
local config1 = {
	DID_LOG_IN = 28,
	DID_LOG_OUT = 24,
	DID_SWITCH_ACCOUNT = 42
}

local function setup(p1)
	-- upvalues: config1 (copy), CreateAppStorageIdentityEngineModule (copy)
	local P0 = p1 or {}
	local List = {}
	local List1 = {}
	local t = {}
	local List2 = {}
	local t1 = {}
	local Features = P0.features or {
		"AccountSwitcherMetadataMapKeyAvailable",
		"AccountSwitchFeatureEnabled",
		"HasRobloxSubscriptionStorageKey"
	}
	for _, feature in Features do
		t1[feature] = true
	end
	return CreateAppStorageIdentityEngineModule({
		FFlagLuaEnableDidSwitchAccount = P0.didSwitch == true,
		FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues = P0.differentiated == true,
		FFlagEnableLuaAccountSwitchRelease2 = P0.switchOn ~= false
	}, function(p2)
		-- upvalues: List2 (copy)
		table.insert(List2, p2)
	end, {
		players = {
			SetLocalPlayerInfo = function(_, ...)
				-- upvalues: List (copy)
				local List1 = {}
				
				for _, value in { ... } do
					table.insert(List1, (tostring(value)))
				end
				table.insert(List, `player {table.concat(List1, ",")}`)
			end
		},
		appStorage = {
			GetItem = function(_, p2)
				-- upvalues: t (copy)
				return t[p2]
			end,
			SetItem = function(_, Key, p2)
				-- upvalues: P0 (copy), t (copy), List (copy)
				if P0.failSubscription == true and Key == "HasRobloxSubscription" then
					error("no subscription key")
				end
				t[Key] = p2
				table.insert(List, `set {Key}`)
			end,
			Flush = function()
				-- upvalues: List (copy)
				table.insert(List, "flush")
			end
		},
		guiService = {
			BroadcastNotification = function(_, Message, p2)
				-- upvalues: List1 (copy)
				table.insert(List1, { message = Message, type = p2 })
			end,
			GetNotificationTypeList = function()
				-- upvalues: P0 (copy), config1 (upval)
				return P0.notifications or config1
			end
		},
		ixp = {
			InitializeUserLayers = function(_, p2)
				-- upvalues: List (copy)
				table.insert(List, `layers {p2}`)
			end,
			ClearUserLayers = function()
				-- upvalues: List (copy)
				table.insert(List, "layers cleared")
			end
		},
		jsonEncode = function(List): string
			local List1 = {}
			
			for i in List do
				table.insert(List1, i)
			end
			table.sort(List1)
			local List2 = {}
			
			for _, value in List1 do
				table.insert(List2, `{value}={tostring(List[value])}`)
			end
			return table.concat(List2, ";")
		end,
		jsonDecode = function(Text: string)
			local t = {}
			
			for i in string.gmatch(Text, "[^;]+") do
				local Match, Match2 = string.match(i, "^(.-)=(.*)$")
				
				if Match ~= nil then
					t[Match] = Match2
				end
			end
			return t
		end,
		hasEngineFeature = function(p2): boolean
			-- upvalues: t1 (copy)
			return t1[p2] == true
		end,
		isStudio = function(): boolean
			-- upvalues: P0 (copy)
			return P0.studio == true
		end
	}), List, List1, t, List2
end

DescribeFunction("createAppStorageIdentityEngine", function()
	-- upvalues: ItFunction (copy), setup (copy), config (copy), ExpectFunction (copy)
	ItFunction("writes the local player and the cached user under lua-apps' keys, then flushes", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult.setLocalPlayer(config)
		SetupResult.writeCachedUser(config)
		ExpectFunction(SetupResult2[1]).toBe("player 7,seven,Seven,2,false,true")
		ExpectFunction(SetupResult4.UserId).toBe("7")
		ExpectFunction(SetupResult4.Username).toBe("seven")
		ExpectFunction(SetupResult4.Membership).toBe("2")
		ExpectFunction(SetupResult4.IsUnder13).toBe("false")
		ExpectFunction(SetupResult4.DisplayName).toBe("Seven")
		ExpectFunction(SetupResult4.CountryCode).toBe("US")
		ExpectFunction(SetupResult4.HasRobloxSubscription).toBe("true")
		ExpectFunction(SetupResult2[#SetupResult2]).toBe("flush")
	end)
	ItFunction("writes the cached user's keys in lua-apps' order (User.lua:194-219)", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.writeCachedUser(config)
		ExpectFunction(SetupResult2).toEqual({
			"set UserId", "set Username", "set Membership", "set IsUnder13",
			"set DisplayName", "set CountryCode", "set HasRobloxSubscription", "flush"
		})
	end)
	ItFunction("logs and carries on when the subscription key cannot be written, both when saving and when clearing", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4, SetupResult5 = setup({ failSubscription = true })
		SetupResult.writeCachedUser(config)
		SetupResult.writeCachedUser(nil)
		ExpectFunction(#SetupResult5).toBe(2)
		ExpectFunction(SetupResult4.UserId).toBe("-1")
		ExpectFunction(SetupResult2[#SetupResult2]).toBe("flush")
	end)
	ItFunction("clears the signed-out player and the cached user like Logout and clearLocalStorage", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult.writeCachedUser(config)
		SetupResult.setLocalPlayer(nil)
		SetupResult.writeCachedUser(nil)
		ExpectFunction(table.find(SetupResult2, "player -1,,,0,true,false")).never.toBeNil()
		ExpectFunction(SetupResult4.UserId).toBe("-1")
		ExpectFunction(SetupResult4.Username).toBe("")
		ExpectFunction(SetupResult4.CountryCode).toBe("")
		ExpectFunction(SetupResult4.HasRobloxSubscription).toBe("")
	end)
	ItFunction("skips the subscription key where the engine lacks it", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup({ features = { "AccountSwitcherMetadataMapKeyAvailable" } })
		SetupResult.writeCachedUser(config)
		ExpectFunction(SetupResult4.HasRobloxSubscription).toBeNil()
	end)
	ItFunction("saves the blob only where the account switch feature exists", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup()
		SetupResult.writeAccountBlob("blob")
		ExpectFunction(SetupResult4.AccountBlob).toBe("blob")
		ExpectFunction(SetupResult.hasSavedAccounts()).toBe(true)
		local SetupResult1, _, _, SetupResult4_1 = setup({ features = {} })
		SetupResult1.writeAccountBlob("blob")
		ExpectFunction(SetupResult4_1.AccountBlob).toBeNil()
		ExpectFunction(SetupResult1.hasSavedAccounts()).toBe(false)
	end)
	ItFunction("writes the blob with the account switch flag off, and reads it as no saved accounts", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup({ switchOn = false })
		SetupResult.writeAccountBlob("blob")
		ExpectFunction(SetupResult4.AccountBlob).toBe("blob")
		ExpectFunction(SetupResult.hasSavedAccounts()).toBe(false)
	end)
	ItFunction("initializes and clears the IXP user layers", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.initializeUserLayers(7)
		SetupResult.clearUserLayers()
		ExpectFunction(SetupResult2).toEqual({ "layers 7", "layers cleared" })
	end)
	ItFunction("picks the switch status by method when the differentiated-status flag is on, else the plain one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		for i, value in {
			login = "switchedFromLogin",
			ticket = "switchedFromLogin",
			signUp = "switchedFromSignup",
			multiPageSignUp = "switchedFromSignup"
		} do
			local SetupResult, _, _, SetupResult4 = setup({ differentiated = true })
			SetupResult.writeSwitchStatus(i)
			ExpectFunction(SetupResult4.AccountSwitcherMetadataMap).toBe(`AccountSwitchStatus={value}`)
		end
		local SetupResult1, _, _, SetupResult4_1 = setup()
		SetupResult1.writeSwitchStatus("signUp")
		ExpectFunction(SetupResult4_1.AccountSwitcherMetadataMap).toBe("AccountSwitchStatus=switched")
	end)
	ItFunction("takes a switched status once and clears the target username; any other status stays", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup({ differentiated = true })
		SetupResult.writeSwitchStatus("login")
		ExpectFunction(SetupResult.takeSwitch()).toBe(true)
		ExpectFunction(SetupResult4.AccountSwitcherMetadataMap).toBe("AccountSwitchStatus=;AccountSwitchTargetUsername=")
		ExpectFunction(SetupResult.takeSwitch()).toBe(false)
		SetupResult4.AccountSwitcherMetadataMap = "AccountSwitchStatus=pendingLoginAfterLogoutAll"
		ExpectFunction(SetupResult.takeSwitch()).toBe(false)
		ExpectFunction(SetupResult4.AccountSwitcherMetadataMap).toBe("AccountSwitchStatus=pendingLoginAfterLogoutAll")
	end)
	ItFunction("reads and clears nothing while the account switch flag is off", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup({ differentiated = true, switchOn = false })
		SetupResult.writeSwitchStatus("login")
		ExpectFunction(SetupResult.takeSwitch()).toBe(false)
		ExpectFunction(SetupResult4.AccountSwitcherMetadataMap).toBe("AccountSwitchStatus=switchedFromLogin")
	end)
	ItFunction("keeps the other metadata when it writes the status and the ticket's startup parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup({ differentiated = true })
		SetupResult.writeSwitchStartupQueryParameters({ placeId = "1" })
		SetupResult.writeSwitchStatus("ticket")
		ExpectFunction(SetupResult4.AccountSwitcherMetadataMap).toBe("AccountSwitchStartupQueryParams=placeId=1;AccountSwitchStatus=switchedFromLogin")
	end)
	ItFunction("throws a named error, broadcasting nothing, when the engine's list lacks the notification", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup({ notifications = { DID_LOG_IN = 28 } })
		ExpectFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.notify("didLogOut", nil, nil)
		end).toThrow("DID_LOG_OUT")
		ExpectFunction(#SetupResult3).toBe(0)
	end)
	ItFunction("sends didLogIn with the user's JSON and didLogOut with no message", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult.notify("didLogIn", config, "login")
		SetupResult.notify("didLogOut", nil, nil)
		ExpectFunction(SetupResult3[1].type).toBe(28)
		ExpectFunction(SetupResult3[1].message).toContain("userId=7")
		ExpectFunction(SetupResult3[1].message).toContain("countryCode=US")
		ExpectFunction(SetupResult3[2]).toEqual({ message = "", type = 24 })
	end)
	ItFunction("sends DID_LOG_OUT for a switch where FFlagLuaEnableDidSwitchAccount is off, except a ticket and a multi-page sign-up", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup({ didSwitch = false })
		SetupResult.notify("didSwitchAccount", nil, "login")
		SetupResult.notify("didSwitchAccount", nil, "signUp")
		SetupResult.notify("didSwitchAccount", nil, "ticket")
		SetupResult.notify("didSwitchAccount", nil, "multiPageSignUp")
		ExpectFunction({
			SetupResult3[1].type,
			SetupResult3[2].type,
			SetupResult3[3].type,
			SetupResult3[4].type
		}).toEqual({ 24, 24, 42, 42 })
		local SetupResult1, _, SetupResult3_1 = setup({ didSwitch = true })
		SetupResult1.notify("didSwitchAccount", nil, "login")
		ExpectFunction(SetupResult3_1[1].type).toBe(42)
	end)
	ItFunction("relaunches only with the account switch on and outside Studio", function()
		-- upvalues: ExpectFunction (upval), setup (upval)
		ExpectFunction(setup().canRelaunch()).toBe(true)
		ExpectFunction(setup({ switchOn = false }).canRelaunch()).toBe(false)
		ExpectFunction(setup({ studio = true }).canRelaunch()).toBe(false)
	end)
end)