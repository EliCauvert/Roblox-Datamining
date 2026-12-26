-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpService = game:GetService("HttpService")
local Guid = HttpService:GenerateGUID(false)

return {
	getCartId = function()
		-- upvalues: Guid (ref)
		return Guid
	end,
	refreshCartId = function()
		-- upvalues: Guid (ref), HttpService (copy)
		Guid = HttpService:GenerateGUID(false)
	end
}