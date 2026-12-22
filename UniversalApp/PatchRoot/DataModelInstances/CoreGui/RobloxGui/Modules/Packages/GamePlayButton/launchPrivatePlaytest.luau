local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local PlaytestUnlockUpsellModule = require(GamePlayButton.playtestUnlockUpsell)
local StubSurfacesModule = require(GamePlayButton.stubSurfaces)

return function(p1, PageName)
	-- upvalues: GamePlayButtonAnalyticsModule (copy), Parent (copy), StubSurfacesModule (copy), PlaytestUnlockUpsellModule (copy)
	local function _(UpsellName, PlayabilityStatus)
		-- upvalues: GamePlayButtonAnalyticsModule (upval), p1 (copy), PageName (copy)
		GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
			universeId = p1.universeId,
			upsellName = UpsellName,
			playabilityStatus = PlayabilityStatus,
			pageName = PageName
		})
	end
	
	local _ = function(p2)
		-- upvalues: Parent (upval), p1 (copy)
		require(Parent.DiscoveryAnalytics.PlayIntentAnalytics).logInvalidPlayIntent(p1.eventContext, {
			playButtonState = "Playtest",
			universeId = p1.universeId,
			playabilityStatus = p2 or "None"
		})
	end
	
	local function handle(PrivatePlaytestInfo)
		-- upvalues: Parent (upval), p1 (copy), StubSurfacesModule (upval), PlaytestUnlockUpsellModule (upval), GamePlayButtonAnalyticsModule (upval), PageName (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		
		if PrivatePlaytestInfo == nil then
			require(Parent.DiscoveryAnalytics.PlayIntentAnalytics).logInvalidPlayIntent(p1.eventContext, {
				playButtonState = "Playtest",
				playabilityStatus = "None",
				universeId = p1.universeId
			})
			
			return
		end
		if not PrivatePlaytestInfo.isPlayable then
			local PlayabilityStatus = PrivatePlaytestInfo.playabilityStatus
			local Type = PlaytestUnlockUpsellModule.getType(PlayabilityStatus)
			
			if Type == "AgeVerification" then
				StubSurfacesModule.open("AmpWizard")
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "AgeCheckRequired",
					universeId = p1.universeId,
					playabilityStatus = PlayabilityStatus,
					pageName = PageName
				})
				
				return
			end
			if Type == "UpdatePlaytestSettings" then
				StubSurfacesModule.open("UpdatePlaytestSettingsUpsell")
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "UpdatePlaytestSettings",
					universeId = p1.universeId,
					playabilityStatus = PlayabilityStatus,
					pageName = PageName
				})
				
				return
			end
			if Type == "TrustedFriends" then
				StubSurfacesModule.open("TrustedFriendsUpsell")
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "TrustedFriendRequired",
					universeId = p1.universeId,
					playabilityStatus = PlayabilityStatus,
					pageName = PageName
				})
				
				return
			else
				require(Parent.DiscoveryAnalytics.PlayIntentAnalytics).logInvalidPlayIntent(p1.eventContext, {
					playButtonState = "Playtest",
					universeId = p1.universeId,
					playabilityStatus = PlayabilityStatus or "None"
				})
				
				return
			end
		elseif p1.placeId == nil or tonumber(p1.placeId) == nil then
			DiscoveryEventErrorAnalyticsModule.reportError("PlaytestLaunchMissingPlaceId", `Cannot launch private Playtest without a valid placeId for universeId {p1.universeId}`)
			
			return
		else
			StubSurfacesModule.open("PlaytestLaunch")
		end
	end
	
	local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get()
	local DataResult = GetResult.get(p1.universeId).data(false)
	GetResult.refetch(p1.universeId):andThen(function(Result)
		-- upvalues: handle (copy)
		handle(if Result then Result.privatePlaytestInfo else nil)
	end, function()
		-- upvalues: handle (copy), DataResult (copy)
		handle(if DataResult then DataResult.privatePlaytestInfo else nil)
	end)
end