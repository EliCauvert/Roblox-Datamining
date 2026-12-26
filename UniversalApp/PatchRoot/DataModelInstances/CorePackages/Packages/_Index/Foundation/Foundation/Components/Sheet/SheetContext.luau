-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local _ = require(script.Parent.SheetType)

return ReactModule.createContext({
	sheetHeightAvailable = nil,
	actionsHeight = nil,
	hasActionsDivider = nil,
	sheetContentHeight = nil,
	safeAreaPadding = nil,
	bottomPadding = nil,
	innerScrollingEnabled = nil,
	innerScrollY = nil,
	innerScrollingRef = nil,
	hasHeader = nil,
	hasFullBleed = false,
	fullBleedHeight = nil,
	hasRadius = true,
	closeSheet = nil,
	sheetType = nil,
	innerSurface = nil,
	testId = nil,
	closeAffordanceRef = nil,
	contentStartRef = nil,
	isVerticalSheetGesture = nil,
	contentRevealOffset = nil,
	setIsContentReversed = nil,
	setSheetHeightAvailable = function(_)
		error("No SheetContext available")
	end,
	setActionsHeight = function(_)
		error("No SheetContext available")
	end,
	setHasActionsDivider = function(_)
		error("No SheetContext available")
	end,
	setSheetContentHeight = function(_)
		error("No SheetContext available")
	end,
	setInnerScrollY = function(_)
		error("No SheetContext available")
	end,
	setHasHeader = function(_)
		error("No SheetContext available")
	end,
	setFullBleedHeight = function(_)
		error("No SheetContext available")
	end,
	setContentStartRef = function(_) end
})