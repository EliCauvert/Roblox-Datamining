local _ = require(script.Parent.types)

return {
	hasReasons = function(p1): boolean
		return p1 ~= nil and (p1.reasonsVersion ~= nil and p1.reasonsVersion >= 1)
	end,
	hasRating = function(p1): boolean
		return p1.reasons ~= nil and table.find(p1.reasons, "content_rating") ~= nil
	end,
	showsDot = function(p1, p2, p3): boolean
		local Reasons = p1.reasons
		
		if Reasons == nil then
			return not p2
		end
		for _, reason in Reasons do
			if reason == "content_rating" then
				if p3 then
					return true
				end
			elseif not p2 then
				return true
			end
		end
		return false
	end,
	anyShowsDot = function(List, UniverseId, p4): boolean
		local NoIsUniverseIdMatch = nil
		for _, value in List do
			local IsUniverseIdMatch = value.universeId == UniverseId
			local Reasons = value.reasons
			
			if Reasons == nil then
				NoIsUniverseIdMatch = not IsUniverseIdMatch
			else
				NoIsUniverseIdMatch = false
				
				for _, reason in Reasons do
					if reason == "content_rating" then
						if p4 then
							NoIsUniverseIdMatch = true
							break
						end
					elseif not IsUniverseIdMatch then
						NoIsUniverseIdMatch = true
						break
					end
				end
			end
			if NoIsUniverseIdMatch then
				return true
			end
		end
		return false
	end
}