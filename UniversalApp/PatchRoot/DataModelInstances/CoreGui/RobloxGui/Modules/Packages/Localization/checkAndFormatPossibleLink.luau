return function(Text: string, p1, p2)
	if Text == nil or Text == "" then
		return false, Text
	elseif string.find(Text, "{linkStart}") ~= nil and string.find(Text, "{linkEnd}") ~= nil then
		return true, (string.gsub(string.gsub(Text, "{linkStart}", p1 or "<u><b>"), "{linkEnd}", p2 or "</b></u>"))
	else
		return false, Text
	end
end