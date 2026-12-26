-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text, p1, p2): string
	local p3 = p2 or " "
	local A = p1 - Text:len()
	local B = A % p3:len()
	
	return Text .. string.rep(p2 or " ", (A - B) / p3:len()) .. p3:sub(1, B)
end