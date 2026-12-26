-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local function serializeTable(List, Text, p1, p2): string
	-- upvalues: serializeTable (copy)
	local p3 = p1 or false
	local Count = p2 or 0
	local Repeated = string.rep(" ", Count)
	
	if Text then
		Repeated ..= Text .. " = "
	end
	if type(List) == "table" then
		local Text1 = Repeated .. "{" .. (if p3 then "" else "\n")
		
		for i, Value in pairs(List) do
			Text1 ..= serializeTable(Value, i, p3, Count + 1) .. "," .. if p3 then "" else "\n"
		end
		Repeated = Text1 .. string.rep(" ", Count) .. "}"
		
		return Repeated
	elseif type(List) == "number" then
		Repeated ..= tostring(List)
		
		return Repeated
	elseif type(List) == "string" then
		Repeated ..= string.format("%q", List)
		
		return Repeated
	elseif type(List) == "boolean" then
		Repeated ..= if List then "true" else "false"
		
		return Repeated
	else
		return Repeated .. "\"[inserializeable datatype:" .. type(List) .. "]\""
	end
end

return serializeTable