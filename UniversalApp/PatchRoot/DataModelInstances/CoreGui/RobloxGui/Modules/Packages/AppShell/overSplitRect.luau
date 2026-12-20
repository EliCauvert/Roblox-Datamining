return function(p1)
	local Content = p1.regions.content
	local Support = p1.regions.support
	
	if Support == nil then
		return Content
	else
		local Smallest = math.min(Content.x, Support.x)
		local Smallest1 = math.min(Content.y, Support.y)
		
		return {
			x = Smallest,
			y = Smallest1,
			width = math.max(Content.x + Content.width, Support.x + Support.width) - Smallest,
			height = math.max(Content.y + Content.height, Support.y + Support.height) - Smallest1
		}
	end
end