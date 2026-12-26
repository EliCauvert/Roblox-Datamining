-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Components.CreatorCreditSheet.useOpenBuyRobuxWebView)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local Set = {
	FreeTrialExhausted = true,
	DailyLimitReached = true,
	InsufficientRobuxBalance = true
}
local T = {}

local function getContext(Telemetry) --[[ Line: 51 | Recovered 2 calls inlined by the compiler ]]
	return if Telemetry == nil then "chat_card" else Telemetry.context
end

local function getGranularity(Telemetry) --[[ Line: 55 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	return if Telemetry == nil then T else Telemetry.granularity
end

local function getCardParameters(Context, Reason, NamedTier, RequiredRobux)
	-- upvalues: Set (copy)
	local Data = {
		context = Context,
		isInExperience = if game.GameId == 0 then "false" else "true",
		reason = if Reason == nil or not Set[Reason] then "generic" else Reason,
		tier = NamedTier or "default"
	}
	
	if RequiredRobux ~= nil then
		Data.requiredRobux = tostring(RequiredRobux)
	end
	return Data
end

local function withParameter(Tbl, Key, PrimaryAction) --[[ Line: 77 | Recovered 4 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy[Key] = PrimaryAction
	
	return Copy
end

return {
	useCardBuyRobux = function(p1, p2, p3, p4, Callback)
		-- upvalues: ReactModule (copy), T (copy), HttpService (copy), SendBuildExperienceEventModule (copy), getCardParameters (copy), withParameter (copy), getContext (copy), getGranularity (copy)
		return ReactModule.useCallback(function()
			-- upvalues: p1 (copy), T (upval), HttpService (upval), SendBuildExperienceEventModule (upval), getCardParameters (upval), p2 (copy), p3 (copy), p4 (copy), Callback (copy), withParameter (upval), getContext (upval), getGranularity (upval)
			local Context = getContext(p1)
			local Granularity = getGranularity(p1)
			local Guid = HttpService:GenerateGUID(false)
			SendBuildExperienceEventModule("BUY_ROBUX_CLICK", Granularity, withParameter(getCardParameters(Context, p2, p3, p4), "buyRobuxAttemptId", Guid))
			Callback({ id = Guid, context = Context, granularity = Granularity })
		end, {
			p1,
			p2,
			p3,
			p4,
			Callback
		})
	end,
	useCardEvents = function(p1)
		-- upvalues: T (copy), ReactModule (copy), getCardParameters (copy), SendBuildExperienceEventModule (copy), getContext (copy), getGranularity (copy), withParameter (copy)
		local Telemetry = p1.telemetry
		local Context = getContext(Telemetry)
		local Granularity = getGranularity(Telemetry)
		local NoTelemetry: boolean = p1.isCardVisible and (Telemetry == nil or Telemetry.isSurfaceVisible ~= false)
		local Reason = p1.reason
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: getCardParameters (upval), Context (copy), Reason (copy), p1 (copy)
			return (getCardParameters(Context, Reason, p1.namedTier, p1.requiredRobux))
		end, { Context, Reason, p1.namedTier, p1.requiredRobux })
		local PromptFailure: string = if p1.isPromptFailure then "prompt_failure" else "quota"
		local UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: NoTelemetry (copy), UseRefResult (copy), Reason (copy), SendBuildExperienceEventModule (upval), Granularity (copy), UseMemoResult (copy), PromptFailure (copy), withParameter (upval)
			if not NoTelemetry then
				UseRefResult.current = nil
				
				return
			end
			if UseRefResult.current ~= Reason then
				UseRefResult.current = Reason
				SendBuildExperienceEventModule("CREATOR_CREDIT_CARD_IMPRESSION", Granularity, withParameter(UseMemoResult, "trigger", PromptFailure))
			end
		end, {
			NoTelemetry,
			Reason,
			UseMemoResult,
			Granularity,
			PromptFailure
		})
		local PrimaryAction = p1.primaryAction
		local OnPrimaryActionFunction = p1.onPrimaryAction
		local SecondaryAction = p1.secondaryAction
		local OnSecondaryActionFunction = p1.onSecondaryAction
		
		return {
			onPrimaryAction = ReactModule.useCallback(function()
				-- upvalues: SendBuildExperienceEventModule (upval), Granularity (copy), UseMemoResult (copy), PrimaryAction (copy), OnPrimaryActionFunction (copy), withParameter (upval)
				SendBuildExperienceEventModule("CREATOR_CREDIT_CARD_CLICK", Granularity, withParameter(UseMemoResult, "action", PrimaryAction))
				OnPrimaryActionFunction()
			end, {
				Granularity,
				UseMemoResult,
				PrimaryAction,
				OnPrimaryActionFunction
			}),
			onSecondaryAction = ReactModule.useCallback(function()
				-- upvalues: SendBuildExperienceEventModule (upval), Granularity (copy), UseMemoResult (copy), SecondaryAction (copy), OnSecondaryActionFunction (copy), withParameter (upval)
				SendBuildExperienceEventModule("CREATOR_CREDIT_CARD_CLICK", Granularity, withParameter(UseMemoResult, "action", SecondaryAction))
				OnSecondaryActionFunction()
			end, {
				Granularity,
				UseMemoResult,
				SecondaryAction,
				OnSecondaryActionFunction
			})
		}
	end
}