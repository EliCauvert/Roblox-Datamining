-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(Text: string, p1, p2, p3, p4)
	if Text == nil or Text == "" or typeof(Text) ~= "string" then
		return false, Text
	end
	assert(Text ~= nil, "Text can't be nil")
	assert(typeof(Text) == "string", "Text must be a string")
	local Pattern = p1 or "{linkStart}"
	local Pattern1 = p2 or "{linkEnd}"
	local Replacement = p3 or "<u><b>"
	local p5 = p4 or "</b></u>"
	local HasFoundAt: boolean = string.find(Text, Pattern) ~= nil and string.find(Text, Pattern1) ~= nil
	
	if HasFoundAt then
		return HasFoundAt, (string.gsub(Text, Pattern, Replacement):gsub(Pattern1, p5))
	else
		return HasFoundAt, Text
	end
end