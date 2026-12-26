-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")

return function(List): string
	-- upvalues: HttpService (copy)
	local List1 = {}
	
	for i, Value in pairs(List) do
		table.insert(List1, string.format("%s=%s", HttpService:UrlEncode((tostring(i))), HttpService:UrlEncode((tostring(Value)))))
	end
	return if #List1 == 0 then "" else "?" .. table.concat(List1, "&")
end