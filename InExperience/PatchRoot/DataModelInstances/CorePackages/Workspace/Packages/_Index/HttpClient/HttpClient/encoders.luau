-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

return {
	encodeJson = function(Input)
		-- upvalues: HttpService (copy)
		return HttpService:JSONEncode(Input), "application/json"
	end,
	encodeRaw = function(p1)
		return function(p2)
			-- upvalues: p1 (copy)
			local ValueType = typeof(p2)
			
			if ValueType ~= "string" and ValueType ~= "buffer" then
				error(`encodeRaw: expected string or buffer body, got {ValueType}`)
			end
			return p2, p1
		end
	end
}