-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local HttpService = game:GetService("HttpService")

return {
	enc = function(Input)
		-- upvalues: HttpService (copy)
		return HttpService:JSONEncode(Input)
	end,
	dec = function(Input)
		-- upvalues: HttpService (copy)
		return HttpService:JSONDecode(Input)
	end
}