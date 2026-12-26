-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")

return function(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), p1 (copy)
		return HttpService:JSONDecode(p1.Body)
	end)
	
	return if Success and type(Result) == "table" then Result.errors and (Result.errors[1] and Result.errors[1].code) else nil
end