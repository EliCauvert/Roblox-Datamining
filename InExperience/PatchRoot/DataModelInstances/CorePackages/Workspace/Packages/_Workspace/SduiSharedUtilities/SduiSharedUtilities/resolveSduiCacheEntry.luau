-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local FFlagSduiAlwaysCacheWithIdentifier = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier

return function(List, p1, p2)
	-- upvalues: FFlagSduiAlwaysCacheWithIdentifier (copy)
	if not List then
		return nil
	end
	local Item = List[p2 or p1]
	
	if Item then
		return Item
	end
	if p2 == nil then
		if FFlagSduiAlwaysCacheWithIdentifier then
			local v1 = nil
			
			for _, Value in List do
				if v1 ~= nil then
					return nil
				end
				v1 = Value
			end
			return v1
		else
			for _, Value in List do
				return Value
			end
		end
	end
	return nil
end