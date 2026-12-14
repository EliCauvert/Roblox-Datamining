local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local config = {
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

local function _(Small)
	-- upvalues: PaginationSizeModule (copy), InputSizeModule (copy)
	return if Small == PaginationSizeModule.Small then InputSizeModule.XSmall else InputSizeModule.Small
end

local list = {
	function(Small)
		-- upvalues: PaginationSizeModule (copy), InputSizeModule (copy)
		return if Small == PaginationSizeModule.Small then InputSizeModule.XSmall else InputSizeModule.Small
	end
}

local function NavButton(Frame: Frame, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), config (copy), list (copy), IconButtonModule (copy), ButtonVariantModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(18)
	local Entry = config[Frame.direction]
	local Text = (("" .. tostring(Frame.baseTestId)) .. "--") .. tostring(Entry.testIdSuffix)
	local CResultEntry: () -> () = CResult[3]
	
	if CResult[1] ~= Frame.direction or CResult[2] ~= Frame.onDirectionActivated then
		CResultEntry = function()
			-- upvalues: Frame (copy)
			Frame.onDirectionActivated(Frame.direction)
		end
		
		local OnDirectionActivated = Frame.onDirectionActivated
		CResult[1] = Frame.direction
		CResult[2] = OnDirectionActivated
		CResult[3] = CResultEntry
	end
	local LayoutOrder = Frame.LayoutOrder
	local Icon = Entry.icon
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= Frame.slotSize then
		CResultEntry1 = list[1](Frame.slotSize)
		CResult[4] = Frame.slotSize
		CResult[5] = CResultEntry1
	end
	local IsDisabled = Frame.isDisabled
	local Selectable = Frame.Selectable
	local NextSelectionLeft = Frame.NextSelectionLeft
	local NextSelectionRight = Frame.NextSelectionRight
	local NextSelectionUp = Frame.NextSelectionUp
	local NextSelectionDown = Frame.NextSelectionDown
	local CResultEntry2 = CResult[18]
	
	if CResult[6] ~= Frame.LayoutOrder or CResult[7] ~= Frame.NextSelectionDown or CResult[8] ~= Frame.NextSelectionLeft or CResult[9] ~= Frame.NextSelectionRight or CResult[10] ~= Frame.NextSelectionUp or CResult[11] ~= Frame.Selectable or CResult[12] ~= Frame.isDisabled or CResult[13] ~= Ref or CResult[14] ~= Icon or CResult[15] ~= Text or CResult[16] ~= CResultEntry or CResult[17] ~= CResultEntry1 then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
			isCircular = true,
			LayoutOrder = LayoutOrder,
			testId = Text,
			ref = Ref,
			icon = Icon,
			size = CResultEntry1,
			variant = ButtonVariantModule.Utility,
			isDisabled = IsDisabled,
			onActivated = CResultEntry,
			Selectable = Selectable,
			NextSelectionLeft = NextSelectionLeft,
			NextSelectionRight = NextSelectionRight,
			NextSelectionUp = NextSelectionUp,
			NextSelectionDown = NextSelectionDown
		})
		local NextSelectionDown1 = Frame.NextSelectionDown
		local NextSelectionLeft1 = Frame.NextSelectionLeft
		local NextSelectionRight1 = Frame.NextSelectionRight
		local NextSelectionUp1 = Frame.NextSelectionUp
		local Selectable1 = Frame.Selectable
		local IsDisabled1 = Frame.isDisabled
		CResult[6] = Frame.LayoutOrder
		CResult[7] = NextSelectionDown1
		CResult[8] = NextSelectionLeft1
		CResult[9] = NextSelectionRight1
		CResult[10] = NextSelectionUp1
		CResult[11] = Selectable1
		CResult[12] = IsDisabled1
		CResult[13] = Ref
		CResult[14] = Icon
		CResult[15] = Text
		CResult[16] = CResultEntry
		CResult[17] = CResultEntry1
		CResult[18] = CResultEntry2
	end
	return CResultEntry2
end

ReactCompilerRuntimeModule.am(NavButton, {
	"LayoutOrder", "NextSelectionDown", "NextSelectionLeft", "NextSelectionRight",
	"NextSelectionUp", "Selectable", "baseTestId", "direction", "isDisabled",
	"onDirectionActivated", "slotSize"
})

return ReactModule.memo(ReactModule.forwardRef(NavButton))