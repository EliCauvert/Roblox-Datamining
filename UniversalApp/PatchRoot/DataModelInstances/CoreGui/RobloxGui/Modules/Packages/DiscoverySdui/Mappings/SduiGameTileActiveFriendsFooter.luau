local ExecuteActionModule = require(script:FindFirstAncestor("DiscoverySdui").Parent.SduiBuilder.executeAction)

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: ExecuteActionModule (copy)
		local PropsResult = p1.props(p2)
		local SduiContextResult = p1.sduiContext(p2)
		local AnalyticsContext = PropsResult.analyticsContext
		local PlaceId = PropsResult.placeId
		local UniverseId = PropsResult.universeId
		local OnActivated = PropsResult.onActivated
		
		return {
			universeId = UniverseId,
			maxAvatars = PropsResult.maxAvatars,
			shouldShowPresenceDot = PropsResult.showPresenceDot,
			textFormatOne = PropsResult.textFormatOne,
			textFormatTwo = PropsResult.textFormatTwo,
			textFormatMany = PropsResult.textFormatMany,
			onActivated = if OnActivated == nil then if SduiContextResult and AnalyticsContext then function()
				-- upvalues: ExecuteActionModule (upval), PlaceId (copy), UniverseId (copy), AnalyticsContext (copy), SduiContextResult (copy)
				ExecuteActionModule({
					actionType = "OpenJoinFriends",
					actionParams = { placeId = PlaceId, universeId = UniverseId }
				}, AnalyticsContext, SduiContextResult, nil)
			end else nil else OnActivated,
			anchorPoint = PropsResult.anchorPoint,
			automaticSize = PropsResult.automaticSize,
			layoutOrder = PropsResult.layoutOrder,
			position = PropsResult.position,
			size = PropsResult.size,
			textIconGap = PropsResult.textIconGap,
			zIndex = PropsResult.zIndex,
			testId = PropsResult.testId
		}
	end
})