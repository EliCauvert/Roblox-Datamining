-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local IconButtonModule = require(Foundation.Components.IconButton)
local InputSizeModule = require(Foundation.Enums.InputSize)
local PaginationDirectionModule = require(Foundation.Enums.PaginationDirection)
local _ = require(Foundation.Components.Types)
local PaginationSizeModule = require(Foundation.Enums.PaginationSize)
local Icon = BuilderIconsModule.Icon
local Map = {
	[PaginationDirectionModule.First] = {
		testIdSuffix = "first",
		icon = Icon.ChevronSmallLeftToLine
	},
	[PaginationDirectionModule.Backward] = { testIdSuffix = "back", icon = Icon.ChevronSmallLeft },
	[PaginationDirectionModule.Forward] = { testIdSuffix = "forward", icon = Icon.ChevronSmallRight },
	[PaginationDirectionModule.Last] = {
		testIdSuffix = "last",
		icon = Icon.ChevronSmallRightToLine
	}
}

local function getInputSize(SlotSize) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PaginationSizeModule (copy), InputSizeModule (copy)
	return if SlotSize == PaginationSizeModule.Small then InputSizeModule.XSmall else InputSizeModule.Small
end

return ReactModule.memo(ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: Map (copy), ReactModule (copy), IconButtonModule (copy), PaginationSizeModule (copy), InputSizeModule (copy), ButtonVariantModule (copy), getInputSize (copy)
	local Entry = Map[Frame.direction]
	
	return ReactModule.createElement(IconButtonModule, {
		isCircular = true,
		LayoutOrder = Frame.LayoutOrder,
		testId = `{Frame.baseTestId}--{Entry.testIdSuffix}`,
		ref = Ref,
		icon = Entry.icon,
		size = getInputSize(Frame.slotSize),
		variant = ButtonVariantModule.Utility,
		isDisabled = Frame.isDisabled,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: Frame (copy)
			Frame.onDirectionActivated(Frame.direction)
		end, { Frame.onDirectionActivated, Frame.direction }),
		Selectable = Frame.Selectable,
		NextSelectionLeft = Frame.NextSelectionLeft,
		NextSelectionRight = Frame.NextSelectionRight,
		NextSelectionUp = Frame.NextSelectionUp,
		NextSelectionDown = Frame.NextSelectionDown
	})
end))