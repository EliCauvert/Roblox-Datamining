local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local NetworkingErrorSnackbarModule = require(Parent.HttpClient.networkingErrorSnackbar)
local NotInterestedAnalyticsModule = require(GameTile.NotInterestedAnalytics)
local SendUserSignalModule = require(GameTile.sendUserSignal)

return function(p1): boolean
	-- upvalues: GetRuntimeHostFunction (copy), NotInterestedAnalyticsModule (copy), NetworkingErrorSnackbarModule (copy), Parent (copy), SendUserSignalModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local AppPage = p1.appPage
	
	if AppPage then
		local CollectionId = p1.collectionId or ""
		local GetResult = require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get(CollectionId)
		GetResult.setGameHidden(p1.universeId, false)
		
		if p1.onOptimisticUnhide then
			p1.onOptimisticUnhide()
		end
		SendUserSignalModule({
			signalType = "NotInterested",
			signalValueType = "Bool",
			universeId = p1.universeId,
			isSponsored = p1.isSponsored,
			appPage = AppPage,
			collectionId = CollectionId,
			signalValue = { boolValue = false }
		}, function()
			-- upvalues: GetResult (copy), p1 (copy)
			GetResult.setGameHidden(p1.universeId, true)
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