-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Cryo = require(script:FindFirstAncestor("CrossExperience").dependencies).Cryo

return function(p1)
	-- upvalues: Cryo (copy)
	local T = {}
	
	if p1 ~= nil then
		for _, Value in ipairs((Cryo.Dictionary.keys(p1))) do
			local Number: number? = tonumber(Value)
			
			if Number then
				T[Number] = p1[Value]
			end
		end
	end
	return T
end