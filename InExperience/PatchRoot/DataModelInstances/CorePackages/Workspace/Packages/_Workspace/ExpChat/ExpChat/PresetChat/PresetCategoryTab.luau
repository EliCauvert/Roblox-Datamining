-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.Chip, {
		LayoutOrder = p1.layoutOrder or 0,
		text = p1.name,
		isChecked = p1.isSelected,
		onActivated = p1.onActivated,
		size = FoundationModule.Enums.ChipSize.Small
	})
end)