-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script:FindFirstAncestor("Moments").Parent.DataHydration.MomentsStoreTypes)

return function(List, CorrelationId)
	local Flag = false
	
	for _, Value in List do
		if Value.correlationId == CorrelationId then
			return Value, true
		elseif Value.correlationId ~= nil then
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
	
	for _, Value in List do
		if Value.status ~= "Moderated" then
			if Value.publishedMoment == nil then
				v1 = Value
				Count += 1
			else
				v2 = Value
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