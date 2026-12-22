local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Chip = require(Parent.Foundation).Chip

local function _(p1, IconName, IconVariant, IsCircular, OnActivated)
	return if p1 then p1 elseif IconName then if IconVariant or IsCircular or OnActivated then {
		iconName = IconName,
		iconVariant = IconVariant,
		isCircular = IsCircular,
		onActivated = OnActivated
	} else IconName else nil
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), Chip (copy)
	local Leading = p1.leading
	local LeadingIconName = p1.leadingIconName
	local LeadingIconVariant = p1.leadingIconVariant
	local LeadingIsCircular = p1.leadingIsCircular
	local LeadingOnActivated = p1.leadingOnActivated
	local Leading1 = if Leading then Leading elseif LeadingIconName then if LeadingIconVariant or LeadingIsCircular or LeadingOnActivated then {
		iconName = LeadingIconName,
		iconVariant = LeadingIconVariant,
		isCircular = LeadingIsCircular,
		onActivated = LeadingOnActivated
	} else LeadingIconName else nil
	local Trailing = p1.trailing
	local TrailingIconName = p1.trailingIconName
	local TrailingIconVariant = p1.trailingIconVariant
	local TrailingIsCircular = p1.trailingIsCircular
	local TrailingOnActivated = p1.trailingOnActivated
	
	return TypedReactModule.createElement(Chip, {
		text = p1.text,
		leading = Leading1,
		trailing = if Trailing then Trailing elseif TrailingIconName then if TrailingIconVariant or TrailingIsCircular or TrailingOnActivated then {
			iconName = TrailingIconName,
			iconVariant = TrailingIconVariant,
			isCircular = TrailingIsCircular,
			onActivated = TrailingOnActivated
		} else TrailingIconName else nil,
		onActivated = p1.onActivated,
		isChecked = p1.isChecked,
		Selectable = p1.selectable,
		size = p1.chipSize,
		variant = p1.variant,
		LayoutOrder = p1.layoutOrder,
		AnchorPoint = p1.anchorPoint,
		Position = p1.position
	})
end)