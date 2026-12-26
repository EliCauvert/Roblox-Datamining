-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("InExperienceOffers").Types)

return function(p1, p2, OfferStatus)
	if p1 == nil then
		return nil
	end
	local v1 = p1[p2]
	
	if v1 == nil or OfferStatus == nil then
		return v1
	end
	local List = {}
	
	for _, Value in v1 do
		if Value.offerStatus == OfferStatus then
			table.insert(List, Value)
		end
	end
	return if #List > 0 then List else nil
end