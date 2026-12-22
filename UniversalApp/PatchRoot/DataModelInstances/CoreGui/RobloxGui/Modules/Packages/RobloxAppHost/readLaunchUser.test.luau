local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local JestGlobalsModule = require(RobloxAppHost.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ReadLaunchUserModule = require(RobloxAppHost.readLaunchUser)
local config = {
	displayName = "Player",
	username = "player",
	isVerified = true,
	hasRobloxSubscription = false
}

local function reads(p1, p2)
	-- upvalues: config (copy)
	local P1 = p2 or {}
	local Keys = {}
	local PlayerId = P1.playerId
	
	return {
		localUserId = function()
			-- upvalues: PlayerId (copy)
			return PlayerId
		end,
		localUser = function()
			-- upvalues: PlayerId (copy), config (upval)
			return if PlayerId == nil then nil else config
		end,
		getItem = function(ThrowOn)
			-- upvalues: P1 (copy), p1 (copy)
			if ThrowOn == P1.throwOn then
				error("storage failed")
			end
			return p1[ThrowOn]
		end,
		setItem = function(Key, p3)
			-- upvalues: p1 (copy), Keys (copy)
			p1[Key] = p3
			table.insert(Keys, Key)
		end,
		hasEngineFeature = function(Value): boolean
			-- upvalues: P1 (copy)
			return table.find(P1.features or { "HasRobloxSubscriptionStorageKey" }, Value) ~= nil
		end,
		normalizeMissingCountryCode = P1.normalize == true,
		log = function(p3)
			-- upvalues: P1 (copy)
			table.insert(P1.logs or {}, p3)
		end
	}, Keys
end

DescribeFunction("readLaunchUser", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ReadLaunchUserModule (copy), reads (copy)
	ItFunction("is nil when the stored id is not a user id, whatever the engine's player is", function()
		-- upvalues: ExpectFunction (upval), ReadLaunchUserModule (upval), reads (upval)
		ExpectFunction(ReadLaunchUserModule((reads({}, { playerId = 42 })))).toBeNil()
		ExpectFunction(ReadLaunchUserModule((reads({ UserId = "-1" }, { playerId = 42 })))).toBeNil()
		ExpectFunction(ReadLaunchUserModule((reads({ UserId = "" }, { playerId = 42 })))).toBeNil()
	end)
	ItFunction("is the stored user while the engine's player is not signed in", function()
		-- upvalues: ReadLaunchUserModule (upval), reads (upval), ExpectFunction (upval)
		local LaunchUserModule = ReadLaunchUserModule((reads({
			UserId = "42",
			Username = "stored",
			DisplayName = "Stored"
		})))
		ExpectFunction(LaunchUserModule and LaunchUserModule.userId).toBe(42)
		ExpectFunction(LaunchUserModule and LaunchUserModule.username).toBe("stored")
		ExpectFunction(LaunchUserModule and LaunchUserModule.displayName).toBe("Stored")
	end)
	ItFunction("takes every fact from the stored keys, and isVerified from the player of the same id", function()
		-- upvalues: ExpectFunction (upval), ReadLaunchUserModule (upval), reads (upval)
		local config = {
			UserId = "7",
			Username = "seven",
			DisplayName = "Seven",
			Membership = "2",
			IsUnder13 = "true",
			CountryCode = "US",
			HasRobloxSubscription = "true"
		}
		ExpectFunction(ReadLaunchUserModule((reads(config, { playerId = 7 })))).toEqual({
			userId = 7,
			username = "seven",
			displayName = "Seven",
			membershipType = 2,
			isUnder13 = true,
			isVerified = true,
			hasRobloxSubscription = true,
			countryCode = "US"
		})
		ExpectFunction(assert(ReadLaunchUserModule((reads(config, { playerId = 8 })))).isVerified).toBe(false)
	end)
	ItFunction("reads the subscription only where the engine has its storage key", function()
		-- upvalues: ReadLaunchUserModule (upval), reads (upval), ExpectFunction (upval)
		local config = { UserId = "7", HasRobloxSubscription = "true" }
		ExpectFunction(assert(ReadLaunchUserModule((reads(config, { features = {} })))).hasRobloxSubscription).toBe(false)
		ExpectFunction(assert(ReadLaunchUserModule((reads(config)))).hasRobloxSubscription).toBe(true)
	end)
	ItFunction("logs a throwing subscription read and reads false (a changed parity row, step 7)", function()
		-- upvalues: ReadLaunchUserModule (upval), reads (upval), ExpectFunction (upval)
		local Logs = {}
		ExpectFunction(assert(ReadLaunchUserModule((reads({ UserId = "7", HasRobloxSubscription = "true" }, { throwOn = "HasRobloxSubscription", logs = Logs })))).hasRobloxSubscription).toBe(false)
		ExpectFunction(#Logs).toBe(1)
		ExpectFunction(Logs[1]).toContain("HasRobloxSubscription")
	end)
	ItFunction("keeps a stored nil country as read while FFlagUserNormalizeMissingCountryCode is off", function()
		-- upvalues: reads (upval), ReadLaunchUserModule (upval), ExpectFunction (upval)
		local ReadsResult, ReadsResult2 = reads({ UserId = "7", CountryCode = "nil" })
		ExpectFunction(assert(ReadLaunchUserModule(ReadsResult)).countryCode).toBe("nil")
		ExpectFunction(ReadsResult2).toEqual({})
	end)
	ItFunction("turns a stored nil country into empty and rewrites the key while it is on", function()
		-- upvalues: reads (upval), ReadLaunchUserModule (upval), ExpectFunction (upval)
		local config = { UserId = "7", CountryCode = "nil" }
		local ReadsResult, ReadsResult2 = reads(config, { normalize = true })
		ExpectFunction(assert(ReadLaunchUserModule(ReadsResult)).countryCode).toBe("")
		ExpectFunction(config.CountryCode).toBe("")
		ExpectFunction(ReadsResult2).toEqual({ "CountryCode" })
	end)
	ItFunction("uses defaults for missing facts", function()
		-- upvalues: ReadLaunchUserModule (upval), reads (upval), ExpectFunction (upval)
		local v1 = assert(ReadLaunchUserModule((reads({ UserId = "7" }))))
		ExpectFunction(v1.membershipType).toBe(0)
		ExpectFunction(v1.isUnder13).toBe(false)
		ExpectFunction(v1.countryCode).toBe("")
		ExpectFunction(v1.username).toBe("")
	end)
end)