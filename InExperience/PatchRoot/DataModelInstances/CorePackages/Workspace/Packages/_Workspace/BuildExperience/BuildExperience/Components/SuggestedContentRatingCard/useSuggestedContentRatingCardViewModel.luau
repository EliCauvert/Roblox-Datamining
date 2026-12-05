local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildContentRatingModule = require(Parent.DataHydration.BuildContentRating)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ConfigurationActionTelemetryModule = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local RefreshPublishEligibilityModule = require(BuildExperience.utils.refreshPublishEligibility)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local Action = ConfigurationActionTelemetryModule.Action
local Context = ConfigurationActionTelemetryModule.Context
local FailureReason = ConfigurationActionTelemetryModule.FailureReason
local config = {
	stale = FailureReason.Stale,
	forbidden = FailureReason.Forbidden,
	error = FailureReason.RequestFailed
}

local function sendAcceptOutcome(UniverseId, p1, StatusCode)
	-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (copy), ConfigurationActionTelemetryModule (copy), Action (copy), Context (copy), config (copy)
	if not FFlagBuildExperienceActionOutcomeTelemetryModule then return end
	local config1 = { universeId = UniverseId }
	
	if p1 == "accepted" then
		ConfigurationActionTelemetryModule.sendSuccess(Action.AcceptSuggestedRating, config1, Context.SuggestedRatingCard)
		
		return
	else
		ConfigurationActionTelemetryModule.sendFailure(Action.AcceptSuggestedRating, config1, {
			reason = config[p1],
			error = { response = { statusCode = StatusCode } }
		}, Context.SuggestedRatingCard)
	end
end

return function(UniverseId)
	-- upvalues: BuildContentRatingModule (copy), ReactModule (copy), SignalsReactModule (copy), RefreshPublishEligibilityModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), ConfigurationActionTelemetryModule (copy), Action (copy), Context (copy), sendAcceptOutcome (copy)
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
	local IsReady: boolean = UseSignalStateResult2[UniverseId] ~= true and (UseSignalStateResult ~= nil and (UseSignalStateResult.state == "ready" or UseSignalStateResult.state == "applying"))
	
	return {
		displayName = if IsReady and UseSignalStateResult ~= nil then UseSignalStateResult.displayName else nil,
		isAccepting = UseSignalStateResult1[UniverseId] == true or UseSignalStateResult ~= nil and UseSignalStateResult.state == "applying",
		onAccept = ReactModule.useCallback(function()
			-- upvalues: UseSignalStateResult1 (copy), UniverseId (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), Context (upval), BuildContentRatingStore (copy), sendAcceptOutcome (upval)
			if UseSignalStateResult1[UniverseId] then return end
			if FFlagBuildExperienceActionOutcomeTelemetryModule then
				ConfigurationActionTelemetryModule.sendClick(Action.AcceptSuggestedRating, { universeId = UniverseId }, Context.SuggestedRatingCard)
			end
			BuildContentRatingStore.accept(UniverseId, function(p1, StatusCode)
				-- upvalues: sendAcceptOutcome (upval), UniverseId (upval)
				sendAcceptOutcome(UniverseId, p1, StatusCode)
			end)
		end, {
			BuildContentRatingStore,
			UniverseId,
			UseSignalStateResult1
		})
	}
end