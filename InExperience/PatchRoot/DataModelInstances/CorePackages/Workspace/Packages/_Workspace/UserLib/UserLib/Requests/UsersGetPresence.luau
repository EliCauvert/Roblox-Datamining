-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local Url = require(script:FindFirstAncestor("UserLib").Parent.Http).Url

return function(Callback, List)
	-- upvalues: HttpService (copy), Url (copy)
	local UserIds = {}
	
	for _, Value in pairs(List) do
		local Number: number? = tonumber(Value)
		
		if Number then
			table.insert(UserIds, Number)
		end
	end
	return Callback(string.format("%s/presence/users", Url.PRESENCE_URL), "POST", { postBody = HttpService:JSONEncode({ userIds = UserIds }) })
end