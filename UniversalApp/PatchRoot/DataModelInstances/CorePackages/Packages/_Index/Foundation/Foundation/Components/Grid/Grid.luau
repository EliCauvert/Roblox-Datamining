local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local GridStyleSheetModule = require(script.Parent.GridStyleSheet)
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Providers.Responsive.ResponsiveContext)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetGridMetricsModule = require(Foundation.Utility.getGridMetrics)
local UseBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local UseResponsiveModule = require(Foundation.Providers.Responsive.useResponsive)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	[Enum.ItemLineAlignment.Start] = "items-start",
	[Enum.ItemLineAlignment.Center] = "items-center",
	[Enum.ItemLineAlignment.End] = "items-end"
}
local config1 = {
	tag = "size-full-0 auto-y",
	Wraps = true,
	testId = "--foundation-grid",
	align = Enum.ItemLineAlignment.Start,
	SortOrder = Enum.SortOrder.LayoutOrder
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseResponsiveModule (copy), ReactModule (copy), UseBreakpointModule (copy), GetGridMetricsModule (copy), BreakpointModule (copy), config (copy), WithCommonPropsModule (copy), ViewModule (copy), GridStyleSheetModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(39)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config1)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	local UseResponsiveModuleResult = UseResponsiveModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseBreakpointModuleResult, UseBreakpointModuleResult2 = UseBreakpointModule(UseStateResult)
	local GridMetricsModule = GetGridMetricsModule(UseResponsiveModuleResult.config, UseBreakpointModuleResult, UseBreakpointModuleResult2.X)
	local Width = UseResponsiveModuleResult.config.breakpoint.widths[BreakpointModule.XLarge]
	local Entry = config[CResultEntry.align]
	local CResultEntry1 = CResult[5]
	
	if CResult[3] ~= Ref or CResult[4] ~= CResultEntry then
		CResultEntry1 = WithCommonPropsModule(CResultEntry, { tag = CResultEntry.tag, ref = Ref })
		CResult[3] = Ref
		CResult[4] = CResultEntry
		CResult[5] = CResultEntry1
	end
	local CResultEntry2 = CResult[7]
	
	if CResult[6] ~= true then
		CResultEntry2 = { tag = "size-full-0", ref = UseStateResult2 }
		CResult[6] = true
		CResult[7] = CResultEntry2
	end
	local _Vector2 = Vector2.new(Width, 1e999)
	local _ = CResult[9]
	local CResultEntry3 = CResult[10]
	
	if CResult[8] ~= _Vector2 then
		local UISizeConstraint = ReactCompilerRuntimeModule.el("UISizeConstraint", { MaxSize = _Vector2 }, nil, ReactCompilerRuntimeModule.P)
		CResultEntry3 = ReactModule.createElement(ViewModule, CResultEntry2, { GridMeasureSizeConstraint = UISizeConstraint })
		CResult[8] = _Vector2
		CResult[9] = UISizeConstraint
		CResult[10] = CResultEntry3
	end
	local Text = "col flex-x-fill size-full-0 auto-y " .. tostring(Entry)
	local X = UseBreakpointModuleResult2.X
	local CResultEntry4 = CResult[13]
	
	if CResult[11] ~= UseBreakpointModuleResult or CResult[12] ~= X then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(GridStyleSheetModule, {
			breakpoint = UseBreakpointModuleResult,
			containerWidth = X
		})
		CResult[11] = UseBreakpointModuleResult
		CResult[12] = X
		CResult[13] = CResultEntry4
	end
	local _UDim2 = UDim2.fromOffset(UseBreakpointModuleResult2.X, 0)
	local _UDim3 = if CResultEntry.Wraps then nil else UDim.new(0, GridMetricsModule.gutterWidth)
	local SortOrder = CResultEntry.SortOrder
	local Horizontal = Enum.FillDirection.Horizontal
	local SpaceBetween = if CResultEntry.Wraps then Enum.UIFlexAlignment.SpaceBetween else nil
	local Wraps = CResultEntry.Wraps
	local CResultEntry6 = CResult[18]
	
	if CResult[14] ~= SortOrder or CResult[15] ~= Wraps or CResult[16] ~= _UDim3 or CResult[17] ~= SpaceBetween then
		CResultEntry6 = {
			Padding = _UDim3,
			SortOrder = SortOrder,
			FillDirection = Horizontal,
			HorizontalFlex = SpaceBetween,
			Wraps = Wraps
		}
		CResult[14] = SortOrder
		CResult[15] = Wraps
		CResult[16] = _UDim3
		CResult[17] = SpaceBetween
		CResult[18] = CResultEntry6
	end
	local _Vector21 = Vector2.new(Width, 1e999)
	local UISizeConstraint = CResult[20]
	
	if CResult[19] ~= _Vector21 then
		UISizeConstraint = ReactCompilerRuntimeModule.el("UISizeConstraint", { MaxSize = _Vector21 }, nil, ReactCompilerRuntimeModule.P)
		CResult[19] = _Vector21
		CResult[20] = UISizeConstraint
	end
	local _UDim = UDim.new(0, GridMetricsModule.margin)
	local _UDim1 = UDim.new(0, GridMetricsModule.margin)
	local CResultEntry5 = CResult[23]
	
	if CResult[21] ~= _UDim or CResult[22] ~= _UDim1 then
		CResultEntry5 = ReactCompilerRuntimeModule.el("UIPadding", { PaddingLeft = _UDim, PaddingRight = _UDim1 }, nil, ReactCompilerRuntimeModule.P)
		CResult[21] = _UDim
		CResult[22] = _UDim1
		CResult[23] = CResultEntry5
	end
	local CResultEntry7 = CResult[26]
	
	if CResult[24] ~= UISizeConstraint or CResult[25] ~= CResultEntry5 then
		CResultEntry7 = {
			GridSizeConstraint = UISizeConstraint,
			GridMargin = CResultEntry5
		}
		CResult[24] = UISizeConstraint
		CResult[25] = CResultEntry5
		CResult[26] = CResultEntry7
	end
	local Children = CResultEntry.children
	local JsxResult1 = CResult[31]
	
	if CResult[27] ~= Children or CResult[28] ~= _UDim2 or CResult[29] ~= CResultEntry6 or CResult[30] ~= CResultEntry7 then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "auto-y", Size = _UDim2, layout = CResultEntry6 }, CResultEntry7, Children)
		CResult[27] = Children
		CResult[28] = _UDim2
		CResult[29] = CResultEntry6
		CResult[30] = CResultEntry7
		CResult[31] = JsxResult1
	end
	local JsxResult = CResult[35]
	
	if CResult[32] ~= Text or (CResult[33] ~= CResultEntry4 or CResult[34] ~= JsxResult1) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Text }, { GridStyleSheet = CResultEntry4, Grid = JsxResult1 })
		CResult[32] = Text
		CResult[33] = CResultEntry4
		CResult[34] = JsxResult1
		CResult[35] = JsxResult
	end
	local Element = CResult[39]
	
	if CResult[36] ~= CResultEntry1 or (CResult[37] ~= CResultEntry3 or CResult[38] ~= JsxResult) then
		Element = ReactModule.createElement(ViewModule, CResultEntry1, { GridMeasure = CResultEntry3, GridAlignment = JsxResult })
		CResult[36] = CResultEntry1
		CResult[37] = CResultEntry3
		CResult[38] = JsxResult
		CResult[39] = Element
	end
	return Element
end))