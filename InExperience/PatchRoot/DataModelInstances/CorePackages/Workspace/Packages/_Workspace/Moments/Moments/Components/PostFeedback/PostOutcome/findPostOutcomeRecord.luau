local _ = require(script:FindFirstAncestor("Moments").Parent.DataHydration.MomentsStoreTypes)

return function(List, CorrelationId)
	local Flag = false
	
	for _, value in List do
		if value.correlationId == CorrelationId then
			return value, true
		elseif value.correlationId ~= nil then
			Flag = true
		end
	end
	if Flag then
		return nil, false
	end
	local v1 = nil
	local Count = 0
	local v2 = nil
	local Count1 = 0
	
	for _, value1 in List do
		if value1.status ~= "Moderated" then
			if value1.publishedMoment == nil then
				v1 = value1
				Count += 1
			else
				v2 = value1
				Count1 += 1
			end
		end
	end
	if Count == 1 then
		return v1, false
	elseif Count == 0 and Count1 == 1 then
		return v2, false
	else
		return nil, false
	end
end