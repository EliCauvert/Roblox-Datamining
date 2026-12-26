-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Value)
	return if typeof(Value) == "number" then if Value > 0 and Value == math.floor(Value) and Value < 9007199254740992 then string.format("%d", Value) else nil elseif typeof(Value) == "string" and string.match(Value, "^[1-9]%d*$") then Value else nil
end