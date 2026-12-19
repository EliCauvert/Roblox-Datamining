local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TwoByOneTileTelemetryModule = require(Parent.SponsoredTile.Generated.TwoByOneTileTelemetry)
local TwoByOneTileTypeModule = require(script.Parent.twoByOneTileType)

local function _(_) end

return function(Callback)
	-- upvalues: Parent (copy), TwoByOneTileTelemetryModule (copy), TwoByOneTileTypeModule (copy)
	return function(ClickoutUrl)
		-- upvalues: Callback (copy), Parent (upval), TwoByOneTileTelemetryModule (upval), TwoByOneTileTypeModule (upval)
		local CallbackResult = Callback()
		
		if CallbackResult ~= nil then
			require(Parent.DiscoveryAnalytics.Generated.DiscoveryAnalyticsRequests).sendRecordSponsoredGameClick({ code = CallbackResult })
		end
		if CallbackResult ~= nil and CallbackResult ~= "" then
			TwoByOneTileTelemetryModule.sendAdClickout({
				encryptedTrackingData = CallbackResult,
				tileType = TwoByOneTileTypeModule,
				clickoutUrl = ClickoutUrl
			})
		end
	end
end