local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local NetworkingErrorSnackbarModule = require(Parent.HttpClient.networkingErrorSnackbar)
local NotInterestedAnalyticsModule = require(GameTile.NotInterestedAnalytics)
local NotInterestedFeedbackModule = require(GameTile.notInterestedFeedback)
local SendUserSignalModule = require(GameTile.sendUserSignal)

return function(p1): boolean
	-- upvalues: GetRuntimeHostFunction (copy), NotInterestedAnalyticsModule (copy), NetworkingErrorSnackbarModule (copy), Parent (copy), NotInterestedFeedbackModule (copy), SendUserSignalModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local AppPage = p1.appPage
	
	if AppPage then
		local UniverseId = p1.universeId
		local GetResult = require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get(p1.collectionId)
		local config = {
			universeId = UniverseId,
			collectionId = p1.collectionId,
			appPage = AppPage,
			placeId = p1.placeId,
			isSponsored = p1.isSponsored
		}
		GetResult.setGameHidden(UniverseId, true)
		RuntimeHost.showSnackbar({
			title = "Feature.GameDetails.Message.HelpImproveExperience",
			icon = "circle-minus",
			shouldShowCloseAffordance = true,
			dismissAfterSec = 5,
			action = {
				label = "Feature.GameDetails.Action.GiveFeedback",
				onActivated = function()
					-- upvalues: NotInterestedFeedbackModule (upval), config (copy)
					NotInterestedFeedbackModule.open(config)
				end
			}
		})
		SendUserSignalModule({
			signalType = "NotInterested",
			signalValueType = "Bool",
			universeId = UniverseId,
			isSponsored = p1.isSponsored,
			appPage = AppPage,
			collectionId = p1.collectionId,
			signalValue = { boolValue = true }
		}, function()
			-- upvalues: GetResult (copy), UniverseId (copy)
			GetResult.setGameHidden(UniverseId, false)
		end)
		
		return true
	else
		NotInterestedAnalyticsModule.logNotInterestedMissingAppPage()
		local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule(nil)
		
		if NetworkingErrorSnackbarModuleResult ~= nil then
			RuntimeHost.showSnackbar(NetworkingErrorSnackbarModuleResult)
		end
		return false
	end
end