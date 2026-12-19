local _ = script:FindFirstAncestor("SduiFoundation").Parent

local function _(p1)
	return if typeof(p1) == "string" then p1 else nil
end

return table.freeze({
	inputs = function(p1, p2)
		local PropsResult = p1.props(p2)
		local PrimaryButtonIcon = PropsResult.primaryButtonIcon
		local PrimaryButtonIcon1 = if typeof(PrimaryButtonIcon) == "string" then PrimaryButtonIcon else nil
		local SecondaryButtonIcon = PropsResult.secondaryButtonIcon
		
		return {
			size = PropsResult.size,
			titleText = PropsResult.titleText,
			image = PropsResult.image,
			imageAspectRatio = PropsResult.imageAspectRatio,
			imageStyle = PropsResult.imageStyle,
			imageHeight = PropsResult.imageHeight,
			imageScaleType = PropsResult.imageScaleType,
			bodyText = PropsResult.bodyText,
			bodyComponent = p1.nested("bodyComponent", p2),
			actionsLabel = PropsResult.actionsLabel,
			actionsOrientation = PropsResult.actionsOrientation,
			primaryButtonAction = PropsResult.primaryButtonAction,
			primaryButtonText = PropsResult.primaryButtonText,
			primaryButtonIcon = PrimaryButtonIcon1,
			primaryButtonInputDelay = PropsResult.primaryButtonInputDelay,
			primaryButtonSideEffectAction = PropsResult.primaryButtonSideEffectAction,
			secondaryButtonAction = PropsResult.secondaryButtonAction,
			secondaryButtonText = PropsResult.secondaryButtonText,
			secondaryButtonIcon = if typeof(SecondaryButtonIcon) == "string" then SecondaryButtonIcon else nil,
			secondaryButtonInputDelay = PropsResult.secondaryButtonInputDelay,
			secondaryButtonSideEffectAction = PropsResult.secondaryButtonSideEffectAction
		}
	end
})