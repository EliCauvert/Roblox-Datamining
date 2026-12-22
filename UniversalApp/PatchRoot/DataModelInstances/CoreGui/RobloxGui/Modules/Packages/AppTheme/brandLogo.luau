local IconsLogoLetterformClassic = require(script:FindFirstAncestor("AppTheme").Parent.FoundationImages).Images["icons/logo/letterform_classic"]
local XRatio = IconsLogoLetterformClassic.ImageRectSize.X / IconsLogoLetterformClassic.ImageRectSize.Y

return function(p1)
	-- upvalues: XRatio (copy)
	local IsClassic = p1.Config.Theme.Name == "Classic"
	local ScaledScale = if IsClassic then 30 * p1.Config.UI.Scale else p1.Size.Size_500
	
	return {
		image = if IsClassic then "icons/logo/letterform_classic" else "icons/logo/letterform",
		isTinted = not IsClassic,
		size = Vector2.new(math.round(ScaledScale * (if IsClassic then XRatio else 5.222222222222222)), (math.round(ScaledScale)))
	}
end