local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local UseMotionFunction = require(Parent.Motion).useMotion
local Components = Foundation.Components
local IconModule = require(Components.Icon)
local ImageModule = require(Components.Image)
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local NormalizeIconNameFunction = IconMigrationUtilsModule.normalizeIconName
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseOptionSelectorGroupItemMotionStatesModule = require(script.Parent.useOptionSelectorGroupItemMotionStates)
local UseOptionSelectorGroupItemVariantsModule = require(script.Parent.useOptionSelectorGroupItemVariants)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local _ = require(Foundation.Enums.IconSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local OptionSelectorGroupSizeModule = require(Foundation.Enums.OptionSelectorGroupSize)
local OrientationModule = require(Foundation.Enums.Orientation)
local UseOptionSelectorGroupModule = require(script.Parent.Parent.useOptionSelectorGroup)

local function _(p1, p2)
	return p2:map(function(p3)
		-- upvalues: p1 (copy)
		return if p1 == nil then p3 else p1 + (1 - p1) * p3
	end)
end

local _ = function(p1, p2, p3)
	-- upvalues: ReactModule (copy)
	return ReactModule.joinBindings({ p1, p2 }):map(function(Entry)
		-- upvalues: p3 (copy)
		return { Color3 = p3, Transparency = Entry[2] }
	end)
end

local _ = function(p1)
	-- upvalues: IsBuilderOrMigratedIconFunction (copy), ReactModule (copy), ImageModule (copy), NormalizeIconNameFunction (copy), IconModule (copy)
	if not p1.icon then
		return nil
	end
	if not IsBuilderOrMigratedIconFunction(p1.icon) then
		local IconExtent = p1.iconExtent
		
		return ReactModule.createElement(ImageModule, {
			Image = p1.icon,
			Size = UDim2.fromOffset(IconExtent, IconExtent),
			imageStyle = p1.transparency:map(function(Transparency)
				-- upvalues: p1 (copy)
				return { Color3 = p1.contentColor, Transparency = Transparency }
			end),
			LayoutOrder = p1.layoutOrder,
			testId = `{p1.testId}--icon`
		})
	end
	local NormalizeIconNameResult = NormalizeIconNameFunction(p1.icon)
	local config = {
		name = NormalizeIconNameResult.name,
		size = p1.iconSize,
		style = p1.transparency:map(function(Transparency)
			-- upvalues: p1 (copy)
			return { Color3 = p1.contentColor, Transparency = Transparency }
		end),
		LayoutOrder = p1.layoutOrder,
		testId = `{p1.testId}--icon`
	}
	
	if NormalizeIconNameResult.variant then
		config.variant = NormalizeIconNameResult.variant
	end
	return ReactModule.createElement(IconModule, config)
end

local config = {
	isDisabled = false,
	size = InputSizeModule.Medium,
	width = UDim.new(0, 0)
}
local list = {
	function(p1)
		-- upvalues: IsBuilderOrMigratedIconFunction (copy), ReactModule (copy), ImageModule (copy), NormalizeIconNameFunction (copy), IconModule (copy)
		if not p1.icon then
			return nil
		end
		if not IsBuilderOrMigratedIconFunction(p1.icon) then
			local IconExtent = p1.iconExtent
			
			return ReactModule.createElement(ImageModule, {
				Image = p1.icon,
				Size = UDim2.fromOffset(IconExtent, IconExtent),
				imageStyle = p1.transparency:map(function(Transparency)
					-- upvalues: p1 (copy)
					return { Color3 = p1.contentColor, Transparency = Transparency }
				end),
				LayoutOrder = p1.layoutOrder,
				testId = `{p1.testId}--icon`
			})
		end
		local v1 = NormalizeIconNameFunction(p1.icon)
		local config = {
			name = v1.name,
			size = p1.iconSize,
			style = p1.transparency:map(function(Transparency)
				-- upvalues: p1 (copy)
				return { Color3 = p1.contentColor, Transparency = Transparency }
			end),
			LayoutOrder = p1.layoutOrder,
			testId = `{p1.testId}--icon`
		}
		
		if v1.variant then
			config.variant = v1.variant
		end
		return ReactModule.createElement(IconModule, config)
	end,
	function(p1, p2, p3)
		-- upvalues: ReactModule (copy)
		return ReactModule.joinBindings({ p1, p2 }):map(function(Entry)
			-- upvalues: p3 (copy)
			return { Color3 = p3, Transparency = Entry[2] }
		end)
	end,
	function(p1, p2)
		return p2:map(function(p3)
			-- upvalues: p1 (copy)
			return if p1 == nil then p3 else p1 + (1 - p1) * p3
		end)
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseOptionSelectorGroupModule (copy), InputSizeModule (copy), OptionSelectorGroupSizeModule (copy), OrientationModule (copy), FillBehaviorModule (copy), UseTokensModule (copy), UseOptionSelectorGroupItemVariantsModule (copy), UseOptionSelectorGroupItemMotionStatesModule (copy), ConstantsModule (copy), UseMotionFunction (copy), ReactModule (copy), list (copy), EscapeRichTextModule (copy), TextModule (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseOptionSelectorGroupModuleResult1 = nil
	local UseTokensModuleResult = nil
	local UseOptionSelectorGroupItemVariantsModuleResult1 = nil
	local UseOptionSelectorGroupItemMotionStatesModuleResult = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(29)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseOptionSelectorGroupModuleResult = UseOptionSelectorGroupModule()
	UseOptionSelectorGroupModuleResult1 = UseOptionSelectorGroupModuleResult
	local IsValueMatch = UseOptionSelectorGroupModuleResult1.value == WithDefaultsModuleResult1.value
	local Horizontal = if UseOptionSelectorGroupModuleResult1.orientation == OrientationModule.Vertical then OrientationModule.Horizontal else OrientationModule.Vertical
	local FillBehavior = if UseOptionSelectorGroupModuleResult1.fillBehavior == nil then WithDefaultsModuleResult1.fillBehavior else UseOptionSelectorGroupModuleResult1.fillBehavior
	local Fill = if Horizontal == OrientationModule.Horizontal then FillBehaviorModule.Fill else FillBehavior or FillBehaviorModule.Fit
	local IsFillMatch: boolean = Horizontal == OrientationModule.Vertical and Fill == FillBehaviorModule.Fit
	local _UDim2 = if IsFillMatch then nil else UDim2.fromScale(1, 0)
	UseTokensModuleResult = UseTokensModule()
	local UseOptionSelectorGroupItemVariantsModuleResult = UseOptionSelectorGroupItemVariantsModule(UseTokensModuleResult, if UseOptionSelectorGroupModuleResult1.size == nil then if WithDefaultsModuleResult1.size == InputSizeModule.Large then OptionSelectorGroupSizeModule.Medium else WithDefaultsModuleResult1.size else UseOptionSelectorGroupModuleResult1.size, Horizontal, Fill, IsValueMatch)
	UseOptionSelectorGroupItemVariantsModuleResult1 = UseOptionSelectorGroupItemVariantsModuleResult
	local ContentColor3 = UseOptionSelectorGroupItemVariantsModuleResult1.content.Color3
	local SupportingContentColor3 = if UseOptionSelectorGroupItemVariantsModuleResult1.supportingContent then UseOptionSelectorGroupItemVariantsModuleResult1.supportingContent.Color3 else ContentColor3
	local Stroke = UseOptionSelectorGroupItemVariantsModuleResult1.container.stroke
	UseOptionSelectorGroupItemMotionStatesModuleResult = UseOptionSelectorGroupItemMotionStatesModule(0, ConstantsModule.DISABLED_TRANSPARENCY)
	local UseMotionResult, UseMotionResult2 = UseMotionFunction(UseOptionSelectorGroupItemMotionStatesModuleResult.Default)
	Callback = UseMotionResult2
	local UseMotionResult1, _ = UseMotionFunction(UseOptionSelectorGroupItemMotionStatesModuleResult.Default)
	ReactModule.useEffect(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), Callback (ref), UseOptionSelectorGroupItemMotionStatesModuleResult (ref)
		if WithDefaultsModuleResult1.isDisabled then
			Callback(UseOptionSelectorGroupItemMotionStatesModuleResult.Disabled)
			
			return
		else
			Callback(UseOptionSelectorGroupItemMotionStatesModuleResult.Default)
		end
	end, { WithDefaultsModuleResult1.isDisabled })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseOptionSelectorGroupModuleResult1 (ref), WithDefaultsModuleResult1 (ref)
		UseOptionSelectorGroupModuleResult1.onValueChanged(if UseOptionSelectorGroupModuleResult1.value == WithDefaultsModuleResult1.value then nil else WithDefaultsModuleResult1.value)
	end, {
		WithDefaultsModuleResult1.isDisabled,
		WithDefaultsModuleResult1.value,
		UseOptionSelectorGroupModuleResult1.onValueChanged,
		UseOptionSelectorGroupModuleResult1.value
	})
	WithDefaultsModuleResult1.testId = (("" .. tostring(UseOptionSelectorGroupModuleResult1.testId)) .. "--item-") .. tostring(WithDefaultsModuleResult1.value)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseOptionSelectorGroupItemVariantsModuleResult1 (ref), UseTokensModuleResult (ref)
		return {
			radius = UDim.new(0, UseOptionSelectorGroupItemVariantsModuleResult1.container.radius),
			offset = UseTokensModuleResult.Size.Size_200,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, {
		UseTokensModuleResult,
		UseOptionSelectorGroupItemVariantsModuleResult1.container.radius
	})
	local Icon = list[1]({
		layoutOrder = 1,
		icon = WithDefaultsModuleResult1.icon,
		iconExtent = UseOptionSelectorGroupItemVariantsModuleResult1.icon.extent,
		iconSize = UseOptionSelectorGroupItemVariantsModuleResult1.icon.size,
		contentColor = ContentColor3,
		transparency = UseMotionResult.transparency,
		testId = WithDefaultsModuleResult1.testId
	})
	local config1 = {
		LayoutOrder = 2,
		tag = UseOptionSelectorGroupItemVariantsModuleResult1.textContainer.tag,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--body"
	}
	local TextTransparency = UseMotionResult1.textTransparency
	local Transparency = UseMotionResult.transparency
	local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
		TextWrapped = true,
		RichText = true,
		Text = EscapeRichTextModule(WithDefaultsModuleResult1.label or WithDefaultsModuleResult1.value),
		TextXAlignment = Enum.TextXAlignment.Left,
		tag = UseOptionSelectorGroupItemVariantsModuleResult1.label.tag,
		textStyle = list[2](TextTransparency, Transparency, ContentColor3),
		LayoutOrder = 1,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--label"
	})
	local JsxResult1 = if WithDefaultsModuleResult1.metadata then ReactCompilerRuntimeModule.jsx(TextModule, {
		TextWrapped = true,
		RichText = true,
		LayoutOrder = 2,
		Text = EscapeRichTextModule(WithDefaultsModuleResult1.metadata),
		TextTruncate = Enum.TextTruncate.None,
		TextXAlignment = Enum.TextXAlignment.Left,
		tag = UseOptionSelectorGroupItemVariantsModuleResult1.metadata.tag,
		textStyle = list[2](UseMotionResult1.textTransparency, UseMotionResult.transparency, SupportingContentColor3),
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--metadata"
	}) else nil
	local Description = nil
	
	if WithDefaultsModuleResult1.description then
		local EscapeRichTextModuleResult = EscapeRichTextModule(WithDefaultsModuleResult1.description)
		local Tag = UseOptionSelectorGroupItemVariantsModuleResult1.description.tag
		local CResultEntry1 = CResult[4]
		
		if CResult[1] ~= SupportingContentColor3 or CResult[2] ~= Transparency or CResult[3] ~= TextTransparency then
			CResultEntry1 = list[2](UseMotionResult1.textTransparency, UseMotionResult.transparency, SupportingContentColor3)
			CResult[1] = SupportingContentColor3
			CResult[2] = Transparency
			CResult[3] = TextTransparency
			CResult[4] = CResultEntry1
		end
		local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--description"
		local Tag1 = UseOptionSelectorGroupItemVariantsModuleResult.description.tag
		local CResultEntry2 = CResult[9]
		
		if CResult[5] ~= Tag1 or CResult[6] ~= EscapeRichTextModuleResult or CResult[7] ~= CResultEntry1 or CResult[8] ~= Text then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				TextWrapped = true,
				RichText = true,
				LayoutOrder = 3,
				Text = EscapeRichTextModuleResult,
				TextXAlignment = Enum.TextXAlignment.Left,
				tag = Tag,
				textStyle = CResultEntry1,
				testId = Text
			})
			CResult[5] = Tag1
			CResult[6] = EscapeRichTextModuleResult
			CResult[7] = CResultEntry1
			CResult[8] = Text
			CResult[9] = CResultEntry2
		end
		Description = CResultEntry2
	else
		Description = nil
	end
	local config2 = {
		Icon = Icon,
		Text = ReactCompilerRuntimeModule.jsx(ViewModule, config1, {
			Label = JsxResult,
			Metadata = JsxResult1,
			Description = Description
		})
	}
	local Selectable = UseOptionSelectorGroupModuleResult.Selectable
	local Padding = UseOptionSelectorGroupItemVariantsModuleResult.container.padding
	local StrokeColor3_1 = UseOptionSelectorGroupItemVariantsModuleResult.container.stroke.Color3
	local Transparency2 = UseOptionSelectorGroupItemVariantsModuleResult.container.stroke.Transparency
	local Tag = UseOptionSelectorGroupItemVariantsModuleResult.container.tag
	local CResultEntry3 = CResult[21]
	
	if CResult[10] ~= Ref or CResult[11] ~= WithDefaultsModuleResult or CResult[12] ~= Selectable or (CResult[13] ~= _UDim2 or CResult[14] ~= Padding or CResult[15] ~= StrokeColor3_1 or CResult[16] ~= Transparency2 or CResult[17] ~= Tag or CResult[18] ~= Transparency or CResult[19] ~= UseResult or CResult[20] ~= UseMemoResult) then
		local StrokeColor3 = Stroke.Color3
		local Transparency1 = UseOptionSelectorGroupItemVariantsModuleResult.container.stroke.Transparency
		local CResultEntry = CResult[24]
		
		if CResult[22] ~= Transparency1 or CResult[23] ~= Transparency then
			CResultEntry = list[3](Stroke.Transparency, UseMotionResult.transparency)
			CResult[22] = Transparency1
			CResult[23] = Transparency
			CResult[24] = CResultEntry
		end
		local StrokeColor3_2 = UseOptionSelectorGroupItemVariantsModuleResult.container.stroke.Color3
		local CResultEntry4 = CResult[27]
		
		if CResult[25] ~= StrokeColor3_2 or CResult[26] ~= CResultEntry then
			CResultEntry4 = { Color = StrokeColor3, Transparency = CResultEntry }
			CResult[25] = StrokeColor3_2
			CResult[26] = CResultEntry
			CResult[27] = CResultEntry4
		end
		local Padding1 = UseOptionSelectorGroupItemVariantsModuleResult1.container.padding
		local Selectable1 = not WithDefaultsModuleResult1.isDisabled and UseOptionSelectorGroupModuleResult1.Selectable
		local CResultEntry5 = CResult[29]
		
		if CResult[28] ~= Selectable1 then
			CResultEntry5 = { Selectable = Selectable1 }
			CResult[28] = Selectable1
			CResult[29] = CResultEntry5
		end
		CResultEntry3 = WithCommonPropsModule(WithDefaultsModuleResult1, {
			stroke = CResultEntry4,
			Size = _UDim2,
			padding = Padding1,
			selection = CResultEntry5,
			cursor = UseMemoResult,
			onActivated = UseResult,
			isDisabled = WithDefaultsModuleResult1.isDisabled,
			tag = UseOptionSelectorGroupItemVariantsModuleResult1.container.tag,
			ref = Ref
		})
		CResult[10] = Ref
		CResult[11] = WithDefaultsModuleResult
		CResult[12] = Selectable
		CResult[13] = _UDim2
		CResult[14] = Padding
		CResult[15] = StrokeColor3_1
		CResult[16] = Transparency2
		CResult[17] = Tag
		CResult[18] = Transparency
		CResult[19] = UseResult
		CResult[20] = UseMemoResult
		CResult[21] = CResultEntry3
	end
	return ReactModule.createElement(ViewModule, CResultEntry3, {
		ItemInner = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = UseOptionSelectorGroupItemVariantsModuleResult1.itemInner.tag,
			Size = _UDim2,
			testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--content"
		}, config2)
	})
end))