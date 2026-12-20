local NaN = require(script.Parent.Parent.Parent.LuauPolyfill).Number.NaN
local HttpService = game:GetService("HttpService")

return function(...)
	-- upvalues: NaN (copy), HttpService (copy)
	local Count = 2
	local list = { ... }
	local CountList = #list
	
	return (list[1]:gsub("%%[sdj%%]", function(p1)
		-- upvalues: Count (ref), CountList (copy), list (copy), NaN (upval), HttpService (upval)
		if p1 == "%%" then
			return "%"
		elseif CountList < Count then
			return p1
		elseif p1 == "%s" then
			Count += 1
			
			return if typeof(list[Count]) == "function" then "Function" else tostring(list[Count])
		elseif p1 == "%d" then
			local Number: number = tonumber(list[Count]) or NaN
			Count += 1
			
			return (tostring(Number))
		elseif p1 ~= "%j" then
			return p1
		else
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), list (upval), Count (upval)
				local Json = HttpService:JSONEncode(list[Count])
				Count += 1
				
				return Json
			end)
			
			if Success then
				return Result
			else
				Count += 1
				
				return "[Circular]"
			end
		end
	end))
end