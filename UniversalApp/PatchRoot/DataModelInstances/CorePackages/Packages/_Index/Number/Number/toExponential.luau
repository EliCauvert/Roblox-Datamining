-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1, p2: number)
	local Number = if typeof(p1) == "string" then tonumber(p1) or -math.nan else p1
	
	if typeof(Number) ~= "number" then
		return "nan"
	end
	if p2 ~= nil then
		if typeof(p2) ~= "number" then
			error("TypeError: fractionDigits must be a number between 0 and 100")
		end
		if p2 < 0 or p2 > 100 then
			error("RangeError: fractionDigits must be between 0 and 100")
		end
	end
	return (string.format(if p2 == nil then "%e" else "%." .. tostring(p2) .. "e", Number):gsub("%+0", "+"):gsub("%-0", "-"):gsub("0*e", "e"))
end