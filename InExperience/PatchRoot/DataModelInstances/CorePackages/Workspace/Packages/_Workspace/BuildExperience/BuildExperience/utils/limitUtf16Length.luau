return function(Text: string, p1): string
	if #Text <= p1 then
		return Text
	end
	local Total = 0
	
	for i, value in utf8.codes(Text) do
		Total += if value > 65535 then 2 else 1
		
		if p1 < Total then
			return (string.sub(Text, 1, i - 1))
		end
	end
	return Text
end