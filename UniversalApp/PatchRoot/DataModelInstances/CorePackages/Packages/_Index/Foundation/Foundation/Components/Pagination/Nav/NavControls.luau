-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.PaginationSize)
local PaginationDirectionModule = require(Foundation.Enums.PaginationDirection)
local NavButtonModule = require(script.Parent.NavButton)
local PaginationSlotsUtilsModule = require(script.Parent.Parent.paginationSlotsUtils)
local _ = require(script.Parent.Parent.usePaginationSelectionChain)
local Data = {
	start = {
		PaginationDirectionModule.First,
		PaginationDirectionModule.Backward
	},
	["end"] = {
		PaginationDirectionModule.Forward,
		PaginationDirectionModule.Last
	}
}
local Config = { start = "left-nav", ["end"] = "right-nav" }

local function shouldShowNavButton(Direction, Frame) --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PaginationDirectionModule (copy)
	return Direction ~= PaginationDirectionModule.First and Direction ~= PaginationDirectionModule.Last or Frame.hasFirstLastButtons
end

local function getIsDisabled(Direction, Frame) --[[ Line: 64 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PaginationDirectionModule (copy)
	return if Direction == PaginationDirectionModule.First then Frame.isFirstDisabled elseif Direction == PaginationDirectionModule.Backward then Frame.isBackDisabled elseif Direction == PaginationDirectionModule.Forward then Frame.isForwardDisabled else Frame.isLastDisabled
end

return ReactModule.memo(function(Frame)
	-- upvalues: Data (copy), PaginationDirectionModule (copy), PaginationSlotsUtilsModule (copy), ReactModule (copy), NavButtonModule (copy), ViewModule (copy), Config (copy), shouldShowNavButton (copy), getIsDisabled (copy)
	local Entry = Data[Frame.side]
	local Elements = {}
	local LayoutOrder = 0
	
	for i = 1, #Entry do
		local Entry1 = Entry[i]
		
		if shouldShowNavButton(Entry1, Frame) then
			LayoutOrder += 1
			local NavSlotId = PaginationSlotsUtilsModule.NAV_SLOT_IDS[Entry1]
			local SlotBindings = Frame.selection.getSlotBindings(NavSlotId)
			Elements[Entry1] = ReactModule.createElement(NavButtonModule, {
				baseTestId = Frame.testId,
				slotSize = Frame.size,
				direction = Entry1,
				isDisabled = getIsDisabled(Entry1, Frame),
				LayoutOrder = LayoutOrder,
				onDirectionActivated = Frame.onDirectionActivated,
				ref = Frame.selection.getSlotRef(NavSlotId),
				Selectable = SlotBindings.Selectable,
				NextSelectionLeft = SlotBindings.NextSelectionLeft,
				NextSelectionRight = SlotBindings.NextSelectionRight,
				NextSelectionUp = SlotBindings.NextSelectionUp,
				NextSelectionDown = SlotBindings.NextSelectionDown
			})
		end
	end
	return ReactModule.createElement(ViewModule, {
		tag = "row gap-xsmall auto-xy",
		LayoutOrder = Frame.LayoutOrder,
		testId = `{Frame.testId}--{Config[Frame.side]}`
	}, Elements)
end)