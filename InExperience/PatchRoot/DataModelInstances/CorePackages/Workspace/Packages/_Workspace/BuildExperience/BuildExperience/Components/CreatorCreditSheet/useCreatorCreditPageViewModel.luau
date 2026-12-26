-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydrationModule = require(Parent.DataHydration)
local CreatorCreditModule = require(Parent.DataHydration.CreatorCredit)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local CreatorCreditConfigModule = require(BuildExperience.CreatorCreditConfig)
local _ = require(script.Parent.CreatorCreditPageView)
local _ = require(script.Parent.DailyLimitBottomSheet)
local GetHoursUntilResetModule = require(script.Parent.getHoursUntilReset)
local UseOpenBuyRobuxWebViewModule = require(script.Parent.useOpenBuyRobuxWebView)
local UseRefreshCreatorCreditOnUnhideModule = require(script.Parent.useRefreshCreatorCreditOnUnhide)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceAdsAndRobuxTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local GetBuildCreatorCreditRefreshStoreModule = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local DataStatus = DataHydrationModule.DataStatus

local function getIsInExperience(): string --[[ Line: 28 | Recovered 8 calls inlined by the compiler ]]
	return if game.GameId == 0 then "false" else "true"
end

local function addSaveFailureParameters(p1, p2)
	local v1 = if type(p2) == "table" then p2 else nil
	local Number = if v1 == nil then nil else tonumber(v1.responseCode)
	local Response = if v1 == nil or type(v1.response) ~= "table" then nil else v1.response
	local Number1 = if Response == nil then nil else tonumber(Response.statusCode)
	
	if Number ~= nil then
		p1.errorCode = tostring(Number)
	end
	if Number1 ~= nil then
		p1.httpStatus = tostring(Number1)
	end
end

local function getLimitParameters(p1, p2, p3)
	-- upvalues: addSaveFailureParameters (copy), getIsInExperience (copy)
	local Data = {
		isInExperience = getIsInExperience(),
		limitType = if p1 == nil then "none" else "custom",
		previousLimitType = if p2.dailyLimitSet then "custom" else "none"
	}
	
	if p1 ~= nil then
		Data.dailyLimit = tostring(p1)
	end
	if p2.dailyLimitSet then
		Data.previousDailyLimit = tostring(p2.dailyLimit)
	end
	addSaveFailureParameters(Data, p3)
	
	return Data
end

