-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script:FindFirstAncestor("GenericAbuseReporting").BeduiV2.Types)

local function transformJsonLeafFirst(List, Callback)
	-- upvalues: transformJsonLeafFirst (copy)
	if type(List) ~= "table" then
		return Callback(List)
	end
	local Flag = false
	
	for i, _ in pairs(List) do
		if type(i) == "number" then
			Flag = true
		else
			Flag = false
			break
		end
	end
	if Flag then
		local List1 = {}
		
		for _, Value in ipairs(List) do
			local TransformJsonLeafFirstResult = transformJsonLeafFirst(Value, Callback)
			
			if TransformJsonLeafFirstResult ~= nil then
				table.insert(List1, TransformJsonLeafFirstResult)
			end
		end
		return Callback(List1)
	else
		local T = {}
		
		for i1, Value1 in pairs(List) do
			T[i1] = transformJsonLeafFirst(Value1, Callback)
		end
		return Callback(T)
	end
end

return transformJsonLeafFirst