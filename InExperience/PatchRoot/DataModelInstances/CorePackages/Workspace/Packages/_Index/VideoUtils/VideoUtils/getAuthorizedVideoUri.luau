-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpService = game:GetService("HttpService")

return function(p1, Input)
	-- upvalues: HttpService (copy)
	return if Input == nil or Input == "" then p1 else `{p1}&accessContext={HttpService:UrlEncode(Input)}`
end