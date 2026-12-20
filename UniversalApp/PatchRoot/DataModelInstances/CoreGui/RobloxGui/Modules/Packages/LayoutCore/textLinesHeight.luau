return {
	height = function(p1, p2: number, p3): number
		if p2 <= 0 then
			return 0
		else
			local NewFontSize = p1.FontSize + p3
			
			return (math.ceil(NewFontSize + 2 + (p2 - 1) * p1.LineHeight * NewFontSize - 0.001))
		end
	end,
	budget = function(p1, p2): number
		local Largest = math.max(p2 or 0, 0)
		
		return if Largest == 0 or p1 == 0 then 0 else math.ceil(p1 + (Largest - 1) * 1.2 * p1 - 0.001)
	end,
	requestBudget = function(p1, p2): number
		local Largest = math.max(p2 or 0, 0)
		
		return if Largest == 0 or p1 == 0 then 0 else math.ceil(p1 * Largest - 0.001)
	end
}