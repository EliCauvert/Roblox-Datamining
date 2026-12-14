local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local _ = require(Foundation.Enums.StatusIndicatorShape)
local _ = require(Foundation.Enums.StatusIndicatorVariant)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Uiblox = BuilderIconsModule.Migration.uiblox
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Foundation.Enums.InputSize)
local GetIconScaleModule = require(Foundation.Utility.getIconScale)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local ConstantsModule = require(Foundation.Constants)
local TabItemAccessoryModule = require(script.Parent.TabItemAccessory)
local TabItemAccessory = TabItemAccessoryModule.TabItemAccessory
local ResolveFunction = TabItemAccessoryModule.resolve
local UseTabItemVariantsModule = require(script.Parent.useTabItemVariants)

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), FillBehaviorModule (copy), UseTabItemVariantsModule (copy), ReactModule (copy), BuilderIconsModule (copy), FlagsModule (copy), ResolveFunction (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), IconModule (copy), GetIconScaleModule (copy), ImageModule (copy), ConstantsModule (copy), ViewModule (copy), TabItemAccessory (copy), TextModule (copy), StatusIndicatorModule (copy)
	local UseTokensModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(58)
	UseTokensModuleResult = UseTokensModule()
	local Default = if p1.isActive then UseTokensModuleResult.Color.Content.Default else UseTokensModuleResult.Color.Content.Emphasis
	local UseTabItemVariantsModuleResult = UseTabItemVariantsModule(UseTokensModuleResult, p1.size, p1.fillBehavior == FillBehaviorModule.Fill)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (ref)
		return {
			offset = 0,
			radius = UDim.new(0, 0),
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), BuilderIconsModule (upval)
		return if p1.icon == nil then nil elseif typeof(p1.icon) == "string" then {
			name = p1.icon,
			variant = BuilderIconsModule.IconVariant.Regular
		} else p1.icon
	end, { p1.icon })
	local ResolveResult = nil
	local ResolveResult2 = nil
	
	if FlagsModule.FoundationTabsAccessory then
		ResolveResult, ResolveResult2 = ResolveFunction(p1.leading, p1.trailing, p1.icon, p1.indicator)
	else
		ResolveResult = nil
		ResolveResult2 = nil
	end
	local v1 = nil
	if UseMemoResult1 and not FlagsModule.FoundationTabsAccessory then
		local JsxResult = nil
		if IsBuilderOrMigratedIconFunction(UseMemoResult1.name) then
			local Name = if IsMigratedFunction(UseMemoResult1.name) then Uiblox[UseMemoResult1.name].name else UseMemoResult1.name
			local Variant = if IsMigratedFunction(UseMemoResult1.name) then Uiblox[UseMemoResult1.name].variant else UseMemoResult1.variant
			local Size = UseTabItemVariantsModuleResult.icon.size
			local CResultEntry = CResult[10]
			
			if CResult[6] ~= Default or CResult[7] ~= Size or CResult[8] ~= Name or CResult[9] ~= Variant then
				CResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
					name = Name,
					variant = Variant,
					size = Size,
					style = Default
				})
				CResult[6] = Default
				CResult[7] = Size
				CResult[8] = Name
				CResult[9] = Variant
				CResult[10] = CResultEntry
			end
			JsxResult = CResultEntry
		else
			local IconScaleModule, IconScaleModule2 = GetIconScaleModule(UseMemoResult1.name, UseTabItemVariantsModuleResult.icon.size)
			local v2 = nil
			
			if IconScaleModule then
				local _UDim2 = UDim2.fromOffset(IconScaleModule.X, IconScaleModule.Y)
				local CResultEntry = CResult[5]
				
				if CResult[1] ~= Default or CResult[2] ~= UseMemoResult1.name or CResult[3] ~= IconScaleModule2 or CResult[4] ~= _UDim2 then
					CResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
						Image = UseMemoResult1.name,
						Size = _UDim2,
						imageStyle = Default,
						scale = IconScaleModule2
					})
					CResult[1] = Default
					CResult[2] = UseMemoResult1.name
					CResult[3] = IconScaleModule2
					CResult[4] = _UDim2
					CResult[5] = CResultEntry
				end
				v2 = CResultEntry
			else
				v2 = nil
			end
			JsxResult = v2
		end
		v1 = JsxResult
	else
		v1 = nil
	end
	local Tag = UseTabItemVariantsModuleResult.container.tag
	local DISABLEDTRANSPARENCY = if p1.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil
	local TestId = p1.testId
	local CResultEntry2: () -> () = CResult[13]
	
	if CResult[11] ~= p1.id or CResult[12] ~= p1.onActivated then
		CResultEntry2 = function()
			-- upvalues: p1 (copy)
			p1.onActivated(p1.id)
		end
		
		local OnActivated = p1.onActivated
		CResult[11] = p1.id
		CResult[12] = OnActivated
		CResult[13] = CResultEntry2
	end
	local NoIsDisabled = not p1.isDisabled
	local CResultEntry3 = CResult[19]
	
	if CResult[14] ~= p1.isDisabled or CResult[15] ~= Ref or CResult[16] ~= UseMemoResult or CResult[17] ~= CResultEntry2 or CResult[18] ~= NoIsDisabled then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 1),
			onActivated = CResultEntry2,
			selection = { Selectable = NoIsDisabled },
			cursor = UseMemoResult,
			isDisabled = p1.isDisabled,
			ref = Ref
		})
		CResult[14] = p1.isDisabled
		CResult[15] = Ref
		CResult[16] = UseMemoResult
		CResult[17] = CResultEntry2
		CResult[18] = NoIsDisabled
		CResult[19] = CResultEntry3
	end
	local Tag1 = UseTabItemVariantsModuleResult.content.tag
	local Size = UseTabItemVariantsModuleResult.content.Size
	local Icon = not FlagsModule.FoundationTabsAccessory and p1.icon
	local Icon1 = if Icon then v1 else nil
	local Leading = nil
	
	if FlagsModule.FoundationTabsAccessory and ResolveResult then
		local Size1 = UseTabItemVariantsModuleResult.icon.size
		local Text1 = ("" .. tostring(p1.testId)) .. "--leading"
		local CResultEntry4 = CResult[24]
		
		if CResult[20] ~= Default or CResult[21] ~= Size1 or CResult[22] ~= Text1 or CResult[23] ~= ResolveResult then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(TabItemAccessory, {
				LayoutOrder = 1,
				accessory = ResolveResult,
				contentStyle = Default,
				iconSize = Size1,
				testId = Text1
			})
			CResult[20] = Default
			CResult[21] = Size1
			CResult[22] = Text1
			CResult[23] = ResolveResult
			CResult[24] = CResultEntry4
		end
		Leading = CResultEntry4
	else
		Leading = nil
	end
	local Text2 = p1.text
	local Tag2 = UseTabItemVariantsModuleResult.text.tag
	local CResultEntry5 = CResult[28]
	
	if CResult[25] ~= p1.text or CResult[26] ~= Default or CResult[27] ~= Tag2 then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			Text = Text2,
			style = Default,
			tag = Tag2
		})
		CResult[25] = p1.text
		CResult[26] = Default
		CResult[27] = Tag2
		CResult[28] = CResultEntry5
	end
	local Indicator = nil
	if not FlagsModule.FoundationTabsAccessory and p1.indicator then
		local config1 = nil
		if p1.indicator.value then
			local Value = p1.indicator.value
			local Variant = p1.indicator.variant
			local Max = p1.indicator.max
			local Text = ("" .. tostring(p1.testId)) .. "--indicator"
			local Max1 = p1.indicator.max
			local Value1 = p1.indicator.value
			local Variant2 = p1.indicator.variant
			local config = CResult[37]
			
			if CResult[33] ~= Max1 or (CResult[34] ~= Value1 or CResult[35] ~= Variant2 or CResult[36] ~= Text) then
				config = {
					LayoutOrder = 3,
					value = Value,
					variant = Variant,
					max = Max,
					testId = Text
				}
				CResult[33] = Max1
				CResult[34] = Value1
				CResult[35] = Variant2
				CResult[36] = Text
				CResult[37] = config
			end
			config1 = config
		else
			local Variant = p1.indicator.variant
			local Shape = p1.indicator.shape
			local Text = ("" .. tostring(p1.testId)) .. "--indicator"
			local Shape1 = p1.indicator.shape
			local Variant1 = p1.indicator.variant
			local CResultEntry = CResult[32]
			
			if CResult[29] ~= Shape1 or CResult[30] ~= Variant1 or CResult[31] ~= Text then
				CResultEntry = {
					LayoutOrder = 3,
					variant = Variant,
					shape = Shape,
					testId = Text
				}
				CResult[29] = Shape1
				CResult[30] = Variant1
				CResult[31] = Text
				CResult[32] = CResultEntry
			end
			config1 = CResultEntry
		end
		local CResultEntry1 = CResult[39]
		
		if CResult[38] ~= config1 then
			CResultEntry1 = ReactModule.createElement(StatusIndicatorModule, config1)
			CResult[38] = config1
			CResult[39] = CResultEntry1
		end
		Indicator = CResultEntry1
	else
		Indicator = nil
	end
	local Trailing = nil
	if FlagsModule.FoundationTabsAccessory and ResolveResult2 then
		local Size2 = UseTabItemVariantsModuleResult.icon.size
		local Text = ("" .. tostring(p1.testId)) .. "--trailing"
		local CResultEntry = CResult[44]
		
		if CResult[40] ~= Default or CResult[41] ~= Size2 or CResult[42] ~= Text or CResult[43] ~= ResolveResult2 then
			CResultEntry = ReactCompilerRuntimeModule.jsx(TabItemAccessory, {
				LayoutOrder = 3,
				accessory = ResolveResult2,
				contentStyle = Default,
				iconSize = Size2,
				testId = Text
			})
			CResult[40] = Default
			CResult[41] = Size2
			CResult[42] = Text
			CResult[43] = ResolveResult2
			CResult[44] = CResultEntry
		end
		Trailing = CResultEntry
	else
		Trailing = nil
	end
	local JsxResult = CResult[52]
	
	if CResult[45] ~= Size or CResult[46] ~= Tag1 or (CResult[47] ~= Icon1 or CResult[48] ~= Leading or CResult[49] ~= CResultEntry5 or CResult[50] ~= Indicator or CResult[51] ~= Trailing) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag1, Size = Size }, {
			Icon = Icon1,
			Leading = Leading,
			Text = CResultEntry5,
			Indicator = Indicator,
			Trailing = Trailing
		})
		CResult[45] = Size
		CResult[46] = Tag1
		CResult[47] = Icon1
		CResult[48] = Leading
		CResult[49] = CResultEntry5
		CResult[50] = Indicator
		CResult[51] = Trailing
		CResult[52] = JsxResult
	end
	local CResultEntry = CResult[58]
	
	if CResult[53] ~= p1.testId or CResult[54] ~= Tag or CResult[55] ~= DISABLEDTRANSPARENCY or CResult[56] ~= CResultEntry3 or CResult[57] ~= JsxResult then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			GroupTransparency = DISABLEDTRANSPARENCY,
			testId = TestId
		}, { Interactive = CResultEntry3, Content = JsxResult })
		CResult[53] = p1.testId
		CResult[54] = Tag
		CResult[55] = DISABLEDTRANSPARENCY
		CResult[56] = CResultEntry3
		CResult[57] = JsxResult
		CResult[58] = CResultEntry
	end
	return CResultEntry
end))