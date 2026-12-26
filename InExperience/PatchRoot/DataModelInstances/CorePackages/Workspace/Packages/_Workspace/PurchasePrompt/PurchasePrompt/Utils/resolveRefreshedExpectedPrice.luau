-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(p1, p2, CollectibleItemInstanceId, Days)
	local Price = nil
	
	if CollectibleItemInstanceId and CollectibleItemInstanceId ~= "" then
		if p2 ~= nil and p2.data ~= nil then
			for _, Entry in ipairs(p2.data) do
				if Entry.collectibleItemInstanceId == CollectibleItemInstanceId then
					Price = Entry.price
					break
				end
			end
		end
		if Price == nil and p1 ~= nil then
			Price = p1.lowestResalePrice
			
			return Price
		end
	elseif Days and Days ~= 0 then
		if p1 ~= nil and p1.timedOptions then
			for _, TimedOption in ipairs(p1.timedOptions) do
				if TimedOption.days == Days then
					Price = TimedOption.price
					
					return Price
				end
			end
			return Price
		end
	elseif p1 ~= nil then
		Price = p1.price
	end
	return Price
end