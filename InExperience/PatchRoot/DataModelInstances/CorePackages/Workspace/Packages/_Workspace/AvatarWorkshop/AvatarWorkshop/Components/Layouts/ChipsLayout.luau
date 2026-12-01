local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local ActiveChipId = p1.activeChipId
	local OnChipActivatedFunction = p1.onChipActivated
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-medium size-full padding-x-medium padding-top-medium clip"
	}, {
		Chips = ReactModule.createElement(FoundationModule.ChipGroup, {
			LayoutOrder = 1,
			chips = ReactModule.useMemo(function()
				-- upvalues: p1 (copy), ActiveChipId (copy), OnChipActivatedFunction (copy)
				local t = {}
				
				for i, chip in p1.chips do
					local Id = chip.id
					t[i] = {
						text = chip.text,
						isChecked = Id == ActiveChipId,
						onActivated = function()
							-- upvalues: OnChipActivatedFunction (upval), Id (copy)
							OnChipActivatedFunction(Id)
						end
					}
				end
				return t
			end, { p1.chips, ActiveChipId, OnChipActivatedFunction })
		}),
		ContentContainer = ReactModule.createElement(FoundationModule.View, { tag = "grow size-full-0", LayoutOrder = 2 }, { p1.children })
	})
end