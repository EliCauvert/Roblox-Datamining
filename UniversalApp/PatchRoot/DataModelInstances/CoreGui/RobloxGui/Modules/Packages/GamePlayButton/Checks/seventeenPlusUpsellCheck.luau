local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local OpenPlayButtonAmpWizardModule = require(GamePlayButton.openPlayButtonAmpWizard)
local ParentalControlsCheckModule = require(script.Parent.parentalControlsCheck)
local config = {
	ContextualPlayabilityUnverifiedSeventeenPlusUser = true,
	ContextualPlayabilityAgeCheckRequired = true,
	ContextualPlayabilityAgeRecommendationParentalControls = true,
	ContextualPlayabilityRequireParentApproval = true
}

return {
	name = "SeventeenPlus",
	applies = function(p1, p2): boolean
		-- upvalues: config (copy)
		return p1.source ~= "action" and (not p2.isAfterVoiceUpsell and (p2.playabilityStatus ~= nil and config[p2.playabilityStatus] == true))
	end,
	run = function(p1, p2, p3)
		-- upvalues: GamePlayButtonAnalyticsModule (copy), Parent (copy), OpenPlayButtonAmpWizardModule (copy), ParentalControlsCheckModule (copy)
		local function _(UpsellName)
			-- upvalues: GamePlayButtonAnalyticsModule (upval), p1 (copy), p2 (copy)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				universeId = p1.universeId,
				upsellName = UpsellName,
				playabilityStatus = p2.playabilityStatus,
				pageName = p2.pageName
			})
		end
		
		return require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().refetch(p1.universeId):andThen(function(Result)
			-- upvalues: OpenPlayButtonAmpWizardModule (upval), p1 (copy), p2 (copy), GamePlayButtonAnalyticsModule (upval), ParentalControlsCheckModule (upval), p3 (copy)
			local PlayabilityStatus = if Result then Result.playabilityStatus else nil
			
			if PlayabilityStatus == "ContextualPlayabilityUnverifiedSeventeenPlusUser" or PlayabilityStatus == "ContextualPlayabilityAgeCheckRequired" then
				OpenPlayButtonAmpWizardModule("ageCheck", p1.universeId, p2.pageName)
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "AgeCheckRequired",
					universeId = p1.universeId,
					playabilityStatus = p2.playabilityStatus,
					pageName = p2.pageName
				})
				
				return "stop"
			elseif PlayabilityStatus == "ContextualPlayabilityAgeRecommendationParentalControls" then
				return ParentalControlsCheckModule.runParentalControls(p1, p2, p3)
			elseif PlayabilityStatus == "ContextualPlayabilityRequireParentApproval" then
				return ParentalControlsCheckModule.runApproval(p1, p2, p3)
			else
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "GameLaunch",
					universeId = p1.universeId,
					playabilityStatus = p2.playabilityStatus,
					pageName = p2.pageName
				})
				
				return "continue"
			end
		end, function(): string
			-- upvalues: GamePlayButtonAnalyticsModule (upval), p1 (copy), p2 (copy)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				universeId = p1.universeId,
				playabilityStatus = p2.playabilityStatus,
				pageName = p2.pageName
			})
			
			return "continue"
		end)
	end
}