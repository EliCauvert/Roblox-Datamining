local JestGlobalsModule = require(script:FindFirstAncestor("Components").Parent.Parent.Dev.JestGlobals)
local IsVideoEligibleForPlayabilityModule = require(script.Parent.isVideoEligibleForPlayability)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
ItFunction("is never eligible before the playability is ready or without one", function()
	-- upvalues: ExpectFunction (copy), IsVideoEligibleForPlayabilityModule (copy)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(false, { isPlayable = true })).toBe(false)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, nil)).toBe(false)
end)
ItFunction("is eligible for a playable game and for an unplayable one outside the ineligible list", function()
	-- upvalues: ExpectFunction (copy), IsVideoEligibleForPlayabilityModule (copy)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, { isPlayable = true })).toBe(true)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, {
		isPlayable = false,
		playabilityStatus = "PurchaseRequired"
	})).toBe(true)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, { isPlayable = false })).toBe(true)
end)
ItFunction("is not eligible for a status the user must not see previewed", function()
	-- upvalues: ExpectFunction (copy), IsVideoEligibleForPlayabilityModule (copy)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, { isPlayable = false, playabilityStatus = "UnderReview" })).toBe(false)
	ExpectFunction(IsVideoEligibleForPlayabilityModule(true, {
		isPlayable = false,
		playabilityStatus = "ContextualPlayabilityAgeGated"
	})).toBe(false)
end)