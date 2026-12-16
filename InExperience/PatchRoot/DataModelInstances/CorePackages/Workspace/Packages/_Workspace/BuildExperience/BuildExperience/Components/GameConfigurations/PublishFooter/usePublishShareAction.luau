local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FriendsOnlyShareDialogModule = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local ConfigurationActionTelemetryModule = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local _ = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local SharePublishedExperienceModule = require(BuildExperience.utils.sharePublishedExperience)
local FFlagEnableShareSheet = SharedFlagsModule.FFlagEnableShareSheet
local SharePublishedExperienceFunction = SharePublishedExperienceModule.sharePublishedExperience
local UseSharePublishedExperienceFunction = SharePublishedExperienceModule.useSharePublishedExperience
local Action = ConfigurationActionTelemetryModule.Action
local Context = ConfigurationActionTelemetryModule.Context
local PrivacyType = UniverseConfigurationModule.PrivacyType

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseSharePublishedExperienceFunction (copy), ReactModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), FFlagEnableShareSheet (copy), SharePublishedExperienceFunction (copy), ConfigurationActionTelemetryModule (copy), Action (copy), Context (copy), PrivacyType (copy), FriendsOnlyShareDialogModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		linkCopied = LocalizationStringsModule.GAME_CONFIGURATION_LINK_COPIED,
		share = LocalizationStringsModule.GAME_CONFIGURATION_SHARE
	})
	local LinkCopied = UseLocalizationResult.linkCopied
	local Share = UseLocalizationResult.share
	local UseSharePublishedExperienceResult = UseSharePublishedExperienceFunction(p1.universeId)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local PlaceId = p1.placeId
	local ShowMessageFunction = p1.showMessage
	local HideMessageFunction = p1.hideMessage
	local Audience = p1.audience
	local UseMemoResult = if FFlagBuildExperienceActionOutcomeTelemetryModule then ReactModule.useMemo(function()
		-- upvalues: p1 (copy), PlaceId (copy)
		return {
			universeId = p1.universeId,
			placeId = PlaceId,
			conversationId = p1.sessionId
		}
	end, { p1.universeId, PlaceId, p1.sessionId }) else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PlaceId (copy), UseStateResult2 (copy), FFlagEnableShareSheet (upval), UseSharePublishedExperienceResult (copy), SharePublishedExperienceFunction (upval), LinkCopied (copy), ShowMessageFunction (copy)
		if PlaceId == nil then return end
		UseStateResult2(nil)
		
		if FFlagEnableShareSheet then
			UseSharePublishedExperienceResult(PlaceId)
			
			return
		end
		local SharePublishedExperienceResult = SharePublishedExperienceFunction(PlaceId)
		
		if SharePublishedExperienceResult ~= nil and SharePublishedExperienceResult.copiedToClipboard and LinkCopied ~= nil then
			ShowMessageFunction(LinkCopied)
		end
	end, {
		LinkCopied,
		PlaceId,
		ShowMessageFunction,
		UseSharePublishedExperienceResult
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	
	return {
		canShare = PlaceId ~= nil and (Audience ~= nil and Audience ~= PrivacyType.Private),
		action = {
			text = Share,
			onActivated = ReactModule.useCallback(function()
				-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult (copy), Context (upval), Audience (copy), HideMessageFunction (copy), PrivacyType (upval), UseStateResult2 (copy), UseResult (copy)
				if FFlagBuildExperienceActionOutcomeTelemetryModule then
					ConfigurationActionTelemetryModule.sendClick(Action.Share, UseMemoResult, Context.PublishSnackbar, { audience = tostring(Audience) })
				end
				HideMessageFunction()
				
				if Audience == PrivacyType.FriendsOnly then
					UseStateResult2("friends")
					
					return
				end
				if Audience == PrivacyType.Public then
					UseResult()
				end
			end, { Audience, HideMessageFunction, UseResult, UseMemoResult })
		},
		dialog = if UseStateResult == "friends" and Audience == PrivacyType.FriendsOnly then ReactModule.createElement(FriendsOnlyShareDialogModule, { onCancel = UseResult1, onShare = UseResult }) else nil,
		dismissPrompt = UseResult1
	}
end