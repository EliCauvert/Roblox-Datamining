-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent
local FormatValueModule = require(Parent.formatValue)
local SplitOnModule = require(Parent.splitOn)
local StartsWithModule = require(Parent.startsWith)
local ConcatFunction = table.concat
local InsertFunction = table.insert

return function(p1, ...)
	-- upvalues: SplitOnModule (copy), InsertFunction (copy), StartsWithModule (copy), FormatValueModule (copy), ConcatFunction (copy)
	local List = { ... }
	local Index = 1
	local v1, v2 = SplitOnModule(p1, "{[^{}]*}")
	local T = {}
	
	for i, Text in v1 do
		InsertFunction(T, (Text:gsub("{{", "{"):gsub("}}", "}")))
		local Segment = v2[i] and v2[i]:sub(2, -2)
		
		if Segment then
			local v3 = Text:gmatch("{+$")()
			
			if v3 and #v3 % 2 == 1 then
				InsertFunction(T, Segment)
				continue
			end
			local v4 = SplitOnModule(Segment, ":")
			local v5 = StartsWithModule(v4[1], "#")
			local Segment1 = v5 and v4[1]:sub(2) or v4[1]
			local Number: number? = tonumber(Segment1)
			local v6 = v4[2]
			local Count = "nil"
			
			if Number then
				Count = List[Number]
			elseif Segment1:len() > 0 then
				local ItemEntry = List[1] and List[1][Segment1]
				
				if ItemEntry ~= nil then
					Count = ItemEntry
				end
			else
				Count = List[Index]
				Index += 1
			end
			if v5 then
				Count = #Count
			end
			InsertFunction(T, FormatValueModule(Count, v6 or ""))
		end
	end
	return ConcatFunction(T, "")
end