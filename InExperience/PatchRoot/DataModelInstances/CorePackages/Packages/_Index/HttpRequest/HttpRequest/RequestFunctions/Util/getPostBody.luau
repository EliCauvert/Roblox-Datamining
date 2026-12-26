-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")

return function(Input, p1)
	-- upvalues: HttpService (copy)
	if p1 == "POST" or p1 == "PATCH" then
		if type(Input) == "table" then
			return HttpService:JSONEncode(Input)
		end
		if type(Input) == "string" then
			return Input
		end
		error("Expected postBody to be a string or table")
	end
	return nil
end