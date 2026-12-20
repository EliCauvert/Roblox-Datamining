local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ShowCloseOnlyAlertModule = require(Parent.Host.showCloseOnlyAlert)
local WebViewsSupportedModule = require(Parent.Host.webViewsSupported)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PromiseModule = require(Parent.Promise)
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local GamePlayButtonErrorsModule = require(GamePlayButton.Generated.GamePlayButtonErrors)
local GamePlayButtonRequestsModule = require(GamePlayButton.Generated.GamePlayButtonRequests)
local OpenPlayButtonAmpWizardModule = require(GamePlayButton.openPlayButtonAmpWizard)
local PlayButtonDataModule = require(GamePlayButton.playButtonData)
local StubSurfacesModule = require(GamePlayButton.stubSurfaces)
local config = {
	title = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Title",
	body = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Body",
	button = "Feature.ExperienceDetails.RestrictedUnplayableModal.Action.Ok",
	isLocalized = false
}
local config1 = {
	title = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Title",
	body = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Body",
	button = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Action.Ok",
	isLocalized = false
}

local function _(p1, p2, UpsellName, PlayabilityStatus)
	-- upvalues: GamePlayButtonAnalyticsModule (copy)
	GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
		universeId = p1.universeId,
		upsellName = UpsellName,
		playabilityStatus = PlayabilityStatus,
		pageName = p2.pageName
	})
end

local function parseMapping(Text: string)
	-- upvalues: GamePlayButtonErrorsModule (copy)
	local t = {}
	
	if Text == "" then
		return t
	end
	for _, value in string.split(Text, ",") do
		local Parts = string.split(value, "=")
		
		if #Parts ~= 2 or Parts[1] == "" or Parts[2] == "" then
			GamePlayButtonErrorsModule.report("parentalControls", `Error parsing content maturity mapping string {Text}, error is: Invalid content maturity mapping string {Text}`, {
				source = "ExperienceParentalControlsUpsellContentMaturityMappingParsingError",
				muted = true
			})
			
			return {}
		end
		t[Parts[1]] = Parts[2]
	end
	return t
end

local function refetchPlayability(UniverseId)
	-- upvalues: Parent (copy)
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().refetch(UniverseId):catch(function() end)
end

local _ = function(): boolean
	-- upvalues: GetRuntimeHostFunction (copy)
	return GetRuntimeHostFunction().experiments.policy("shouldShowVpcPlayButtonUpsells", false) == true
end

