local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local FlagsModule = require(Foundation.Utility.Flags)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local BadgeVariantModule = require(Foundation.Enums.BadgeVariant)
local IconSizeModule = require(Foundation.Enums.IconSize)
local IconPositionModule = require(Foundation.Enums.IconPosition)
local config = {
	testId = "--foundation-badge",
	variant = BadgeVariantModule.Contrast,
	shape = require(Foundation.Enums.BadgeShape).Pill,
	size = require(Foundation.Enums.BadgeSize).Small
}
local config1 = {
	[BadgeVariantModule.Primary] = BadgeVariantModule.Contrast,
	[BadgeVariantModule.Secondary] = if FlagsModule.FoundationBadgeBetaUpdate then BadgeVariantModule.Standard else BadgeVariantModule.Neutral,
	[BadgeVariantModule.Neutral] = if FlagsModule.FoundationBadgeBetaUpdate then BadgeVariantModule.Standard else nil
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), config1 (copy), UseScaledValueModule (copy), UseTokensModule (copy), ReactModule (copy), IconPositionModule (copy), FlagsModule (copy), UseBadgeVariantsModule (copy), IconSizeModule (copy), UseIconSizeModule (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), IconVariant (copy), IconModule (copy), GetIconScaleModule (copy), ImageModule (copy), ViewModule (copy), WithCommonPropsModule (copy), TextModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(34)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local Entry = config1[WithDefaultsModuleResult1.variant] or WithDefaultsModuleResult1.variant
	local UseScaledValueModuleResult = UseScaledValueModule(200)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), IconPositionModule (upval)
		return if typeof(WithDefaultsModuleResult1.icon) == "string" then {
			name = WithDefaultsModuleResult1.icon,
			position = IconPositionModule.Left
		} else WithDefaultsModuleResult1.icon
	end, { WithDefaultsModuleResult1.icon })
	local v1: boolean = WithDefaultsModuleResult1.text ~= nil and #WithDefaultsModuleResult1.text > 0
	local NoV33 = not v1
	local UseBadgeVariantsModuleResult = UseBadgeVariantsModule(UseTokensModule(), Entry, WithDefaultsModuleResult1.shape, if FlagsModule.FoundationBadgeBetaUpdate then WithDefaultsModuleResult1.size else nil, if FlagsModule.FoundationBadgeBetaUpdate and UseMemoResult then UseMemoResult.position else nil, if FlagsModule.FoundationBadgeBetaUpdate then nil else NoV33)
	local Size = if FlagsModule.FoundationBadgeBetaUpdate then UseBadgeVariantsModuleResult.icon.size else IconSizeModule.XSmall
	local UseIconSizeModuleResult = UseIconSizeModule(Size, true)
	local Icon = nil
	
	if UseMemoResult == nil then
		Icon = nil
	else
		local LayoutOrder: number = if UseMemoResult.position == IconPositionModule.Left then 1 else 3
		local JsxResult = nil
		
		if IsBuilderOrMigratedIconFunction(UseMemoResult.name) then
			local Name = if IsMigratedFunction(UseMemoResult.name) then Uiblox[UseMemoResult.name].name else UseMemoResult.name
			local Variant = if IsMigratedFunction(UseMemoResult.name) then Uiblox[UseMemoResult.name].variant elseif FlagsModule.FoundationBadgeBetaUpdate then UseMemoResult.variant or IconVariant.Filled else UseMemoResult.variant
			local Style = if FlagsModule.FoundationBadgeBetaUpdate then UseBadgeVariantsModuleResult.icon.style else UseBadgeVariantsModuleResult.content.style
			local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon"
			local CResultEntry = CResult[16]
			
			if CResult[10] ~= Size or CResult[11] ~= LayoutOrder or CResult[12] ~= Name or CResult[13] ~= Variant or CResult[14] ~= Style or CResult[15] ~= Text then
				CResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
					name = Name,
					variant = Variant,
					size = Size,
					style = Style,
					LayoutOrder = LayoutOrder,
					testId = Text
				})
				CResult[10] = Size
				CResult[11] = LayoutOrder
				CResult[12] = Name
				CResult[13] = Variant
				CResult[14] = Style
				CResult[15] = Text
				CResult[16] = CResultEntry
			end
			JsxResult = CResultEntry
		else
			local IconScaleModule, IconScaleModule2 = GetIconScaleModule(UseMemoResult.name, Size)
			local v2 = nil
			
			if IconScaleModule then
				local _UDim2 = UDim2.fromOffset(IconScaleModule.X, IconScaleModule.Y)
				local Style = if FlagsModule.FoundationBadgeBetaUpdate then UseBadgeVariantsModuleResult.icon.style else UseBadgeVariantsModuleResult.content.style
				local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon"
				local _ = CResult[8]
				local CResultEntry1 = CResult[9]
				
				if CResult[1] ~= UseMemoResult.name or CResult[2] ~= UseIconSizeModuleResult or CResult[3] ~= LayoutOrder or CResult[4] ~= IconScaleModule2 or CResult[5] ~= _UDim2 or CResult[6] ~= Style or CResult[7] ~= Text then
					local JsxResult1 = ReactCompilerRuntimeModule.jsx(ImageModule, {
						Image = UseMemoResult.name,
						Size = _UDim2,
						imageStyle = Style,
						scale = IconScaleModule2,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						LayoutOrder = LayoutOrder,
						testId = Text
					})
					CResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, { Size = UseIconSizeModuleResult }, JsxResult1)
					CResult[1] = UseMemoResult.name
					CResult[2] = UseIconSizeModuleResult
					CResult[3] = LayoutOrder
					CResult[4] = IconScaleModule2
					CResult[5] = _UDim2
					CResult[6] = Style
					CResult[7] = Text
					CResult[8] = JsxResult1
					CResult[9] = CResultEntry1
				end
				v2 = CResultEntry1
			else
				v2 = nil
			end
			JsxResult = v2
		end
		Icon = JsxResult
	end
	local BackgroundStyle = UseBadgeVariantsModuleResult.container.backgroundStyle
	local Stroke = UseBadgeVariantsModuleResult.container.stroke
	local Tag = UseBadgeVariantsModuleResult.container.tag
	local CResultEntry2 = CResult[22]
	
	if CResult[17] ~= Ref or CResult[18] ~= WithDefaultsModuleResult or CResult[19] ~= BackgroundStyle or CResult[20] ~= Stroke or CResult[21] ~= Tag then
		CResultEntry2 = WithCommonPropsModule(WithDefaultsModuleResult1, {
			backgroundStyle = UseBadgeVariantsModuleResult.container.backgroundStyle,
			stroke = UseBadgeVariantsModuleResult.container.stroke,
			tag = UseBadgeVariantsModuleResult.container.tag,
			ref = Ref
		})
		CResult[17] = Ref
		CResult[18] = WithDefaultsModuleResult
		CResult[19] = BackgroundStyle
		CResult[20] = Stroke
		CResult[21] = Tag
		CResult[22] = CResultEntry2
	end
	local Text = nil
	if v1 then
		local Text1 = WithDefaultsModuleResult1.text
		local Style = UseBadgeVariantsModuleResult.content.style
		local Tag1 = UseBadgeVariantsModuleResult.text.tag
		local Text11 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--text"
		local SizeConstraint = nil
		
		if FlagsModule.FoundationBadgeBetaUpdate then
			local _Vector2 = Vector2.new(UseScaledValueModuleResult, 1e999)
			local CResultEntry3 = CResult[24]
			
			if CResult[23] ~= _Vector2 then
				CResultEntry3 = { MaxSize = _Vector2 }
				CResult[23] = _Vector2
				CResult[24] = CResultEntry3
			end
			SizeConstraint = CResultEntry3
		else
			SizeConstraint = nil
		end
		local Text2 = WithDefaultsModuleResult.text
		local JsxResult = CResult[30]
		
		if CResult[25] ~= Text2 or (CResult[26] ~= Style or CResult[27] ~= Tag1 or CResult[28] ~= Text11 or CResult[29] ~= SizeConstraint) then
			JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				RichText = true,
				LayoutOrder = 2,
				Text = Text1,
				textStyle = Style,
				tag = Tag1,
				testId = Text11,
				sizeConstraint = SizeConstraint
			})
			CResult[25] = Text2
			CResult[26] = Style
			CResult[27] = Tag1
			CResult[28] = Text11
			CResult[29] = SizeConstraint
			CResult[30] = JsxResult
		end
		Text = JsxResult
	else
		Text = nil
	end
	local CResultEntry = CResult[34]
	
	if CResult[31] ~= CResultEntry2 or CResult[32] ~= Text or CResult[33] ~= Icon then
		CResultEntry = ReactModule.createElement(ViewModule, CResultEntry2, { Icon = Icon, Text = Text })
		CResult[31] = CResultEntry2
		CResult[32] = Text
		CResult[33] = Icon
		CResult[34] = CResultEntry
	end
	return CResultEntry
end))