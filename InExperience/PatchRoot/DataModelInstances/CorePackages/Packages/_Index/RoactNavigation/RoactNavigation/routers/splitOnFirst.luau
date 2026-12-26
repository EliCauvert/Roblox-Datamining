-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function TypeError(p1)
	return p1
end

return function(Text: string, Text1: string)
	if type(Text) ~= "string" or type(Text1) ~= "string" then
		error("Expected the arguments to be of type `string`")
	end
	if Text1 == "" then
		return { Text }
	else
		local StartIndex: number = Text:find(Text1, 1, true)
		
		return if StartIndex == nil then { Text } else {
			Text:sub(1, StartIndex - 1),
			Text:sub(StartIndex + Text1:len())
		}
	end
end