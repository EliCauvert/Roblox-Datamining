-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	if p1.SliceCenter then
		p1.SliceCenter = Rect.new(p1.SliceCenter.Min * p2, p1.SliceCenter.Max * p2)
		p1.SliceScale = (p1.SliceScale or 1) / p2
	end
	return p1
end