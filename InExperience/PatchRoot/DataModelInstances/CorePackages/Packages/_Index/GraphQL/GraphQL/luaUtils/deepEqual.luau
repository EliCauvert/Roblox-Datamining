-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Number = require(script.Parent.Parent.Parent.LuauPolyfill).Number
local NullModule = require(script.Parent.null)

local function deepEqual(List, List1)
	-- upvalues: Number (copy), NullModule (copy), deepEqual (copy)
	if typeof(List) ~= typeof(List1) then
		return false, (("{1}: value of type '%s'\n{2}: value of type '%s'"):format(typeof(List), (typeof(List1))))
	end
	if Number.isNaN(List) and Number.isNaN(List1) then
		return true
	end
	if List == List1 then
		return true
	end
	if List == NullModule or List1 == NullModule or typeof(List) ~= "table" then
		return false, string.format("{1} (%s) ~= {2} (%s)", tostring(List), (tostring(List1)))
	end
	local T = {}
	local DeepEqualResult2 = nil
	
	for i, Value in pairs(List) do
		T[i] = true
		local DeepEqualResult
		DeepEqualResult, DeepEqualResult2 = deepEqual(Value, List1[i])
		
		if not DeepEqualResult then
			return false, (DeepEqualResult2:gsub("{1}", ("{1}[%s]"):format((tostring(i)))):gsub("{2}", ("{2}[%s]"):format((tostring(i)))))
		end
	end
	local DeepEqualResult2_1 = nil
	for i, Value1 in pairs(List1) do
		if not T[i] then
			local DeepEqualResult1
			DeepEqualResult1, DeepEqualResult2_1 = deepEqual(List[i], Value1)
			
			if not DeepEqualResult1 then
				return false, (DeepEqualResult2_1:gsub("{1}", ("{1}[%s]"):format((tostring(i)))):gsub("{2}", ("{2}[%s]"):format((tostring(i)))))
			end
		end
	end
	return true
end

return deepEqual