-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): boolean
	local ValueType = type(p1)
	
	return ValueType == "function" or ValueType == "table" and type(p1.render) == "function"
end