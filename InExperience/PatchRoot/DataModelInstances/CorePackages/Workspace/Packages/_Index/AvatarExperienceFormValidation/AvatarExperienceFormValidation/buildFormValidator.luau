-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.FormValidationErrorEnum)

return function(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		local v1 = nil
		for _, Value in p1 do
			local v2
			v2, v2 = Value(p2)
			
			if not v2 then
				return false, v1
			end
		end
		return true, nil
	end
end