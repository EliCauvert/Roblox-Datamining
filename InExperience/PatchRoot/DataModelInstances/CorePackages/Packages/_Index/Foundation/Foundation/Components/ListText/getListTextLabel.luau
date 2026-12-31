local list = {
	{ value = 1000, numeral = "m" },
	{ value = 900, numeral = "cm" },
	{ value = 500, numeral = "d" },
	{ value = 400, numeral = "cd" },
	{ value = 100, numeral = "c" },
	{ value = 90, numeral = "xc" },
	{ value = 50, numeral = "l" },
	{ value = 40, numeral = "xl" },
	{ value = 10, numeral = "x" },
	{ value = 9, numeral = "ix" },
	{ value = 5, numeral = "v" },
	{ value = 4, numeral = "iv" },
	{ value = 1, numeral = "i" }
}

return function(Total, p1: number): string
	-- upvalues: list (copy)
	local v1 = p1 % 3
	
	if v1 == 0 then
		return `{Total}.`
	end
	local List = {}
	local Total1: number = Total
	
	if v1 == 1 then
		while Total1 > 0 do
			local TotalRemainder = (Total1 - 1) % 26
			table.insert(List, (string.char(TotalRemainder + 97)))
			Total1 = (Total1 - 1 - TotalRemainder) // 26
		end
		for i = 1, #List // 2 do
			local NewI = #List - i + 1
			local Entry = List[i]
			List[i] = List[NewI]
			List[NewI] = Entry
		end
	else
		for _, value in list do
			while value.value <= Total1 do
				table.insert(List, value.numeral)
				Total1 -= value.value
			end
		end
	end
	return `{table.concat(List)}.`
end