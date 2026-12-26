-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local HttpService = game:GetService("HttpService")

return function(p1, Number)
	-- upvalues: HttpService (copy)
	local Numbers = {}
	
	for _, Value in p1 or {} do
		local Number1: number? = tonumber(if typeof(Value) == "table" then Value.id else Value)
		
		if Number1 ~= nil and Number1 ~= Number then
			table.insert(Numbers, Number1)
		end
	end
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Numbers (copy)
		return HttpService:JSONEncode(Numbers)
	end)
	
	return if Success then Result else "[]"
end