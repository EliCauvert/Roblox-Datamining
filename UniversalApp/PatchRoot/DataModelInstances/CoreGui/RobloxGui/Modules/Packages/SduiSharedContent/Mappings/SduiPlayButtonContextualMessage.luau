local PlayButtonInputsModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.SduiSharedContent.playButtonInputs)

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: PlayButtonInputsModule (copy)
		local PropsResult = p1.props(p2)
		
		if PropsResult.universeId == nil then
			return nil
		else
			local SduiContext = PropsResult.sduiContext
			
			return {
				universeId = tostring(PropsResult.universeId),
				fetchDelaySec = PropsResult.fetchDelayInSeconds or PlayButtonInputsModule.defaultFetchDelaySec,
				layoutOrder = PropsResult.layoutOrder,
				pageContext = if SduiContext and SduiContext.appPage then SduiContext.appPage else "",
				scrollViewPositionChangedSignal = p1.inherited(p2).impressionsRequest or nil
			}
		end
	end
})