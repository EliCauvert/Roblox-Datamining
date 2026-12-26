-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("Localization").Parent.ArgCheck)

return function(p1, List)
	-- upvalues: ArgCheckModule (copy)
	local T = {}
	
	for i, Value in pairs(List) do
		if typeof(Value) == "table" then
			if typeof(Value[1]) == "string" then
				local Success, Result = pcall(function()
					-- upvalues: p1 (copy), Value (copy)
					return p1:Format(Value[1], Value)
				end)
				ArgCheckModule.isEqual(Success, true, string.format("LocalizationConsumer finding value for translation key[%s]: %s", i, Value[1]))
				T[i] = Success and Result or ""
			else
				error(string.format("%s[1] in stringsToBeLocalized must be a string, got %s instead", i, (typeof(Value[1]))))
			end
		else
			if typeof(Value) == "string" then
				local Success1, Result1 = pcall(function()
					-- upvalues: p1 (copy), Value (copy)
					return p1:Format(Value)
				end)
				ArgCheckModule.isEqual(Success1, true, string.format("LocalizationConsumer finding value for translation key[%s]: %s", i, Value))
				T[i] = Success1 and Result1 or ""
			else
				error(string.format("%s in stringsToBeLocalized must be a string or table, got %s instead", i, (typeof(Value))))
			end
		end
	end
	return T
end