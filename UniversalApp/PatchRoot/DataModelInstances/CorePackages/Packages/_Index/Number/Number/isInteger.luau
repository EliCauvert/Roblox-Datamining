-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Value: number): boolean
	return type(Value) == "number" and (Value ~= math.huge and Value == math.floor(Value))
end