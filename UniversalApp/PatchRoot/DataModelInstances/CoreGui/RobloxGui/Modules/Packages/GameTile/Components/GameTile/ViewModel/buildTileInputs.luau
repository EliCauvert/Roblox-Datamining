return {
	TILE_TEST_ID = "--sdui-game-tile",
	buildTileInputs = function(TileInputs, p1, TileInputs1)
		local IsHidden = p1.isHidden
		
		return {
			testId = "--sdui-game-tile",
			imageAspectRatio = TileInputs.imageAspectRatio,
			titleText = if IsHidden then nil else TileInputs.titleText,
			image = if IsHidden then nil else TileInputs.image,
			isContained = TileInputs.isContained,
			onActivated = if IsHidden then nil else TileInputs1.onActivated,
			backgroundImage = if IsHidden then nil else TileInputs.backgroundImage,
			containmentPadding = TileInputs.containmentPadding,
			cornerRadius = TileInputs.cornerRadius,
			titleLines = if IsHidden then nil else TileInputs.titleLines,
			holdActionConfig = if IsHidden then nil else TileInputs.holdActionConfig,
			onHoldCompleted = if IsHidden then nil else TileInputs1.onHoldCompleted,
			thumbnailBackgroundStyle = if IsHidden then nil else TileInputs.thumbnailBackgroundStyle,
			titleFont = if IsHidden then nil else TileInputs.titleFont,
			enableLegacyHoverState = if IsHidden then nil else TileInputs.enableLegacyHoverState,
			bottomButtonGap = if IsHidden then nil else TileInputs.bottomButtonGap,
			backgroundStyle = TileInputs.backgroundStyle,
			titleTextXAlignment = if IsHidden then nil else TileInputs.titleTextXAlignment,
			imagePadding = if IsHidden then nil else TileInputs.imagePadding,
			imageCornerRadius = if IsHidden then nil else TileInputs.imageCornerRadius,
			onTouchLongPress = if IsHidden or not p1.isFeedbackSupported then nil else TileInputs1.onTouchLongPress,
			setGuiObject = TileInputs1.setGuiObject,
			isDisabled = if IsHidden then true else nil,
			isHovered = not IsHidden and p1.isHovered,
			layoutOrder = TileInputs.layoutOrder,
			onGuiStateChanged = if IsHidden then nil else TileInputs1.onGuiStateChanged,
			onMouseEnter = TileInputs1.onMouseEnter,
			onMouseLeave = TileInputs1.onMouseLeave,
			onSelectionGained = if IsHidden then nil else TileInputs1.onSelectionGained,
			onSelectionLost = if IsHidden then nil else TileInputs1.onSelectionLost,
			selectable = not IsHidden and nil,
			selectionOrder = TileInputs.selectionOrder
		}
	end
}