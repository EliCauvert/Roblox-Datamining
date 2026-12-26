-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CheckListConsistencyModule = require(script.Parent.checkListConsistency)

local function recursiveToString(List, p1): string
	-- upvalues: CheckListConsistencyModule (copy), recursiveToString (copy)
	local p2 = p1 or ""
	
	if type(List) ~= "table" then
		return (tostring(List))
	end
	local Text = ""
	
	if not CheckListConsistencyModule(List) then
		Text ..= "-- WARNING: this table fails the list consistency test\n"
	end
	local Text1 = Text .. "{\n"
	
	for i, Value in pairs(List) do
		if type(i) == "string" then
			Text1 ..= "  " .. p2 .. tostring(i) .. " = " .. recursiveToString(Value, "  " .. p2) .. ";\n"
		end
		if type(i) == "number" then
			Text1 ..= "  " .. p2 .. recursiveToString(Value, "  " .. p2) .. ",\n"
		end
	end
	return Text1 .. p2 .. "}"
end

return recursiveToString