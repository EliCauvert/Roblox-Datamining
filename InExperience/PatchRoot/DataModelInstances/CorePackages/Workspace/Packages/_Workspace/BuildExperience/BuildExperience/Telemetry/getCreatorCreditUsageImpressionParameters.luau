-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CreatorCreditModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorCredit)

local function getRobuxBalanceBucket(RobuxBalance: number): string --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	return if RobuxBalance <= 0 then "0" elseif RobuxBalance < 100 then "1-99" elseif RobuxBalance < 500 then "100-499" else "500+"
end

local function toFlag(p1): string
	return if p1 then "true" else "false"
end

return function(Context)
	-- upvalues: CreatorCreditModule (copy), getRobuxBalanceBucket (copy)
	local T = {}
	
	if Context ~= nil then
		T.context = Context
	end
	local DataResult = CreatorCreditModule.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)
	
	if DataResult == nil then
		return T
	end
	local LimitSettings = DataResult.limitSettings
	
	if LimitSettings ~= nil then
		local IsAdditionalUsageEnabled = LimitSettings.additionalUsageEnabled == true
		T.additionalUsageEnabled = if IsAdditionalUsageEnabled then "true" else "false"
		local IsDailyLimitSet = LimitSettings.dailyLimitSet == true
		T.dailyLimitSet = if IsDailyLimitSet then "true" else "false"
	end
	if type(DataResult.freeTrialRemaining) == "number" then
		local IsFreeTrialRemainingBelow = DataResult.freeTrialRemaining <= 0
		T.freeTrialRemainingZero = if IsFreeTrialRemainingBelow then "true" else "false"
	end
	if type(DataResult.robuxBalance) == "number" then
		local RobuxBalance: number = DataResult.robuxBalance
		T.robuxBalanceBucket = getRobuxBalanceBucket(RobuxBalance)
	end
	return T
end