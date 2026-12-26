-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SduiConditionKey = require(script:FindFirstAncestor("SduiCoreSystem").ConditionalProps.SduiConditionalPropTypes).SduiConditionKey

return function(List, p1)
	-- upvalues: SduiConditionKey (copy)
	local T = {}
	
	if not List then
		return T
	end
	assert(List, "allConditionalProps must exist")
	local Flag = nil
	
	for i, Value in List do
		Flag = nil
		
		if Value.conditions then
			for i1, Condition in Value.conditions do
				if i1 == SduiConditionKey.friendInGame then
					Flag = true
					local v1 = p1[tostring(Condition)]
					
					if v1 then
						for _ in v1 do
							Flag = false
							break
						end
					end
					if Flag then break end
				end
			end
		end
		T[i] = Flag
	end
	return T
end