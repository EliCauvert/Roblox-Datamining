-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(Text: string)
	local SAZaZ09S = Text:gmatch("%s*([A-Za-z0-9_-]+)=\"([^\"]*)\"%s*")
	local SAZaZ09S1 = Text:gmatch("%s*([A-Za-z0-9_-]+)='([^']*)'%s*")
	local T = {}
	
	for i, SAZaZ09 in SAZaZ09S do
		T[i] = SAZaZ09 or ""
	end
	for i1, Value in SAZaZ09S1 do
		T[i1] = Value or ""
	end
	return T
end