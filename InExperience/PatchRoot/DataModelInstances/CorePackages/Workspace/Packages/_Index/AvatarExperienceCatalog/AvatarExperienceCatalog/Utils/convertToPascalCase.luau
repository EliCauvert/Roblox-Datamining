-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function toPascalCase(Text: string): string
	if type(Text) == "string" then
		return Text:gsub("^%l", string.upper)
	else
		return (tostring(Text))
	end
end

local function convertToPascalCase(List)
	-- upvalues: convertToPascalCase (copy)
	local T = {}
	
	for Text, Value in List do
		if type(Text) ~= "string" then
			T[Text] = Value
			continue
		end
		local L = if type(Text) == "string" then Text:gsub("^%l", string.upper) else tostring(Text)
		
		if type(Value) == "table" then
			T[L] = convertToPascalCase(Value)
		else
			T[L] = Value
		end
	end
	return T
end

return convertToPascalCase