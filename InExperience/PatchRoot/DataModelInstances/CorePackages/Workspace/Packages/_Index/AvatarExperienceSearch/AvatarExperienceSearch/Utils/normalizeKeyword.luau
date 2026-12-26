-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string, p1)
	local S = Text:gsub("\239\191\188", ""):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	
	if p1 then
		S = S:lower()
	end
	return S
end