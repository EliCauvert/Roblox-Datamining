local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local NetworkingErrorSnackbarModule = require(Parent.HttpClient.networkingErrorSnackbar)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local NotInterestedAnalyticsModule = require(GameTile.NotInterestedAnalytics)
local GameTileRequestsModule = require(GameTile.Generated.GameTileRequests)

return function(p1, Callback)
	-- upvalues: GetRuntimeHostFunction (copy), SessionsModule (copy), GameTileRequestsModule (copy), NetworkingErrorSnackbarModule (copy), NotInterestedAnalyticsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	
	return GameTileRequestsModule.PostUserSignal({
		userSignalEvents = {
			{
				signalValue = p1.signalValue,
				timestampMs = tostring(RuntimeHost.clock.wallTimeMillis()),
				signalValueType = p1.signalValueType,
				signalEntity = {
					id = p1.universeId,
					assetType = if p1.isSponsored then "SponsoredGame" else "Game",
					signalOrigin = {
						productSurface = p1.appPage,
						topicId = p1.collectionId,
						subIds = { p1.collectionId }
					}
				},
				signalType = p1.signalType,
				omniSessionId = SessionsModule.homePageSessionInfo.metadata.omniSessionId.get()
			}
		}
	}):catch(function(Err)
		-- upvalues: Callback (copy), NetworkingErrorSnackbarModule (upval), RuntimeHost (copy), NotInterestedAnalyticsModule (upval)
		if Callback then
			Callback()
		end
		local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule(Err)
		
		if NetworkingErrorSnackbarModuleResult ~= nil then
			RuntimeHost.showSnackbar(NetworkingErrorSnackbarModuleResult)
		end
		NotInterestedAnalyticsModule.logNotInterestedUserSignalFailed()
	end)
end