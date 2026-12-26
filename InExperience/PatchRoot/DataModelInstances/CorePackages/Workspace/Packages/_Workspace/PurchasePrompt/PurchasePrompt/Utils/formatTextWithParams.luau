-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(Text: string, List): string
	if List ~= nil then
		for i, Value in pairs(List) do
			Text = string.gsub(Text, ("{%s}"):format(i), function()
				-- upvalues: Value (copy)
				return Value
			end)
		end
	end
	return Text
end