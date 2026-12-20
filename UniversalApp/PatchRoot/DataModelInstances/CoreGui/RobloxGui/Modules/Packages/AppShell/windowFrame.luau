return function(p1)
	local Area = p1.area
	
	return if Area.width < 844 or Area.height < 754 then { fillsArea = true, rect = Area } else {
		fillsArea = false,
		rect = {
			width = 844,
			height = 754,
			x = Area.x + (Area.width - 844) / 2,
			y = Area.y + (Area.height - 754) / 2
		}
	}
end