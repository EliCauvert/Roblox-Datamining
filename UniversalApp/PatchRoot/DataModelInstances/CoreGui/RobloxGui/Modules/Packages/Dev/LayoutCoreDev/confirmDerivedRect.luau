return function(p1, p2, p3)
	if p2.Width > 0 and p2 ~= p3 then
		error(`{p1} is drawn at {p2.Min}-{p2.Max}, its derived rect {p3.Min}-{p3.Max}`)
	end
end