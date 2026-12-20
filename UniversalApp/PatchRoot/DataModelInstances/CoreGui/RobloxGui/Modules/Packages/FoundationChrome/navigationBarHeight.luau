local BudgetFunction = require(script:FindFirstAncestor("FoundationChrome").Parent.LayoutCore.textLinesHeight).budget

return function(p1, p2, p3)
	-- upvalues: BudgetFunction (copy)
	if p3 then
		return p1.Size.Size_1400 + 2 * p1.Padding.XSmall + p1.Padding.Small
	else
		local CaptionSmall = p1.Typography.CaptionSmall
		local Padding = p1.Padding
		
		return 2 * (Padding.XXSmall + Padding.Small) + p1.Size.Size_600 + p1.Gap.XXSmall + math.round(CaptionSmall.FontSize * CaptionSmall.LineHeight) + BudgetFunction(p2, 1)
	end
end