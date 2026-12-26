-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local Uiblox = BuilderIconsModule.Migration.uiblox
local IconVariant = BuilderIconsModule.IconVariant
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetIconScaleModule = require(Foundation.Utility.getIconScale)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local UseBadgeVariantsModule = require(script.Parent.useBadgeVariants)
local UseIconSizeModule = require(Foundation.Utility.useIconSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local BadgeVariantModule = require(Foundation.Enums.BadgeVariant)
local BadgeShapeModule = require(Foundation.Enums.BadgeShape)
local BadgeSizeModule = require(Foundation.Enums.BadgeSize)
local _ = require(Foundation.Enums.IconSize)
local IconPositionModule = require(Foundation.Enums.IconPosition)
local Data = {
	testId = "--foundation-badge",
	variant = BadgeVariantModule.Contrast,
	shape = BadgeShapeModule.Pill,
	size = BadgeSizeModule.Small
}
local Map = {
	[BadgeVariantModule.Primary] = BadgeVariantModule.Contrast,
	[BadgeVariantModule.Secondary] = BadgeVariantModule.Standard,
	[BadgeVariantModule.Neutral] = BadgeVariantModule.Standard
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), Map (copy), UseScaledValueModule (copy), UseTokensModule (copy), ReactModule (copy), IconPositionModule (copy), UseBadgeVariantsModule (copy), UseIconSizeModule (copy), IsBuilderOrMigratedIconFunction (copy), IconModule (copy), IsMigratedFunction (copy), Uiblox (copy), IconVariant (copy), GetIconScaleModule (copy), ViewModule (copy), ImageModule (copy), WithCommonPropsModule (copy), TextModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local Entry = Map[WithDefaultsModuleResult.variant] or WithDefaultsModuleResult.variant
	local UseScaledValueModuleResult = UseScaledValueModule(200)
	local UseTokensModuleResult = UseTokensModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), IconPositionModule (upval)
		return if typeof(WithDefaultsModuleResult.icon) == "string" then {
			name = WithDefaultsModuleResult.icon,
			position = IconPositionModule.Left
		} else WithDefaultsModuleResult.icon
	end, { WithDefaultsModuleResult.icon })
	local Enabled: boolean = WithDefaultsModuleResult.text ~= nil and #WithDefaultsModuleResult.text > 0
	local UseBadgeVariantsModuleResult = UseBadgeVariantsModule(UseTokensModuleResult, Entry, WithDefaultsModuleResult.shape, WithDefaultsModuleResult.size, if UseMemoResult then UseMemoResult.position else nil)
	local Size = UseBadgeVariantsModuleResult.icon.size
	local UseIconSizeModuleResult = UseIconSizeModule(Size, true)
	local Element = nil
	
	if UseMemoResult ~= nil then
		local LayoutOrder: number = if UseMemoResult.position == IconPositionModule.Left then 1 else 3
		
		if IsBuilderOrMigratedIconFunction(UseMemoResult.name) then
			Element = ReactModule.createElement(IconModule, {
				name = if IsMigratedFunction(UseMemoResult.name) then Uiblox[UseMemoResult.name].name else UseMemoResult.name,
				variant = if IsMigratedFunction(UseMemoResult.name) then Uiblox[UseMemoResult.name].variant else UseMemoResult.variant or IconVariant.Filled,
				size = Size,
				style = UseBadgeVariantsModuleResult.icon.style,
				LayoutOrder = LayoutOrder,
				testId = `{WithDefaultsModuleResult.testId}--icon`
			})
		else
			local IconScaleModule, IconScaleModule2 = GetIconScaleModule(UseMemoResult.name, Size)
			
			if IconScaleModule then
				Element = ReactModule.createElement(ViewModule, { Size = UseIconSizeModuleResult }, ReactModule.createElement(ImageModule, {
					Image = UseMemoResult.name,
					Size = UDim2.fromOffset(IconScaleModule.X, IconScaleModule.Y),
					imageStyle = UseBadgeVariantsModuleResult.icon.style,
					scale = IconScaleModule2,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					LayoutOrder = LayoutOrder,
					testId = `{WithDefaultsModuleResult.testId}--icon`
				}))
			end
		end
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		backgroundStyle = UseBadgeVariantsModuleResult.container.backgroundStyle,
		stroke = UseBadgeVariantsModuleResult.container.stroke,
		tag = UseBadgeVariantsModuleResult.container.tag,
		ref = Ref
	}), {
		Icon = Element,
		Text = if Enabled then ReactModule.createElement(TextModule, {
			RichText = true,
			LayoutOrder = 2,
			Text = WithDefaultsModuleResult.text,
			textStyle = UseBadgeVariantsModuleResult.content.style,
			tag = UseBadgeVariantsModuleResult.text.tag,
			testId = `{WithDefaultsModuleResult.testId}--text`,
			sizeConstraint = {
				MaxSize = Vector2.new(UseScaledValueModuleResult, math.huge)
			}
		}) else nil
	})
end))