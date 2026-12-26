-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local _ = require(script.Parent.types)
local FFlagDataHydrationAccountReset = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagDataHydrationAccountReset
local Map = {
	BLOCK_REASON_FREE_TRIAL_EXHAUSTED = "FreeTrialExhausted",
	BLOCK_REASON_DAILY_LIMIT_REACHED = "DailyLimitReached",
	BLOCK_REASON_INSUFFICIENT_ROBUX_BALANCE = "InsufficientRobuxBalance",
	[1] = "InsufficientRobuxBalance",
	[2] = "DailyLimitReached",
	[3] = "FreeTrialExhausted"
}
local Map1 = {
	MODEL_TIER_DEFAULT = "default",
	MODEL_TIER_ADVANCED = "advanced",
	[1] = "default",
	[2] = "advanced"
}
local FreeTrialResetPeriodConfig = {
	FREE_TRIAL_RESET_PERIOD_DAILY = "Daily",
	FREE_TRIAL_RESET_PERIOD_WEEKLY = "Weekly",
	FREE_TRIAL_RESET_PERIOD_MONTHLY = "Monthly"
}

local function decodeNumber(DailyLimit) --[[ Line: 33 | Recovered 7 calls inlined by the compiler ]]
	return if typeof(DailyLimit) == "number" then DailyLimit else typeof(DailyLimit) == "string" and tonumber(DailyLimit) or 0
end

local function decodeDailyLimitSettings(LimitSettings)
	-- upvalues: decodeNumber (copy)
	local LimitSettings1 = if typeof(LimitSettings) == "table" then LimitSettings else {}
	local LimitSettings2 = if typeof(LimitSettings1.limitSettings) == "table" then LimitSettings1.limitSettings else LimitSettings1
	local DailyLimit = LimitSettings2.dailyLimit
	
	return {
		additionalUsageEnabled = LimitSettings2.additionalUsageEnabled == true,
		dailyLimitSet = LimitSettings2.dailyLimitSet == true,
		dailyLimit = decodeNumber(DailyLimit)
	}
end

local function decodeQuotaBlockReason(Reason) --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy)
	return if typeof(Reason) == "string" then Map[Reason] else nil
end

local function decodeFreeTrialResetPeriod(FreeTrialResetPeriod) --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FreeTrialResetPeriodConfig (copy)
	return typeof(FreeTrialResetPeriod) == "string" and FreeTrialResetPeriodConfig[FreeTrialResetPeriod] or "Daily"
end

local function decodeModelTier(ModelTier) --[[ Line: 70 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map1 (copy)
	return if typeof(ModelTier) == "string" or typeof(ModelTier) == "number" then Map1[ModelTier] else nil
end

local function decodeOptionalRobux(AvailableRobux) --[[ Line: 77 | Recovered 2 calls inlined by the compiler ]]
	if typeof(AvailableRobux) == "number" or typeof(AvailableRobux) == "string" then
		local Number: number? = tonumber(AvailableRobux)
		
		return if Number == nil or Number < 0 or Number > 9007199254740991 or Number % 1 ~= 0 then nil else Number
	else
		return nil
	end
end

local function decodeQuotaSummary(p1)
	-- upvalues: decodeDailyLimitSettings (copy), Map (copy), FreeTrialResetPeriodConfig (copy), FFlagDataHydrationAccountReset (copy), Map1 (copy), decodeOptionalRobux (copy), decodeNumber (copy), decodeQuotaBlockReason (copy), decodeFreeTrialResetPeriod (copy), decodeModelTier (copy)
	local T = if typeof(p1) == "table" then p1 else {}
	local Summary = if typeof(T.summary) == "table" then T.summary else T
	local FreeTrialDailyAllowance = Summary.freeTrialDailyAllowance
	local DecodeNumberResult = decodeNumber(FreeTrialDailyAllowance)
	local FreeTrialRemaining = Summary.freeTrialRemaining
	local DecodeNumberResult1 = decodeNumber(FreeTrialRemaining)
	local FreeTrialPctUsed = Summary.freeTrialPctUsed
	local DecodeNumberResult2 = decodeNumber(FreeTrialPctUsed)
	local RobuxBalance = Summary.robuxBalance
	local DecodeNumberResult3 = decodeNumber(RobuxBalance)
	local RobuxSpentToday = Summary.robuxSpentToday
	local DecodeNumberResult4 = decodeNumber(RobuxSpentToday)
	local LimitRemaining = Summary.limitRemaining
	local DecodeNumberResult5 = decodeNumber(LimitRemaining)
	local Allowed = if typeof(Summary.allowed) == "boolean" then Summary.allowed else nil
	local Reason = Summary.reason
	local DecodeQuotaBlockReasonResult = decodeQuotaBlockReason(Reason)
	local FreeTrialResetPeriod = Summary.freeTrialResetPeriod
	local Data = {
		freeTrialDailyAllowance = DecodeNumberResult,
		freeTrialRemaining = DecodeNumberResult1,
		freeTrialPctUsed = DecodeNumberResult2,
		nextResetEligibleTime = Summary.nextResetEligibleTime or "",
		robuxBalance = DecodeNumberResult3,
		limitSettings = decodeDailyLimitSettings(Summary.limitSettings),
		robuxSpentToday = DecodeNumberResult4,
		limitRemaining = DecodeNumberResult5,
		allowed = Allowed,
		reason = DecodeQuotaBlockReasonResult,
		freeTrialResetPeriod = decodeFreeTrialResetPeriod(FreeTrialResetPeriod)
	}
	
	if FFlagDataHydrationAccountReset then
		local BlockDetails1 = Summary.blockDetails
		
		if typeof(BlockDetails1) == "table" then
			local ModelTier = BlockDetails1.modelTier
			local BlockDetails = { modelTier = decodeModelTier(ModelTier) }
			local RequiredRobux = BlockDetails1.requiredRobux
			local DecodeOptionalRobuxResult1 = decodeOptionalRobux(RequiredRobux)
			BlockDetails.requiredRobux = DecodeOptionalRobuxResult1
			local AvailableRobux = BlockDetails1.availableRobux
			local DecodeOptionalRobuxResult = decodeOptionalRobux(AvailableRobux)
			BlockDetails.availableRobux = DecodeOptionalRobuxResult
			Data.blockDetails = BlockDetails
		end
	end
	return Data
end

return {
	decodeDailyLimitSettings = decodeDailyLimitSettings,
	decodeQuotaSummary = decodeQuotaSummary,
	decodeTierQuotaSummary = function(p1)
		-- upvalues: decodeQuotaSummary (copy), Map (copy)
		local DecodeQuotaSummaryResult = decodeQuotaSummary(p1)
		local Summary = if typeof(p1) == "table" then p1.summary else nil
		
		if typeof(Summary) == "table" then
			if Summary.allowed == nil then
				DecodeQuotaSummaryResult.allowed = false
			end
			if typeof(Summary.reason) == "number" then
				DecodeQuotaSummaryResult.reason = Map[Summary.reason]
			end
		end
		return DecodeQuotaSummaryResult
	end
}