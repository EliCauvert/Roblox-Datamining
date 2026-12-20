local Parent = script:FindFirstAncestor("AppChromeContributions").Parent

return {
	shownBanners = function(p1, p2)
		-- upvalues: Parent (copy)
		local List = {}
		
		for _, Kind in require(Parent.AppBanners.bannerKindOrder) do
			local v1 = p2[Kind]
			
			if v1 ~= nil and v1.getShown(p1) then
				table.insert(List, { kind = Kind, height = v1.getHeight(p1) })
			end
		end
		return List
	end,
	stackHeight = function(List): number
		local NewHeight = 0
		
		for _, value in List do
			NewHeight += value.height
		end
		return NewHeight
	end
}