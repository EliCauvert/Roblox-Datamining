local t = {}

local function shallowEqual(List, List1, p1): boolean
	-- upvalues: t (copy)
	if not List or not List1 then
		return false
	end
	if List == List1 then
		return true
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return false
	end
	local P2 = p1 or t
	for i, value in List do
		if List1[i] ~= value and not P2[i] then
			return false
		end
	end
	for i1, value1 in List1 do
		if List[i1] ~= value1 and not P2[i1] then
			return false
		end
	end
	return true
end

return {
	shallowEqual = shallowEqual,
	shallowMemo = function(Callback)
		-- upvalues: shallowEqual (copy)
		local v1 = nil
		
		return function(p2)
			-- upvalues: Callback (copy), v1 (ref), shallowEqual (upval)
			local CallbackResult = Callback(p2)
			local v2 = v1
			
			if v2 == nil or not shallowEqual(v2, CallbackResult) then
				v1 = CallbackResult
				
				return CallbackResult
			else
				return v2
			end
		end
	end,
	toString = require(script.Parent.Parent.tutils).toString
}