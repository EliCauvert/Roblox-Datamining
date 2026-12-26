-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1): string
	if p1 then
		local Title = p1.title or p1.titleForViewer
		
		if Title then
			return (string.gsub(tostring(Title), "\n", ""))
		end
	end
	return ""
end