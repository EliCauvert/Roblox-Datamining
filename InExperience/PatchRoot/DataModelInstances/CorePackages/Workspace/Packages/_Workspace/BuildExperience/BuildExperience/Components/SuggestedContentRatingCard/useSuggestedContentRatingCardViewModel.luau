-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildContentRatingModule = require(Parent.DataHydration.BuildContentRating)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ConfigurationActionTelemetryModule = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local RefreshPublishEligibilityModule = require(BuildExperience.utils.refreshPublishEligibility)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local Action = ConfigurationActionTelemetryModule.Action
local Context = ConfigurationActionTelemetryModule.Context
local FailureReason = ConfigurationActionTelemetryModule.FailureReason
local Data = {
	stale = FailureReason.Stale,
	forbidden = FailureReason.Forbidden,
	error = FailureReason.RequestFailed
}
local T = {}

local function startAcceptTelemetry(UniverseId)
	-- upvalues: T (copy), ConfigurationActionTelemetryModule (copy), Action (copy), Context (copy), Data (copy)
	local Data1 = { universeId = UniverseId }
	local A = (T[UniverseId] or 0) + 1
	T[UniverseId] = A
	local ClockTime = os.clock()
	ConfigurationActionTelemetryModule.sendClick(Action.AcceptSuggestedRating, Data1, Context.SuggestedRatingCard, { attempt = tostring(A) })
	
	return function(p1, StatusCode)
		-- upvalues: A (copy), ClockTime (copy), T (upval), UniverseId (copy), ConfigurationActionTelemetryModule (upval), Action (upval), Data1 (copy), Context (upval), Data (upval)
		local Data2 = {
			attempt = tostring(A),
			elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000)))))
		}
		
		if p1 == "accepted" then
			T[UniverseId] = nil
			ConfigurationActionTelemetryModule.sendSuccess(Action.AcceptSuggestedRating, Data1, Context.SuggestedRatingCard, Data2)
		else
			ConfigurationActionTelemetryModule.sendFailure(Action.AcceptSuggestedRating, Data1, {
				reason = Data[p1],
				error = { response = { statusCode = StatusCode } }
			}, Context.SuggestedRatingCard, Data2)
		end
	end
end

return function(UniverseId)
	-- upvalues: BuildContentRatingModule (copy), ReactModule (copy), SignalsReactModule (copy), RefreshPublishEligibilityModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), startAcceptTelemetry (copy), SendBuildExperienceEventModule (copy), ConfigurationActionTelemetryModule (copy)
	local BuildContentRatingStore = BuildContentRatingModule.getBuildContentRatingStore(false)
	ReactModule.useEffect(function()
		-- upvalues: BuildContentRatingStore (copy), UniverseId (copy)
		local WatchResult = BuildContentRatingStore.watch(UniverseId)
		
		return function()
			-- upvalues: WatchResult (copy), BuildContentRatingStore (upval), UniverseId (upval)
			WatchResult()
			BuildContentRatingStore.refresh(UniverseId)
		end
	end, { BuildContentRatingStore, UniverseId })
	local UseSignalStateResult = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
		-- upvalues: BuildContentRatingStore (copy), UniverseId (copy)
		return BuildContentRatingStore.getRating(UniverseId)
	end, { BuildContentRatingStore, UniverseId }).data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(BuildContentRatingStore.getIsAccepting)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(BuildContentRatingStore.getIsForbidden)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), BuildContentRatingStore (copy), UniverseId (copy), RefreshPublishEligibilityModule (upval)
		if UseSignalStateResult ~= nil and UseSignalStateResult.state == "applied" and BuildContentRatingStore.takeAppliedAfterAccept(UniverseId) then
			RefreshPublishEligibilityModule(UniverseId)
		end
	end, {
		UseSignalStateResult,
		BuildContentRatingStore,
		UniverseId
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult1 (copy), UniverseId (copy), BuildContentRatingStore (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), startAcceptTelemetry (upval)
		if not UseSignalStateResult1[UniverseId] then
			BuildContentRatingStore.accept(UniverseId, if FFlagBuildExperienceActionOutcomeTelemetryModule then startAcceptTelemetry(UniverseId) else nil)
		end
	end, {
		BuildContentRatingStore,
		UniverseId,
		UseSignalStateResult1
	})
	local IsReady: boolean = UseSignalStateResult2[UniverseId] ~= true and (UseSignalStateResult ~= nil and (UseSignalStateResult.state == "ready" or UseSignalStateResult.state == "applying"))
	
	if FFlagBuildExperienceActionOutcomeTelemetryModule then
		local State = if IsReady and UseSignalStateResult ~= nil then UseSignalStateResult.state else nil
		local UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: State (copy), UseRefResult (copy), UniverseId (copy), SendBuildExperienceEventModule (upval), ConfigurationActionTelemetryModule (upval)
			if State ~= nil and UseRefResult.current ~= UniverseId then
				UseRefResult.current = UniverseId
				SendBuildExperienceEventModule("SUGGESTED_RATING_CARD_SHOWN", { universeId = UniverseId }, {
					state = State,
					isInExperience = ConfigurationActionTelemetryModule.getIsInExperience()
				})
			end
		end, { State, UniverseId })
	end
	return {
		displayName = if IsReady and UseSignalStateResult ~= nil then UseSignalStateResult.displayName else nil,
		isAccepting = UseSignalStateResult1[UniverseId] == true or UseSignalStateResult ~= nil and UseSignalStateResult.state == "applying",
		onAccept = UseResult
	}
end