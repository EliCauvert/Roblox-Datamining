-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2)
	local Year = p1:ToLocalTime().Year
	local Ll: string = if Year > DateTime.now():ToLocalTime().Year then "ll" else "ddd, MMM DD"
	
	if p2 then
		return ("%s at %s"):format(p1:FormatLocalTime(Ll, "en-us"), p1:FormatLocalTime("LT", "en-us"))
	else
		return ("%s AT %s"):format(p1:FormatLocalTime(Ll, "en-us"), p1:FormatLocalTime("LT", "en-us")):upper()
	end
end