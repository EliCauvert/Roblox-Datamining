-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Module = {}

local function kind_of(List): string
	if type(List) ~= "table" then
		return (type(List))
	end
	local Index = 1
	
	for _ in pairs(List) do
		if List[Index] == nil then
			return "table"
		end
		Index += 1
	end
	return if Index == 1 then "table" else "array"
end

local function escape_str(Text: string): string
	local List = {
		"\\", "\"", "/", "b", "f", "n", "r", "t"
	}
	
	for i, Value in ipairs({
		"\\", "\"", "/", "\b", "\f", "\n", "\r", "\t"
	}) do
		Text = Text:gsub(Value, "\\" .. List[i])
	end
	return Text
end

function Module.stringify(List, p1): string
	-- upvalues: kind_of (copy), Module (copy), escape_str (copy)
	local StringifyResults = {}
	local Kind_ofResult = kind_of(List)
	
	if Kind_ofResult == "array" then
		if p1 then
			error("Can't encode array as key.")
		end
		StringifyResults[#StringifyResults + 1] = "["
		
		for i, Value in ipairs(List) do
			if i > 1 then
				StringifyResults[#StringifyResults + 1] = ", "
			end
			StringifyResults[#StringifyResults + 1] = Module.stringify(Value)
		end
		StringifyResults[#StringifyResults + 1] = "]"
	elseif Kind_ofResult == "table" then
		if p1 then
			error("Can't encode table as key.")
		end
		StringifyResults[#StringifyResults + 1] = "{"
		
		for i1, Value in pairs(List) do
			if #StringifyResults > 1 then
				StringifyResults[#StringifyResults + 1] = ", "
			end
			StringifyResults[#StringifyResults + 1] = Module.stringify(i1, true)
			StringifyResults[#StringifyResults + 1] = ":"
			StringifyResults[#StringifyResults + 1] = Module.stringify(Value)
		end
		StringifyResults[#StringifyResults + 1] = "}"
	else
		if Kind_ofResult == "string" then
			return "\"" .. escape_str(List) .. "\""
		end
		if Kind_ofResult == "number" then
			return if p1 then "\"" .. tostring(List) .. "\"" else tostring(List)
		end
		if Kind_ofResult == "boolean" then
			return (tostring(List))
		end
		if Kind_ofResult == "nil" then
			return "null"
		end
		error("Unjsonifiable type: " .. Kind_ofResult .. ".")
	end
	return table.concat(StringifyResults)
end

return Module