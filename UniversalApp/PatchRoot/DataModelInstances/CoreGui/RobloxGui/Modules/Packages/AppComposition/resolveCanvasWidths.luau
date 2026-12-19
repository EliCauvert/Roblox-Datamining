local _ = script:FindFirstAncestor("AppComposition").Parent

return {
	canvas = function(p1, p2, p3: number, p4): number
		if p3 == 0 then
			return 0
		else
			local MaxWidths = p1.getMaxWidths(p4)
			
			return (math.min(p3, if p2 == "detail" then MaxWidths.detail else MaxWidths.discovery))
		end
	end,
	content = function(p1, p2: number, p3): number
		if p1 == 0 then
			return 0
		else
			local v1 = p1 - p2 * 2
			
			return if p3 then math.max(v1, 0) else v1
		end
	end
}