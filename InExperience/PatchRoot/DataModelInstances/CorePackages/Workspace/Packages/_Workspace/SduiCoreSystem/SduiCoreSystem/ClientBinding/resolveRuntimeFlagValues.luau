-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SduiRuntimeFlagNames = game:DefineFastString("SduiRuntimeFlagNames", "")
local v1 = nil
local Count = 0

local function getNames()
	-- upvalues: v1 (ref), Count (ref), SduiRuntimeFlagNames (copy)
	if v1 ~= nil then
		return v1, Count
	end
	local List = {}
	local T = {}
	
	for _, Value in string.split(SduiRuntimeFlagNames, ",") do
		local Match: string = string.match(Value, "^%s*(.-)%s*$") or ""
		
		if Match ~= "" and not T[Match] then
			if #List >= 16 or #Match > 128 or string.match(Match, "^[A-Za-z0-9_]+$") == nil then
				Count += 1
			else
				T[Match] = true
				table.insert(List, Match)
			end
		end
	end
	table.sort(List)
	v1 = List
	
	return List, Count
end

return function(Callback)
	-- upvalues: getNames (copy)
	local Names, Names2 = getNames()
	local T = {}
	local Count = 0
	
	for _, Name in Names do
		local CallbackResult, CallbackResult2 = Callback(Name)
		
		if CallbackResult and type(CallbackResult2) == "boolean" then
			T[Name] = CallbackResult2
		else
			Count += 1
		end
	end
	return T, Names2, Count
end