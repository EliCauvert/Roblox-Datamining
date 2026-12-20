local Parent = script:FindFirstAncestor("Components").Parent.Parent
local SignalsModule = require(Parent.Signals)

return function(Callback, Callback1, Callback2, Callback3, p1, Callback4)
	-- upvalues: SignalsModule (copy), Parent (copy)
	return SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), Callback1 (copy), Callback2 (copy), Callback3 (copy), Callback4 (copy), Parent (upval), p1 (copy)
		local CallbackResult = Callback(p2)
		local CallbackResult1 = Callback1(p2)
		local CallbackResult2 = Callback2(p2)
		local CallbackResult3 = Callback3(p2)
		
		return function(Config, Index)
			-- upvalues: Callback4 (upval), Parent (upval), p1 (upval), CallbackResult (copy), CallbackResult1 (copy), CallbackResult2 (copy), CallbackResult3 (copy)
			local CallbackResult4 = Callback4(Config)
			
			if Config == nil or CallbackResult4 == nil then
				return nil
			else
				local LocalAnalyticsData = {
					itemPosition = Index,
					itemComponentType = CallbackResult4,
					componentType = CallbackResult4
				}
				p1.itemImpressionsDatas[Index] = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder).buildAndValidateItemAnalyticsData(CallbackResult, Config.analyticsData, nil, LocalAnalyticsData, CallbackResult4, nil, Config)
				
				return {
					config = Config,
					sduiContext = CallbackResult,
					debugName = `{CallbackResult4}_{Index}`,
					extraLocalProps = {
						index = Index,
						selectionOrder = if CallbackResult1 or not CallbackResult2 then nil else CallbackResult2 + Index
					},
					localAnalyticsData = LocalAnalyticsData,
					inherited = CallbackResult3
				}
			end
		end
	end)
end