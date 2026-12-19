local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local ExecuteActionModule = require(Parent.SduiBuilder.executeAction)
local GamePlayIntentFromAnalyticsModule = require(Parent.SduiSharedContent.gamePlayIntentFromAnalytics)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiBuilder.getSduiCapabilities)().isEnabled("CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK")
end

return {
	handle = function(ActionParams, p1, p2, _, _)
		-- upvalues: Parent (copy), SduiErrorType (copy), SduiActionTypeModule (copy), GamePlayIntentFromAnalyticsModule (copy), ExecuteActionModule (copy)
		local PlaceId = ActionParams.placeId
		local UniverseId = ActionParams.universeId
		local CAPABILITYSUPPORTSLAUNCHEXPERIENCEPLAYABILITYCHECK = ActionParams.checkPlayabilityBeforeLaunch == true and require(Parent.SduiBuilder.getSduiCapabilities)().isEnabled("CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK")
		
		if CAPABILITYSUPPORTSLAUNCHEXPERIENCEPLAYABILITYCHECK and UniverseId == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing universeId for checkPlayabilityBeforeLaunch",
				propName = "universeId",
				name = SduiActionTypeModule.LaunchExperience
			}, p2.appPage)
			CAPABILITYSUPPORTSLAUNCHEXPERIENCEPLAYABILITYCHECK = false
		end
		local GamePlayIntentFromAnalyticsModuleResult = GamePlayIntentFromAnalyticsModule(p2, p1, { placeId = PlaceId })
		require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).get().press({
			state = "Playable",
			source = "action",
			universeId = tostring(UniverseId or ""),
			placeId = PlaceId,
			eventContext = GamePlayIntentFromAnalyticsModuleResult.eventContext,
			launchSource = ActionParams.launchSource,
			joinData = ActionParams.experienceJoinData,
			gamePlayIntent = GamePlayIntentFromAnalyticsModuleResult,
			checkPlayabilityBeforeLaunch = CAPABILITYSUPPORTSLAUNCHEXPERIENCEPLAYABILITYCHECK,
			onNotPlayable = function()
				-- upvalues: ExecuteActionModule (upval), SduiActionTypeModule (upval), ActionParams (copy), p1 (copy), p2 (copy)
				ExecuteActionModule({
					actionType = SduiActionTypeModule.OpenGameDetails,
					actionParams = ActionParams
				}, p1, p2, nil)
			end
		})
	end
}