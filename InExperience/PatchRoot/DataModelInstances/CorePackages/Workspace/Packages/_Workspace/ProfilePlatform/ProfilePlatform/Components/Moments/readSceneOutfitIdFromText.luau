-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string)
	local Number: number? = tonumber((string.match(Text, "name=\"Name\">outfitId</string><int64 name=\"Value\">(%d+)</int64>")))
	
	return if type(Number) == "number" and not (Number <= 0) and Number % 1 == 0 then Number else nil
end