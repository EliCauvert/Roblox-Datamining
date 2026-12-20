local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local PromiseModule = require(GamePlayButton.Parent.Promise)
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local CloudClientOfferModule = require(GamePlayButton.cloudClientOffer)
local StubSurfacesModule = require(GamePlayButton.stubSurfaces)

return {
	name = "CloudClientOffer",
	applies = function(p1, p2): boolean
		return p1.source ~= "action" and (not p2.hasShownUpsell and p2.launchPlaceId ~= nil)
	end,
	run = function(p1, p2)
		-- upvalues: PromiseModule (copy), CloudClientOfferModule (copy), StubSurfacesModule (copy), GamePlayButtonAnalyticsModule (copy)
		return PromiseModule.new(function(Callback1, _, Callback: (any) -> ())
			-- upvalues: CloudClientOfferModule (upval), p2 (copy), StubSurfacesModule (upval), GamePlayButtonAnalyticsModule (upval), p1 (copy)
			Callback((CloudClientOfferModule.request(p2.launchPlaceId, function(p3)
				-- upvalues: p2 (upval), Callback1 (copy)
				if p3.kind == "Stream" and p3.offer ~= nil then
					p2.cloudClientReservation = {
						reservationToken = p3.offer.reservationToken,
						offerKind = p3.offer.kind
					}
					Callback1("continue")
					
					return
				end
				if p3.kind == "Local" then
					Callback1("continue")
				end
			end, function(p3)
				-- upvalues: StubSurfacesModule (upval), GamePlayButtonAnalyticsModule (upval), p1 (upval), p2 (upval), Callback1 (copy)
				StubSurfacesModule.open("CloudClientOffer")
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					universeId = p1.universeId,
					upsellName = p3.kind,
					playabilityStatus = p2.playabilityStatus,
					pageName = p2.pageName
				})
				Callback1("stop")
			end)))
		end)
	end
}