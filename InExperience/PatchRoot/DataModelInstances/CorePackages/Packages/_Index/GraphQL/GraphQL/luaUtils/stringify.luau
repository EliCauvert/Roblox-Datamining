-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpService = game:GetService("HttpService")
local Json = HttpService:JSONEncode((require(script.Parent.null)))

return function(Input)
	-- upvalues: HttpService (copy), Json (copy)
	return (HttpService:JSONEncode(Input):gsub(Json, "null"))
end