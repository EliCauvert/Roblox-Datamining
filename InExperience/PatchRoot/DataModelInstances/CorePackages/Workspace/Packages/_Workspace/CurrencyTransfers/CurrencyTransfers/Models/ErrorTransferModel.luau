-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local TModule = require(CurrencyTransfers.Parent.t)
local FailureReasonModule = require(CurrencyTransfers.Enums.FailureReason)
local GetFFlagEnableLimitHit2SVUpsellModule = require(CurrencyTransfers.Flags.GetFFlagEnableLimitHit2SVUpsell)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		failureReason = p2.failureReason,
		errorMessage = p2.errorMessage or "",
		ampRecourseActions = p2.ampRecourseActions,
		ampFeatureCheck = p2.ampFeatureCheck
	}))
end

function Module.format(p1)
	-- upvalues: GetFFlagEnableLimitHit2SVUpsellModule (copy), FailureReasonModule (copy), Module (copy)
	local FailureReason = p1.FailureReason or p1.failureReason
	local ErrorMessage = p1.ErrorMessage or (p1.errorMessage or "")
	local AmpRecourseActions = p1.AmpRecourseActions or p1.ampRecourseActions
	local AmpFeatureCheck = p1.AmpFeatureCheck or p1.ampFeatureCheck
	local IsEligibleForElevatedLimitUpsell = nil
	
	if GetFFlagEnableLimitHit2SVUpsellModule() then
		if p1.IsEligibleForElevatedLimitUpsell == nil then
			if p1.isEligibleForElevatedLimitUpsell ~= nil then
				IsEligibleForElevatedLimitUpsell = p1.isEligibleForElevatedLimitUpsell
			end
		else
			IsEligibleForElevatedLimitUpsell = p1.IsEligibleForElevatedLimitUpsell
		end
	end
	return (Module.new({
		failureReason = FailureReasonModule.fromValue(FailureReason),
		errorMessage = ErrorMessage,
		ampRecourseActions = AmpRecourseActions,
		ampFeatureCheck = AmpFeatureCheck,
		isEligibleForElevatedLimitUpsell = IsEligibleForElevatedLimitUpsell
	}))
end

Module.isValid = TModule.strictInterface({
	failureReason = TModule.optional(TModule.string),
	errorMessage = TModule.string,
	ampRecourseActions = TModule.optional(TModule.array(TModule.string)),
	ampFeatureCheck = TModule.optional(TModule.string),
	isEligibleForElevatedLimitUpsell = TModule.optional(TModule.boolean)
})

return Module