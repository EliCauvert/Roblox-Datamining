-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Module = {
	replaceNewlines = function(Text: string, p1)
		local p2 = p1 or " "
		
		return Text:gsub("\r\n", p2):gsub("\r", p2):gsub("\n", p2)
	end,
	truncateLength = function(Text: string, p1)
		local p2 = p1 or 140
		
		if Text:len() <= p2 then
			return Text
		end
		local Text1 = ""
		local Length: number = ("..."):len()
		
		for i, Value in utf8.graphemes(Text) do
			local Segment = Text:sub(i, Value)
			
			if p2 < Text1:len() + Segment:len() + Length then break end
			Text1 ..= Segment
		end
		local SS, SS2 = Text1:gsub("%s+%S-$", "...", 1)
		
		return if SS2 > 0 then SS else Text1 .. "..."
	end
}

function Module.sanitizeDescription(p3)
	-- upvalues: Module (copy)
	return (Module.truncateLength((Module.replaceNewlines(p3))))
end

return Module