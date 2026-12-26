-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")

return function(Input)
	-- upvalues: HttpService (copy)
	if Input == nil then
		return "[]"
	else
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONEncode(Input)
		end)
		
		return if Success then Result else "[]"
	end
end