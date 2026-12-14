local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local OrientationModule = require(Foundation.Enums.Orientation)
local OptionSelectorGroupSizeModule = require(Foundation.Enums.OptionSelectorGroupSize)
local _ = require(Foundation.Enums.FillBehavior)
local InputLabelModule = require(Foundation.Components.InputLabel)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local OptionSelectorGroupContextModule = require(script.Parent.OptionSelectorGroupContext)
local UseOptionSelectorGroupVariantsModule = require(script.Parent.useOptionSelectorGroupVariants)
local config = {
	Selectable = true,
	testId = "--foundation-option-selector-group",
	orientation = OrientationModule.Vertical,
	size = OptionSelectorGroupSizeModule.Medium
}

local function OptionSelectorGroupInner(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), OptionSelectorGroupSizeModule (copy), UseOptionSelectorGroupVariantsModule (copy), ReactModule (copy), WithCommonPropsModule (copy), InputLabelModule (copy), OptionSelectorGroupContextModule (copy), ViewModule (copy)
	local Props = nil
	local CResult = ReactCompilerRuntimeModule.c(21)
	Props = p1.props
	local UseOptionSelectorGroupVariantsModuleResult = UseOptionSelectorGroupVariantsModule(UseTokensModule(), Props.size or OptionSelectorGroupSizeModule.Medium, Props.orientation)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), Props (ref)
		return {
			value = p1.value,
			onValueChanged = p1.onValueChanged,
			orientation = Props.orientation,
			Selectable = Props.Selectable,
			testId = Props.testId,
			size = p1.sizeOverride,
			fillBehavior = p1.fillBehaviorOverride
		}
	end, {
		p1.value, p1.onValueChanged, Props.orientation, Props.Selectable, Props.testId,
		p1.sizeOverride, p1.fillBehaviorOverride
	})
	local Tag = UseOptionSelectorGroupVariantsModuleResult.container.tag
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= p1.props or CResult[2] ~= p1.ref or CResult[3] ~= Tag then
		CResultEntry = WithCommonPropsModule(Props, {
			tag = UseOptionSelectorGroupVariantsModuleResult.container.tag,
			ref = p1.ref
		})
		local Ref = p1.ref
		CResult[1] = p1.props
		CResult[2] = Ref
		CResult[3] = Tag
		CResult[4] = CResultEntry
	end
	local Legend2 = nil
	if Props.legend == nil then
		Legend2 = nil
	else
		local Legend = Props.legend
		local Size = UseOptionSelectorGroupVariantsModuleResult.legend.size
		local Text = ("" .. tostring(Props.testId)) .. "--legend"
		local Legend1 = p1.props.legend
		local CResultEntry1 = CResult[8]
		
		if CResult[5] ~= Legend1 or CResult[6] ~= Size or CResult[7] ~= Text then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(InputLabelModule, {
				LayoutOrder = 1,
				Text = Legend,
				size = Size,
				testId = Text
			})
			CResult[5] = Legend1
			CResult[6] = Size
			CResult[7] = Text
			CResult[8] = CResultEntry1
		end
		Legend2 = CResultEntry1
	end
	local Tag1 = UseOptionSelectorGroupVariantsModuleResult.list.tag
	local Text = ("" .. tostring(Props.testId)) .. "--list"
	local CResultEntry2 = CResult[11]
	
	if CResult[9] ~= Tag1 or CResult[10] ~= Text then
		CResultEntry2 = { LayoutOrder = 2, tag = Tag1, testId = Text }
		CResult[9] = Tag1
		CResult[10] = Text
		CResult[11] = CResultEntry2
	end
	local CResultEntry3 = CResult[13]
	
	if CResult[12] ~= UseMemoResult then
		CResultEntry3 = { value = UseMemoResult }
		CResult[12] = UseMemoResult
		CResult[13] = CResultEntry3
	end
	local Children = Props.children
	local Children1 = p1.props.children
	local _ = CResult[19]
	local _ = CResult[20]
	local CResultEntry4 = CResult[21]
	
	if CResult[14] ~= Children1 or CResult[15] ~= CResultEntry or CResult[16] ~= Legend2 or CResult[17] ~= CResultEntry2 or CResult[18] ~= CResultEntry3 then
		local Element = ReactModule.createElement(OptionSelectorGroupContextModule.Provider, CResultEntry3, Children)
		local Element1 = ReactModule.createElement(ViewModule, CResultEntry2, { OptionSelectorGroupContext = Element })
		CResultEntry4 = ReactModule.createElement(ViewModule, CResultEntry, { Legend = Legend2, List = Element1 })
		CResult[14] = Children1
		CResult[15] = CResultEntry
		CResult[16] = Legend2
		CResult[17] = CResultEntry2
		CResult[18] = CResultEntry3
		CResult[19] = Element
		CResult[20] = Element1
		CResult[21] = CResultEntry4
	end
	return CResultEntry4
end

local function OptionSelectorGroup(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), OptionSelectorGroupInner (copy)
	local Props = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(7)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Props = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(Props.value)
	Callback = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: Props (ref), Callback (ref)
		if Props.value ~= nil then
			Callback(Props.value)
		end
	end, { Props.value })
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: Callback (ref), Props (ref)
		Callback(p2)
		Props.onValueChanged(p2)
	end, { Callback, Props.onValueChanged })
	local CResultEntry = CResult[7]
	
	if CResult[1] ~= p1.fillBehavior or CResult[2] ~= p1.size or CResult[3] ~= Ref or CResult[4] ~= WithDefaultsModuleResult or CResult[5] ~= UseStateResult or CResult[6] ~= UseResult then
		CResultEntry = ReactCompilerRuntimeModule.jsx(OptionSelectorGroupInner, {
			props = Props,
			sizeOverride = p1.size,
			fillBehaviorOverride = p1.fillBehavior,
			value = UseStateResult,
			onValueChanged = UseResult,
			ref = Ref
		})
		local Size = p1.size
		CResult[1] = p1.fillBehavior
		CResult[2] = Size
		CResult[3] = Ref
		CResult[4] = WithDefaultsModuleResult
		CResult[5] = UseStateResult
		CResult[6] = UseResult
		CResult[7] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(OptionSelectorGroup, true)

return ReactModule.memo(ReactModule.forwardRef(OptionSelectorGroup))