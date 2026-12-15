local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CryoModule = require(Parent.Cryo)
local LaunchGameFunction = require(Parent.GameLaunch).LaunchGame
local FFlagDeferInExperienceRbxmDownload = require(Parent.SharedFlags).FFlagDeferInExperienceRbxmDownload
local FFlagLuaAppFixLaunchGameSourceParam = require(Parent.SharedFlags).FFlagLuaAppFixLaunchGameSourceParam
local FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch = require(Parent.SharedFlags).FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch
local FFlagSduiActionsInheritPageSource = require(Parent.SharedFlags).FFlagSduiActionsInheritPageSource
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local SduiReportGamePlayIntentFunction = require(Parent.SduiSharedContent).sduiReportGamePlayIntent
local LaunchUnlessNotPlayableFunction = require(Parent.GamePlayButton).LaunchUnlessNotPlayable
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local ExecuteActionFunction = SduiCoreSystemModule.executeAction
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue
local LaunchExperience = SduiActionType.LaunchExperience

local function launchExperience(PlaceId, UniverseId, LaunchSource, ExperienceJoinData, AnalyticsContext, SduiContext, p1)
	-- upvalues: SduiReportGamePlayIntentFunction (copy), FFlagLuaAppFixLaunchGameSourceParam (copy), LaunchGameFunction (copy), FFlagLuaAppPlayButtonShowedMaturityRating (copy)
	SduiReportGamePlayIntentFunction({
		sduiContext = SduiContext,
		analyticsContext = AnalyticsContext,
		universeId = tostring(UniverseId or ""),
		placeId = PlaceId
	})
	
	if FFlagLuaAppFixLaunchGameSourceParam then
		LaunchGameFunction(PlaceId, nil, ExperienceJoinData, nil, LaunchSource, nil, if FFlagLuaAppPlayButtonShowedMaturityRating then p1 else nil)
		
		return
	else
		LaunchGameFunction(PlaceId, LaunchSource, ExperienceJoinData, nil, nil, nil, if FFlagLuaAppPlayButtonShowedMaturityRating then p1 else nil)
	end
end

return function(p1, AnalyticsContext, SduiContext, _)
	-- upvalues: SduiErrorType (copy), LaunchExperience (copy), FFlagSduiActionsInheritPageSource (copy), GetActionTelemetryFieldValueFunction (copy), FFlagLuaAppPlayButtonShowedMaturityRating (copy), FFlagDeferInExperienceRbxmDownload (copy), CryoModule (copy), FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch (copy), launchExperience (copy), SduiActionType (copy), ExecuteActionFunction (copy), LaunchUnlessNotPlayableFunction (copy), SduiReportGamePlayIntentFunction (copy), FFlagLuaAppFixLaunchGameSourceParam (copy), LaunchGameFunction (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			name = LaunchExperience
		}, SduiContext.appPage)
		
		return
	end
	assert(ActionParams, "actionParams must exist")
	local PlaceId = ActionParams.placeId
	
	if PlaceId == nil then
		SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing placeId",
			propName = "placeId",
			name = LaunchExperience
		}, SduiContext.appPage)
		
		return
	end
	local UniverseId = ActionParams.universeId
	local LaunchSource = ActionParams.launchSource
	
	if FFlagSduiActionsInheritPageSource and (LaunchSource == nil or LaunchSource == "") then
		local LaunchSource1 = GetActionTelemetryFieldValueFunction(p1, AnalyticsContext, "launchSource")
		
		if LaunchSource1 == nil or LaunchSource1 == "" then
			LaunchSource1 = GetActionTelemetryFieldValueFunction(p1, AnalyticsContext, "channel")
		end
		LaunchSource = if LaunchSource1 == nil or LaunchSource1 == "" then nil else tostring(LaunchSource1)
	end
	local ExperienceJoinData = ActionParams.experienceJoinData
	local HasShownCompleteIarcRating = if FFlagLuaAppPlayButtonShowedMaturityRating then ActionParams.hasShownCompleteIarcRating else nil
	
	if FFlagDeferInExperienceRbxmDownload then
		ExperienceJoinData = CryoModule.Dictionary.join(ExperienceJoinData or {}, { universeId = UniverseId })
	end
	if not FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch then
		SduiReportGamePlayIntentFunction({
			sduiContext = SduiContext,
			analyticsContext = AnalyticsContext,
			universeId = tostring(UniverseId or ""),
			placeId = PlaceId
		})
		
		if FFlagLuaAppFixLaunchGameSourceParam then
			LaunchGameFunction(PlaceId, nil, ExperienceJoinData, nil, LaunchSource, nil, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
		else
			LaunchGameFunction(PlaceId, LaunchSource, ExperienceJoinData, nil, nil, nil, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
		end
	elseif ActionParams.checkPlayabilityBeforeLaunch == true then
		local function launch()
			-- upvalues: launchExperience (upval), PlaceId (copy), UniverseId (copy), LaunchSource (ref), ExperienceJoinData (ref), AnalyticsContext (copy), SduiContext (copy), FFlagLuaAppPlayButtonShowedMaturityRating (upval), HasShownCompleteIarcRating (copy)
			launchExperience(PlaceId, UniverseId, LaunchSource, ExperienceJoinData, AnalyticsContext, SduiContext, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
		end
		
		if UniverseId == nil then
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing universeId for checkPlayabilityBeforeLaunch",
				propName = "universeId",
				name = LaunchExperience
			}, SduiContext.appPage)
			launchExperience(PlaceId, UniverseId, LaunchSource, ExperienceJoinData, AnalyticsContext, SduiContext, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
			
			return
		end
		local Dependencies = SduiContext.dependencies
		
		if Dependencies.networking == nil then
			Dependencies.logger.reportError(SduiErrorType.GetNilDependencies, {
				message = "checkPlayabilityBeforeLaunch requires networking dependency",
				name = LaunchExperience
			}, SduiContext.appPage)
			launchExperience(PlaceId, UniverseId, LaunchSource, ExperienceJoinData, AnalyticsContext, SduiContext, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
			
			return
		else
			Dependencies.dispatch(LaunchUnlessNotPlayableFunction(Dependencies.networking, tostring(UniverseId), launch, function()
				-- upvalues: SduiActionType (upval), ActionParams (copy), ExecuteActionFunction (upval), AnalyticsContext (copy), SduiContext (copy)
				ExecuteActionFunction({
					actionType = SduiActionType.OpenGameDetails,
					actionParams = ActionParams
				}, AnalyticsContext, SduiContext)
			end))
			
			return
		end
	else
		launchExperience(PlaceId, UniverseId, LaunchSource, ExperienceJoinData, AnalyticsContext, SduiContext, if FFlagLuaAppPlayButtonShowedMaturityRating then HasShownCompleteIarcRating else nil)
	end
end