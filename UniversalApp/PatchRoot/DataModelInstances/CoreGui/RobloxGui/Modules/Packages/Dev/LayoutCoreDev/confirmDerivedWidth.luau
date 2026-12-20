return function(p1, p2: number, p3)
	if p2 > 0 and p2 ~= p3 then
		error(`{p1} is {p2} wide, its derived width {p3}`)
	end
end