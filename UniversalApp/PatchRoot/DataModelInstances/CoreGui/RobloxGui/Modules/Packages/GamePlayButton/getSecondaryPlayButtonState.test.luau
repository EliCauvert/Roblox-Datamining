local JestGlobalsModule = require(script:FindFirstAncestor("GamePlayButton").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GetSecondaryPlayButtonStateModule = require(script.Parent.getSecondaryPlayButtonState)
DescribeFunction("getSecondaryPlayButtonState", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetSecondaryPlayButtonStateModule (copy)
	ItFunction("SHOULD be Playtest for a playable or unlockable private playtest, except beside ActionNeeded", function()
		-- upvalues: ExpectFunction (upval), GetSecondaryPlayButtonStateModule (upval)
		local config = { privatePlaytestInfo = { isPlayable = true } }
		local config1 = {
			privatePlaytestInfo = {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityTrustedFriendRequired"
			}
		}
		local config2 = {
			privatePlaytestInfo = { isPlayable = false, playabilityStatus = "Other" }
		}
		ExpectFunction(GetSecondaryPlayButtonStateModule("Playable", config)).toBe("Playtest")
		ExpectFunction(GetSecondaryPlayButtonStateModule("UnplayableOther", config1)).toBe("Playtest")
		ExpectFunction(GetSecondaryPlayButtonStateModule("ActionNeeded", config)).toBe(nil)
		ExpectFunction(GetSecondaryPlayButtonStateModule("Playable", config2)).toBe(nil)
	end)
	ItFunction("SHOULD be DemoMode for a purchase or restricted game with a demo", function()
		-- upvalues: ExpectFunction (upval), GetSecondaryPlayButtonStateModule (upval)
		local config = {
			playabilityStatus = "FiatPurchaseDeviceRestricted",
			demoModeAvailable = true
		}
		ExpectFunction(GetSecondaryPlayButtonStateModule("PaidAccess", { demoModeAvailable = true })).toBe("DemoMode")
		ExpectFunction(GetSecondaryPlayButtonStateModule("UnplayableOther", config)).toBe("DemoMode")
		ExpectFunction(GetSecondaryPlayButtonStateModule("UnplayableOther", { demoModeAvailable = true })).toBe(nil)
		ExpectFunction(GetSecondaryPlayButtonStateModule("PaidAccess", nil)).toBe(nil)
	end)
end)