-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.Parent.Types.PurchaseItemsTypes)

return function(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function(): boolean
		-- upvalues: HttpService (upval), p1 (copy)
		return string.find(HttpService:JSONDecode(p1.Body).message or "", "InsufficientTotalBalance") ~= nil
	end)
	
	return if Success then Result else false
end