return {
	runParentalControls = function(p1, p2, _)
		-- upvalues: GamePlayButtonAnalyticsModule (copy), GetRuntimeHostFunction (copy), PromiseModule (copy), GamePlayButtonRequestsModule (copy), PlayButtonDataModule (copy), GamePlayButtonErrorsModule (copy), parseMapping (copy), HostFlagsModule (copy), ShowCloseOnlyAlertModule (copy), config (copy), WebViewsSupportedModule (copy), config1 (copy), StubSurfacesModule (copy), refetchPlayability (copy), OpenPlayButtonAmpWizardModule (copy)
		local function _(UpsellName)
			-- upvalues: p1 (copy), p2 (copy), GamePlayButtonAnalyticsModule (upval)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
				universeId = p1.universeId,
				upsellName = UpsellName,
				pageName = p2.pageName
			})
		end
		
		local function launch(): string
			-- upvalues: p1 (copy), p2 (copy), GamePlayButtonAnalyticsModule (upval)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
				universeId = p1.universeId,
				pageName = p2.pageName
			})
			
			return "continue"
		end
		
		if GetRuntimeHostFunction().experiments.policy("shouldShowVpcPlayButtonUpsells", false) == true then
			local UniverseId = p1.universeId
			
			return GamePlayButtonRequestsModule.GetUserSettingsAndOptions():andThen(function(Result): string
				-- upvalues: PlayButtonDataModule (upval), UniverseId (copy), GamePlayButtonErrorsModule (upval), p1 (copy), p2 (copy), GamePlayButtonAnalyticsModule (upval), parseMapping (upval), HostFlagsModule (upval), ShowCloseOnlyAlertModule (upval), config (upval), WebViewsSupportedModule (upval), config1 (upval), StubSurfacesModule (upval), refetchPlayability (upval), OpenPlayButtonAmpWizardModule (upval)
				local ContentAgeRestriction = Result.contentAgeRestriction
				local ContentMaturityResult = PlayButtonDataModule.contentMaturity(false, UniverseId)
				
				if ContentAgeRestriction == nil or ContentMaturityResult == nil then
					GamePlayButtonErrorsModule.report("parentalControls", `Unknown content maturity rating {ContentMaturityResult} or age restriction setting {ContentAgeRestriction} for Contextual Parental Controls upsell on play button click`, {
						source = "ExperienceParentalControlsUpsellUnknownContentMaturityRating",
						muted = true
					})
					GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
						upsellName = "GameLaunch",
						playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
						universeId = p1.universeId,
						pageName = p2.pageName
					})
					
					return "continue"
				end
				local ParseMappingResultEntry = parseMapping(HostFlagsModule().FStringLuaAppUpsellMaturityRatingToSettingMapping)[ContentMaturityResult]
				
				if ParseMappingResultEntry == nil then
					GamePlayButtonAnalyticsModule.sendExperienceParentalControlsUpsellUnexpectedContentMaturityRating({
						eventName = GamePlayButtonAnalyticsModule.experienceParentalControlsUpsellUnexpectedContentMaturityRatingConfig().eventName,
						contentMaturityRating = ContentMaturityResult,
						universeId = UniverseId
					})
					GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
						upsellName = "GameLaunch",
						playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
						universeId = p1.universeId,
						pageName = p2.pageName
					})
					
					return "continue"
				end
				local v1 = nil
				
				for _, option in ContentAgeRestriction.options do
					if option and option.option and option.option.optionValue == ParseMappingResultEntry then
						v1 = option
						break
					end
				end
				if v1 == nil then
					ShowCloseOnlyAlertModule(config)
					GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
						upsellName = "RestrictedUnplayableOptionNotFound",
						playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
						universeId = p1.universeId,
						pageName = p2.pageName
					})
					
					return "stop"
				end
				local Requirement = v1.requirement
				local v2 = "stop"
				
				if Requirement == "SelfUpdateSetting" then
					if WebViewsSupportedModule(false) then
						StubSurfacesModule.open("AccountSettingsUpsell", function()
							-- upvalues: refetchPlayability (upval), UniverseId (upval)
							refetchPlayability(UniverseId)
						end)
					else
						ShowCloseOnlyAlertModule(config1)
					end
				elseif Requirement == "ParentalConsent" then
					OpenPlayButtonAmpWizardModule("approveFromParentalControls", UniverseId, p2.pageName)
				elseif Requirement == "ContentAgeRestrictionVerification" then
					OpenPlayButtonAmpWizardModule("ageCheckFromParentalControls", UniverseId, p2.pageName)
				else
					GamePlayButtonErrorsModule.report("parentalControls", `Unknown requirement {Requirement} for ContentAgeRestriction option {v1} on play button click`, {
						source = "ExperienceParentalControlsUnknownUpsellRequirement",
						muted = true
					})
					v2 = "continue"
				end
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
					universeId = p1.universeId,
					upsellName = Requirement or "GameLaunch",
					pageName = p2.pageName
				})
				
				return v2
			end, launch)
		else
			local ResolveFunction = PromiseModule.resolve
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls",
				universeId = p1.universeId,
				pageName = p2.pageName
			})
			
			return ResolveFunction("continue")
		end
	end,
	runApproval = function(p3, p4, _)
		-- upvalues: GetRuntimeHostFunction (copy), GamePlayButtonAnalyticsModule (copy), PromiseModule (copy), OpenPlayButtonAmpWizardModule (copy)
		if GetRuntimeHostFunction().experiments.policy("shouldShowVpcPlayButtonUpsells", false) == true then
			OpenPlayButtonAmpWizardModule("approve", p3.universeId, p4.pageName)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "ParentApprovedExperience",
				playabilityStatus = "ContextualPlayabilityRequireParentApproval",
				universeId = p3.universeId,
				pageName = p4.pageName
			})
			
			return PromiseModule.resolve("stop")
		else
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				playabilityStatus = "ContextualPlayabilityRequireParentApproval",
				universeId = p3.universeId,
				pageName = p4.pageName
			})
			
			return PromiseModule.resolve("continue")
		end
	end
}