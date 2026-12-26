-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text: string): string
	return (Text:gsub("\\u{(%x+)}", function(p1): string
		local Number: number? = tonumber(p1, 16)
		
		if Number == nil or Number < 0 or Number > 1114111 then
			return ""
		else
			return utf8.char(Number)
		end
	end))
end