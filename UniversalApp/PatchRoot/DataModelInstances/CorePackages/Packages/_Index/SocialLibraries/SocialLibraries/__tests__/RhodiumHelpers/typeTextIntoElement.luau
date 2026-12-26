-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, Text: string)
	for i = 1, #Text do
		p1:sendText(Text:sub(i, i))
	end
	wait(0)
end