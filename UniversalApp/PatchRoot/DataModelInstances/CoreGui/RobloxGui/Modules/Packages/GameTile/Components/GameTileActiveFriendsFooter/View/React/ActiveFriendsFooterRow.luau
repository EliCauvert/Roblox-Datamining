local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Parent.Tile.Components.TileFooter).react()
local AvatarGroupType = FoundationModule.Enums.AvatarGroupType
local InputSize = FoundationModule.Enums.InputSize

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), AvatarGroupType (copy), InputSize (copy), ReactResult (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local Copy = table.clone(p1.footerState.footer)
	Copy.textIconGap = Copy.textIconGap or UseTokensResult.Gap.Small
	Copy.leftText = p1.footerState.text
	Copy.leftTextFlexMode = Enum.UIFlexMode.Shrink
	Copy.leftIconComponent = TypedReactModule.createElement(FoundationModule.AvatarGroup, {
		type = AvatarGroupType.Stacked,
		size = InputSize.XSmall,
		avatars = p1.footerState.avatars
	})
	Copy.onActivated = p1.onActivated
	
	return TypedReactModule.createElement(ReactResult, Copy)
end)