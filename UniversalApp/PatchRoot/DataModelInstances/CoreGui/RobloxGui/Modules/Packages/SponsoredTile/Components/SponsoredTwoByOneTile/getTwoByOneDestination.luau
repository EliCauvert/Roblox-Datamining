return function(p1, p2, p3, p4)
	local IsAdLink = p1 == "AdLink"
	local IsGame: boolean = p1 == "Game" or p1 == nil
	local IsNot_0: boolean = p3 ~= "" and p3 ~= "0"
	local v1: boolean = p2 ~= nil and p2 ~= ""
	local v2: boolean = p4 ~= nil and p4 ~= ""
	local ClickoutUrl = if IsAdLink and v1 and v2 then p2 else nil
	
	return {
		isValid = if IsAdLink then v1 elseif IsGame then IsNot_0 else false,
		isAdLink = IsAdLink,
		clickoutUrl = ClickoutUrl,
		hasCta = v2 and (not IsAdLink or ClickoutUrl ~= nil)
	}
end