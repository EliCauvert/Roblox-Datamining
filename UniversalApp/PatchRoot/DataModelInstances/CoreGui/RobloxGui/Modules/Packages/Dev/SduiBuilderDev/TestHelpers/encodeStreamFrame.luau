return function(Text): string
	local List = {}
	local CountText = #Text
	repeat
		local CountTextRemainder = CountText % 128
		CountText //= 128
		table.insert(List, (string.char(if CountText > 0 then CountTextRemainder + 128 else CountTextRemainder)))
	until CountText == 0
	return table.concat(List) .. Text
end