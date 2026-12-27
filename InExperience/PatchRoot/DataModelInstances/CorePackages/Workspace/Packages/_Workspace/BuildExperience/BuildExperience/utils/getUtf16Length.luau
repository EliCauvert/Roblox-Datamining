return function(p1): number
	local Total = 0
	
	for _, value in utf8.codes(p1) do
		Total += if value > 65535 then 2 else 1
	end
	return Total
end