local function getToggleParameters(AdditionalUsageEnabled, p1) --[[ Line: 67 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: addSaveFailureParameters (copy), getIsInExperience (copy)
	local Data = {
		isInExperience = getIsInExperience(),
		enabled = if AdditionalUsageEnabled then "true" else "false"
	}
	addSaveFailureParameters(Data, p1)
	
	return Data
end

return function()
	-- upvalues: CreatorCreditModule (copy), ReactModule (copy), SignalsReactModule (copy), DataStatus (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), SendBuildExperienceEventModule (copy), addSaveFailureParameters (copy), getLimitParameters (copy), FFlagBuildExperienceModelPickerModule (copy), GetBuildCreatorCreditRefreshStoreModule (copy), UseOpenBuyRobuxWebViewModule (copy), HttpService (copy), UseRefreshCreatorCreditOnUnhideModule (copy), GetHoursUntilResetModule (copy), CreatorCreditConfigModule (copy), getIsInExperience (copy), getToggleParameters (copy)
	local CreatorCreditStore = CreatorCreditModule.getCreatorCreditStore(false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreatorCreditStore (copy)
		return CreatorCreditStore.getQuotaSummary()
	end, { CreatorCreditStore })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CreatorCreditStore (copy)
		return CreatorCreditStore.getDailyLimit()
	end, { CreatorCreditStore })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult1.data)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(UseMemoResult1.status)
	local UseSignalStateResult1_1 = UseSignalStateResult1 or (if UseSignalStateResult then UseSignalStateResult.limitSettings else nil)
	local RobuxBalance = if UseSignalStateResult then UseSignalStateResult.robuxBalance else 0
	local RobuxSpentToday = if UseSignalStateResult then UseSignalStateResult.robuxSpentToday else 0
	local AdditionalUsageEnabled = if UseSignalStateResult1_1 then UseSignalStateResult1_1.additionalUsageEnabled else false
	local DailyLimit = if UseSignalStateResult1_1 and UseSignalStateResult1_1.dailyLimitSet then UseSignalStateResult1_1.dailyLimit else nil
	local HasUseSignalStateResult = UseSignalStateResult1_1 ~= nil
	local HasUseSignalStateResult1: boolean = UseSignalStateResult2 == DataStatus.Ready and UseSignalStateResult1 ~= nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(0)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy)
		UseRefResult.current += 1
		UseStateResult2_1(true)
		UseStateResult2_2(false)
		
		return UseRefResult.current
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Current, p1)
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy)
		if UseRefResult.current == Current then
			UseStateResult2_1(false)
			UseStateResult2_2(p1)
		end
	end, {})
	local UseResult2 = ReactModule.useCallback(function(AdditionalUsageEnabled)
		-- upvalues: HasUseSignalStateResult1 (copy), UseStateResult1 (copy), UseSignalStateResult1_1 (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), UseResult (copy), CreatorCreditStore (copy), UseResult1 (copy), addSaveFailureParameters (upval), getIsInExperience (upval), getToggleParameters (upval)
		if not HasUseSignalStateResult1 or UseStateResult1 or UseSignalStateResult1_1 == nil then return end
		if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
			SendBuildExperienceEventModule("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE", {}, {
				isInExperience = getIsInExperience(),
				enabled = if AdditionalUsageEnabled then "true" else "false"
			})
		end
		local UseResultResult = UseResult()
		CreatorCreditStore.setDailyLimit({
			additionalUsageEnabled = AdditionalUsageEnabled,
			dailyLimitSet = UseSignalStateResult1_1.dailyLimitSet,
			dailyLimit = UseSignalStateResult1_1.dailyLimit
		}):andThen(function()
			-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), AdditionalUsageEnabled (copy), UseResult1 (upval), UseResultResult (copy), getIsInExperience (upval)
			if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
				SendBuildExperienceEventModule("CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_SUCCESS", {}, {
					isInExperience = getIsInExperience(),
					enabled = if AdditionalUsageEnabled then "true" else "false"
				})
			end
			UseResult1(UseResultResult, false)
		end):catch(function(Err)
			-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), AdditionalUsageEnabled (copy), addSaveFailureParameters (upval), UseResult1 (upval), UseResultResult (copy), getIsInExperience (upval), getToggleParameters (upval)
			if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
				local Str = "CREATOR_CREDIT_ADDITIONAL_USAGE_TOGGLE_FAILURE"
				local T = {}
				SendBuildExperienceEventModule(Str, T, getToggleParameters(AdditionalUsageEnabled, Err))
			end
			UseResult1(UseResultResult, true)
		end)
	end, {
		UseResult, CreatorCreditStore, UseResult1, UseStateResult1,
		UseSignalStateResult1_1, HasUseSignalStateResult1
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: HasUseSignalStateResult1 (copy), UseStateResult1 (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), DailyLimit (copy), UseStateResult2_2 (copy), UseStateResult2 (copy), getIsInExperience (upval)
		if HasUseSignalStateResult1 and not UseStateResult1 then
			if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
				SendBuildExperienceEventModule("CREATOR_CREDIT_LIMIT_SHEET_OPEN", {}, {
					isInExperience = getIsInExperience(),
					mode = if DailyLimit == nil then "set" else "manage"
				})
			end
			UseStateResult2_2(false)
			UseStateResult2(true)
		end
	end, {
		UseStateResult1,
		HasUseSignalStateResult1,
		if FFlagBuildExperienceAdsAndRobuxTelemetryModule then DailyLimit else nil
	})
	local UseResult4 = ReactModule.useCallback(function(p1)
		-- upvalues: HasUseSignalStateResult1 (copy), UseStateResult1 (copy), UseSignalStateResult1_1 (copy), UseResult (copy), CreatorCreditStore (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), getLimitParameters (upval), UseRefResult (copy), UseResult1 (copy), UseStateResult2 (copy)
		if HasUseSignalStateResult1 and not UseStateResult1 and UseSignalStateResult1_1 ~= nil then
			local UseResultResult = UseResult()
			CreatorCreditStore.setDailyLimit({
				additionalUsageEnabled = UseSignalStateResult1_1.additionalUsageEnabled,
				dailyLimitSet = p1 ~= nil,
				dailyLimit = p1 or 0
			}):andThen(function()
				-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), getLimitParameters (upval), p1 (copy), UseSignalStateResult1_1 (copy), UseRefResult (upval), UseResultResult (copy), UseResult1 (upval), UseStateResult2 (upval)
				if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
					SendBuildExperienceEventModule("CREATOR_CREDIT_LIMIT_SAVE_SUCCESS", {}, (getLimitParameters(p1, UseSignalStateResult1_1)))
				end
				if UseRefResult.current == UseResultResult then
					UseResult1(UseResultResult, false)
					UseStateResult2(false)
				end
			end):catch(function(Err)
				-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), SendBuildExperienceEventModule (upval), getLimitParameters (upval), p1 (copy), UseSignalStateResult1_1 (copy), UseResult1 (upval), UseResultResult (copy)
				if FFlagBuildExperienceAdsAndRobuxTelemetryModule then
					SendBuildExperienceEventModule("CREATOR_CREDIT_LIMIT_SAVE_FAILURE", {}, (getLimitParameters(p1, UseSignalStateResult1_1, Err)))
				end
				UseResult1(UseResultResult, true)
			end)
		end
	end, {
		UseResult, CreatorCreditStore, UseResult1, UseStateResult1,
		UseSignalStateResult1_1, HasUseSignalStateResult1
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval), UseStateResult1 (copy), SendBuildExperienceEventModule (upval), UseStateResult2 (copy), getIsInExperience (upval)
		if FFlagBuildExperienceAdsAndRobuxTelemetryModule and not UseStateResult1 then
			SendBuildExperienceEventModule("CREATOR_CREDIT_LIMIT_SHEET_CANCEL", {}, { isInExperience = getIsInExperience() })
		end
		UseStateResult2(false)
	end, {
		if FFlagBuildExperienceAdsAndRobuxTelemetryModule then UseStateResult1 else nil
	})
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceModelPickerModule (upval), GetBuildCreatorCreditRefreshStoreModule (upval), CreatorCreditStore (copy)
		if FFlagBuildExperienceModelPickerModule then
			GetBuildCreatorCreditRefreshStoreModule(false).refresh()
		else
			CreatorCreditStore.refreshQuotaSummary():catch(function() end)
		end
	end, { CreatorCreditStore })
	local UseOpenBuyRobuxWebViewModuleResult = UseOpenBuyRobuxWebViewModule(UseResult6)
	local UseResult7 = if FFlagBuildExperienceAdsAndRobuxTelemetryModule then ReactModule.useCallback(function()
		-- upvalues: HttpService (upval), SendBuildExperienceEventModule (upval), UseOpenBuyRobuxWebViewModuleResult (copy), getIsInExperience (upval)
		local Guid = HttpService:GenerateGUID(false)
		SendBuildExperienceEventModule("BUY_ROBUX_CLICK", {}, {
			context = "creator_credit_page",
			isInExperience = getIsInExperience(),
			buyRobuxAttemptId = Guid
		})
		UseOpenBuyRobuxWebViewModuleResult({ context = "creator_credit_page", id = Guid })
	end, { UseOpenBuyRobuxWebViewModuleResult }) else nil
	
	if FFlagBuildExperienceModelPickerModule then
		ReactModule.useEffect(function()
			-- upvalues: GetBuildCreatorCreditRefreshStoreModule (upval)
			return GetBuildCreatorCreditRefreshStoreModule(false).acquire()
		end, {})
	else
		UseRefreshCreatorCreditOnUnhideModule(UseResult6)
	end
	return {
		pageProps = {
			dailyPctUsed = if UseSignalStateResult then UseSignalStateResult.freeTrialPctUsed else 0,
			resetHours = if UseSignalStateResult then GetHoursUntilResetModule(UseSignalStateResult.nextResetEligibleTime) else nil,
			resetPeriod = if UseSignalStateResult then UseSignalStateResult.freeTrialResetPeriod else nil,
			additionalEnabled = AdditionalUsageEnabled,
			dailyLimit = DailyLimit,
			hasLimitConfigured = HasUseSignalStateResult,
			additionalUsed = RobuxSpentToday,
			robuxAvailable = RobuxBalance,
			settingsDisabled = not HasUseSignalStateResult1 or UseStateResult1,
			settingsError = UseStateResult3 or UseSignalStateResult2 == DataStatus.Failed,
			showBuyRobux = UseSignalStateResult ~= nil and (UseSignalStateResult.freeTrialRemaining <= 0 and UseSignalStateResult.robuxBalance < CreatorCreditConfigModule.FIntMinimumUsableRobuxBalance),
			onToggleAdditional = UseResult2,
			onOpenLimitSheet = UseResult3,
			onOpenBuyRobux = if FFlagBuildExperienceAdsAndRobuxTelemetryModule and UseResult7 ~= nil then UseResult7 else UseOpenBuyRobuxWebViewModuleResult
		},
		limitSheetProps = {
			isOpen = UseStateResult,
			initialValue = DailyLimit,
			initialIsNoLimit = HasUseSignalStateResult and DailyLimit == nil,
			additionalUsed = RobuxSpentToday,
			isSaving = UseStateResult1,
			saveError = UseStateResult3,
			onConfirm = UseResult4,
			onCancel = UseResult5
		}
	}
end