local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ControlStateModule = require(Foundation.Enums.ControlState)
local IconSizeModule = require(Foundation.Enums.IconSize)
local MorphingRowModule = require(script.Parent.MorphingRow)
local _ = require(script.Parent.MorphingRowIndicator)
local NavigationRailItemContextModule = require(script.Parent.NavigationRailItemContext)
local NavigationRailItemIconModule = require(script.Parent.NavigationRailItemIcon)
local NavigationRailTooltipModule = require(script.Parent.NavigationRailTooltip)
local SectionHeaderModule = require(script.Parent.SectionHeader)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetIndicatorRingModule = require(script.Parent.getIndicatorRing)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	collapsedLabels = false,
	hasDivider = false,
	isActive = false,
	isCollapsed = false,
	testId = "--foundation-navigation-rail-item"
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), NavigationRailItemContextModule (copy), ControlStateModule (copy), IconSizeModule (copy), NavigationRailItemIconModule (copy), GetIndicatorRingModule (copy), WithCommonPropsModule (copy), SectionHeaderModule (copy), MorphingRowModule (copy), NavigationRailTooltipModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(18)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseTokensModuleResult = UseTokensModule()
	local UseContextResult = ReactModule.useContext(NavigationRailItemContextModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState(ControlStateModule.Default)
	UseRefResult = ReactModule.useRef(nil)
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: UseRefResult (ref)
		return UseRefResult.current
	end, {})
	local NoIsCollapsed: boolean = UseContextResult.heldWidth ~= nil and not WithDefaultsModuleResult1.isCollapsed
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), UseTokensModuleResult (ref), ReactModule (upval)
		return ReactModule.createBinding(if WithDefaultsModuleResult1.isCollapsed then UseTokensModuleResult.Size.Size_1800 else UseTokensModuleResult.Size.Size_100 * 64)
	end, {
		WithDefaultsModuleResult1.isCollapsed,
		UseTokensModuleResult
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), WithDefaultsModuleResult1 (ref)
		return ReactModule.createBinding(if WithDefaultsModuleResult1.isCollapsed then 1 else 0)
	end, { WithDefaultsModuleResult1.isCollapsed })
	local RailWidth = UseContextResult.railWidth or UseMemoResult
	local CollapseProgress = UseContextResult.collapseProgress or UseMemoResult1
	local HasOnActivated: boolean = WithDefaultsModuleResult1.onActivated ~= nil or WithDefaultsModuleResult1.onRailActivated ~= nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: WithDefaultsModuleResult1 (ref)
		local OnActivatedFunction: () -> () = WithDefaultsModuleResult1.onActivated
		
		if OnActivatedFunction ~= nil then
			OnActivatedFunction()
			
			return
		end
		local OnRailActivatedFunction: (any) -> () = WithDefaultsModuleResult1.onRailActivated
		local Id = WithDefaultsModuleResult1.id
		
		if OnRailActivatedFunction ~= nil and Id ~= nil then
			OnRailActivatedFunction(Id)
		end
	end, {
		WithDefaultsModuleResult1.onActivated,
		WithDefaultsModuleResult1.onRailActivated,
		WithDefaultsModuleResult1.id
	})
	local SelectedIcon = WithDefaultsModuleResult1.isActive and WithDefaultsModuleResult1.selectedIcon
	local JsxResult = ReactCompilerRuntimeModule.jsx(NavigationRailItemIconModule, {
		icon = if SelectedIcon then WithDefaultsModuleResult1.selectedIcon else WithDefaultsModuleResult1.icon,
		isActive = WithDefaultsModuleResult1.isActive,
		size = IconSizeModule.Medium,
		style = if WithDefaultsModuleResult1.isActive then UseTokensModuleResult.Color.Content.Emphasis else UseTokensModuleResult.Color.Content.Default,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon"
	})
	local IndicatorRingModule, IndicatorRingModule2 = GetIndicatorRingModule(UseTokensModuleResult, UseContextResult.backgroundStyle or UseTokensModuleResult.Color.Common.NavigationBar, WithDefaultsModuleResult1.indicator and WithDefaultsModuleResult1.indicator.value, WithDefaultsModuleResult1.collapsedLabels, WithDefaultsModuleResult1.isActive, if HasOnActivated then UseStateResult else ControlStateModule.Default)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= WithDefaultsModuleResult then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = "col size-full-0 auto-y" })
		CResult[1] = WithDefaultsModuleResult
		CResult[2] = CResultEntry
	end
	local HasDivider = WithDefaultsModuleResult1.hasDivider
	local SectionTitle = WithDefaultsModuleResult1.sectionTitle
	local IsCollapsed = WithDefaultsModuleResult1.isCollapsed
	local TestId = WithDefaultsModuleResult1.testId
	local HasDivider1 = WithDefaultsModuleResult.hasDivider
	local IsCollapsed1 = WithDefaultsModuleResult.isCollapsed
	local SectionTitle1 = WithDefaultsModuleResult.sectionTitle
	local TestId1 = WithDefaultsModuleResult.testId
	local CResultEntry1 = CResult[13]
	
	if CResult[3] ~= HasDivider1 or CResult[4] ~= IsCollapsed1 or CResult[5] ~= SectionTitle1 or CResult[6] ~= TestId1 or CResult[7] ~= UseContextResult.heldWidth or CResult[8] ~= UseContextResult.isResizing or CResult[9] ~= UseContextResult.isTargetCollapsed or CResult[10] ~= NoIsCollapsed or CResult[11] ~= RailWidth or CResult[12] ~= CollapseProgress then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(SectionHeaderModule, {
			hasSectionPadding = true,
			hasDivider = HasDivider,
			sectionTitle = SectionTitle,
			isCompact = IsCollapsed,
			isTargetCollapsed = UseContextResult.isTargetCollapsed,
			testId = TestId,
			isHeld = NoIsCollapsed,
			heldWidth = UseContextResult.heldWidth,
			isResizing = UseContextResult.isResizing,
			collapseProgress = CollapseProgress,
			railWidth = RailWidth
		})
		local IsResizing = UseContextResult.isResizing
		local IsTargetCollapsed = UseContextResult.isTargetCollapsed
		CResult[3] = HasDivider1
		CResult[4] = IsCollapsed1
		CResult[5] = SectionTitle1
		CResult[6] = TestId1
		CResult[7] = UseContextResult.heldWidth
		CResult[8] = IsResizing
		CResult[9] = IsTargetCollapsed
		CResult[10] = NoIsCollapsed
		CResult[11] = RailWidth
		CResult[12] = CollapseProgress
		CResult[13] = CResultEntry1
	end
	local JsxResult1 = ReactCompilerRuntimeModule.jsx(MorphingRowModule, {
		railWidth = RailWidth,
		collapseProgress = CollapseProgress,
		showCaption = WithDefaultsModuleResult1.collapsedLabels,
		showSideLabel = WithDefaultsModuleResult1.collapsedLabels or not WithDefaultsModuleResult1.isCollapsed,
		rowRef = UseRefResult,
		text = WithDefaultsModuleResult1.text,
		icon = JsxResult,
		indicator = WithDefaultsModuleResult1.indicator,
		indicatorMask = IndicatorRingModule,
		indicatorPlate = IndicatorRingModule2,
		onStateChanged = UseStateResult2,
		isActive = WithDefaultsModuleResult1.isActive,
		isResizing = UseContextResult.isResizing,
		onActivated = if HasOnActivated then UseResult else nil,
		testId = WithDefaultsModuleResult1.testId
	})
	local TooltipText = WithDefaultsModuleResult1.tooltipText or WithDefaultsModuleResult1.text
	local NoCollapsedLabels: boolean = WithDefaultsModuleResult1.isCollapsed and not WithDefaultsModuleResult1.collapsedLabels
	local IsUseStateResultMatch = UseStateResult == ControlStateModule.Hover
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--tooltip"
	local CResultEntry2 = CResult[18]
	
	if CResult[14] ~= TooltipText or CResult[15] ~= NoCollapsedLabels or CResult[16] ~= IsUseStateResultMatch or CResult[17] ~= Text then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(NavigationRailTooltipModule, {
			title = TooltipText,
			anchorRef = UseRefResult,
			noLabel = NoCollapsedLabels,
			isHovered = IsUseStateResultMatch,
			testId = Text
		})
		CResult[14] = TooltipText
		CResult[15] = NoCollapsedLabels
		CResult[16] = IsUseStateResultMatch
		CResult[17] = Text
		CResult[18] = CResultEntry2
	end
	return ReactModule.createElement(ViewModule, CResultEntry, {
		SectionHeader = CResultEntry1,
		Row = JsxResult1,
		Tooltip = CResultEntry2
	})
end))