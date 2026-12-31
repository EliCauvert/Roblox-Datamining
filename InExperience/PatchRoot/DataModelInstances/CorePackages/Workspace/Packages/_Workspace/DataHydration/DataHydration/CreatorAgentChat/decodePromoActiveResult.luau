local _ = require(script.Parent.types)

local function _(p1): boolean
	return typeof(p1) == "string" and DateTime.fromIsoDate(p1) ~= nil
end

return function(p1)
	if typeof(p1) ~= "table" then
		return nil, "promo/active result is not an object"
	end
	local Promo = p1.promo
	
	if typeof(Promo) ~= "table" then
		return { promo = nil }, nil
	end
	if typeof(Promo.promoId) == "string" and Promo.promoId ~= "" then
		local StartUtc = Promo.startUtc
		
		if typeof(StartUtc) == "string" and DateTime.fromIsoDate(StartUtc) ~= nil then
			local EndUtc = Promo.endUtc
			
			if typeof(EndUtc) == "string" and DateTime.fromIsoDate(EndUtc) ~= nil then
				return {
					promo = {
						promoId = Promo.promoId,
						startUtc = Promo.startUtc,
						endUtc = Promo.endUtc,
						seen = Promo.seen == true
					}
				}, nil
			end
		end
	end
	return { promo = nil }, nil
end