local AppSplitView = script:FindFirstAncestor("AppSplitView")
local Parent = AppSplitView.Parent
local ReactModule = require(Parent.React)
local AppCompositionModule = require(Parent.AppComposition)
local SignalsModule = require(Parent.Signals)
local DisplayModule = require(Parent.Display)
local FFlagFixSplitPaneGamepadLayoutJitter = require(Parent.SharedFlags).FFlagFixSplitPaneGamepadLayoutJitter
local FFlagSplitPaneKeepRootStackMounted = require(Parent.SharedFlags).FFlagSplitPaneKeepRootStackMounted
local FFlagSplitPaneFixCollapseJank = require(Parent.SharedFlags).FFlagSplitPaneFixCollapseJank
local PaneResizerModule = require(AppSplitView.Components.PaneResizer)
local UseSplitViewResizeModule = require(AppSplitView.Hooks.useSplitViewResize)
local EnumsModule = require(AppSplitView.Common.Enums)
local SignalsReactModule = require(Parent.SignalsReact)
local View = require(Parent.Foundation).View
local CompositionStyleSheet = AppCompositionModule.CompositionStyleSheet
local CompositionTags = AppCompositionModule.CompositionTags
local GetRegionOverridesFunction = AppCompositionModule.getRegionOverrides
local RegionName = AppCompositionModule.RegionName

local function _(p1)
	-- upvalues: DisplayModule (copy)
	local DisplayStore = DisplayModule.GetDisplayStore(p1)
	
	return if DisplayStore.getPlatformScale then DisplayStore.getPlatformScale(p1) else 1
end

local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: GetRegionOverridesFunction (copy), RegionName (copy), DisplayModule (copy)
	local RegionOverrides = if GetRegionOverridesFunction and RegionName then GetRegionOverridesFunction(RegionName.NavigationRegion) else nil
	local WidthScale = if RegionOverrides and RegionOverrides.widthScale then RegionOverrides.widthScale else 0
	local DisplayStore = DisplayModule.GetDisplayStore(p1)
	
	return WidthScale * (if DisplayStore.getPlatformScale then DisplayStore.getPlatformScale(p1) else 1)
end)
local Computed1 = SignalsModule.createComputed(function(p1)
	-- upvalues: GetRegionOverridesFunction (copy), RegionName (copy), DisplayModule (copy)
	local RegionOverrides = if GetRegionOverridesFunction and RegionName then GetRegionOverridesFunction(RegionName.SupportRegion) else nil
	
	return DisplayModule.GetDisplayStore(p1).getViewportSize(p1).X * (if RegionOverrides and RegionOverrides.widthScale then RegionOverrides.widthScale else 0)
end)
local Computed2 = if FFlagSplitPaneFixCollapseJank then SignalsModule.createComputed(function(p1): Vector2
	-- upvalues: GetRegionOverridesFunction (copy), RegionName (copy), DisplayModule (copy)
	local RegionOverrides = if GetRegionOverridesFunction and RegionName then GetRegionOverridesFunction(RegionName.SupportRegion) else nil
	local DisplayStore = DisplayModule.GetDisplayStore(p1)
	local PlatformScale = if DisplayStore.getPlatformScale then DisplayStore.getPlatformScale(p1) else 1
	
	if not PlatformScale or PlatformScale == 0 then
		PlatformScale = 1
	end
	return Vector2.new((if RegionOverrides and RegionOverrides.minWidth then RegionOverrides.minWidth else 0) * PlatformScale, (if RegionOverrides and RegionOverrides.maxWidth then RegionOverrides.maxWidth else 1e999) * PlatformScale)
end) else nil
local BackgroundStyle = { Transparency = 1 }
local _UDim2 = if FFlagSplitPaneFixCollapseJank then UDim2.new(0, 0, 1, 0) else nil

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), Computed (copy), Computed1 (copy), EnumsModule (copy), FFlagSplitPaneFixCollapseJank (copy), Computed2 (copy), FFlagSplitPaneKeepRootStackMounted (copy), UseSplitViewResizeModule (copy), ReactModule (copy), CompositionTags (copy), FFlagFixSplitPaneGamepadLayoutJitter (copy), _UDim2 (copy), CompositionStyleSheet (copy), View (copy), BackgroundStyle (copy), PaneResizerModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(Computed)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Computed1)
	local UseSignalStateResult2 = if p1.navigationPane then if p1.navigationPane.width == nil then UseSignalStateResult else p1.navigationPane.width else 0
	local UseSignalStateResult3 = if p1.supportPane then if p1.supportPane.width == nil then UseSignalStateResult1 else p1.supportPane.width else 0
	local SupportPaneMode = p1.supportPaneMode or EnumsModule.SupportPaneMode.Normal
	local IsSupportPaneModeMatch = SupportPaneMode == EnumsModule.SupportPaneMode.Expanded
	local IsSupportPaneModeMatch1 = SupportPaneMode == EnumsModule.SupportPaneMode.Collapsed
	local IsSupportPaneModeMatch2 = SupportPaneMode == EnumsModule.SupportPaneMode.Collapsing
	local IsSupportPaneModeMatch3: boolean = IsSupportPaneModeMatch or SupportPaneMode == EnumsModule.SupportPaneMode.Expanding
	local NoIsSupportPaneModeMatch = not IsSupportPaneModeMatch
	local NoIsSupportPaneModeMatch2: boolean = p1.supportPane ~= nil and (not IsSupportPaneModeMatch3 and (not IsSupportPaneModeMatch1 and not IsSupportPaneModeMatch2))
	local HasOnSupportPaneWidthChanged: boolean = NoIsSupportPaneModeMatch2 and (p1.supportPane ~= nil and (p1.supportPane.resizable == EnumsModule.PaneResizable.Horizontal and p1.onSupportPaneWidthChanged ~= nil))
	local UseSignalStateResult31 = if FFlagSplitPaneFixCollapseJank then SignalsReactModule.useSignalState(Computed2) else nil
	local config = {
		navWidth = UseSignalStateResult2,
		supportWidth = UseSignalStateResult3,
		variant = p1.variant or EnumsModule.SplitVariant.SplitRight,
		hasWidthOverride = p1.supportPane ~= nil and p1.supportPane.width ~= nil,
		supportPaneMode = if FFlagSplitPaneFixCollapseJank then SupportPaneMode else nil,
		reopenSupportWidth = if FFlagSplitPaneFixCollapseJank and UseSignalStateResult31 and UseSignalStateResult3 > 0 then math.max(math.min(UseSignalStateResult3, UseSignalStateResult31.Y), UseSignalStateResult31.X) else nil,
		onSupportPaneWidthChanged = p1.onSupportPaneWidthChanged
	}
	
	if FFlagSplitPaneKeepRootStackMounted and IsSupportPaneModeMatch1 then
		config.supportWidth = 0
	end
	local UseSplitViewResizeModuleResult = UseSplitViewResizeModule(config)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: IsSupportPaneModeMatch3 (copy), UseSplitViewResizeModuleResult (copy), p1 (copy)
		if not IsSupportPaneModeMatch3 then
			UseSplitViewResizeModuleResult.onSupportAbsoluteSizeChanged(p2)
		end
		if p1.onSupportRegionRectChanged then
			p1.onSupportRegionRectChanged(p2)
		end
	end, {
		IsSupportPaneModeMatch3,
		UseSplitViewResizeModuleResult.onSupportAbsoluteSizeChanged,
		p1.onSupportRegionRectChanged
	})
	local Root = if IsSupportPaneModeMatch then CompositionTags.ContentRegion.Root else IsSupportPaneModeMatch1 and CompositionTags.SupportRegion.Collapsed or CompositionTags.SupportRegion.Root
	local XOffset: number? = nil
	local _UDim2_1 = nil
	local _UDim2_2 = nil
	
	if IsSupportPaneModeMatch then
		_UDim2_1 = UDim2.fromScale(0, 0)
		_UDim2_2 = UDim2.fromScale(1, 1)
	else
		_UDim2_1 = UseSplitViewResizeModuleResult.supportPosition
		_UDim2_2 = UseSplitViewResizeModuleResult.supportSize
		
		if FFlagFixSplitPaneGamepadLayoutJitter and _UDim2_2 == nil and SupportPaneMode == EnumsModule.SupportPaneMode.Normal and UseSignalStateResult3 > 0 then
			_UDim2_2 = UDim2.new(0, UseSignalStateResult3, 1, 0)
		end
		if FFlagSplitPaneFixCollapseJank then
			local OpenSupportWidth = UseSplitViewResizeModuleResult.openSupportWidth or UseSignalStateResult3
			
			if IsSupportPaneModeMatch1 then
				_UDim2_2 = _UDim2
				XOffset = OpenSupportWidth
			elseif UseSplitViewResizeModuleResult.supportSize == nil and SupportPaneMode == EnumsModule.SupportPaneMode.Normal and OpenSupportWidth > 0 then
				_UDim2_2 = UDim2.new(0, OpenSupportWidth, 1, 0)
			end
		end
	end
	local IsSupportResizerAbovePane = p1.supportResizerAbovePane == true
	local ZIndex: number = if IsSupportPaneModeMatch then 4 elseif NoIsSupportPaneModeMatch2 and not HasOnSupportPaneWidthChanged and not IsSupportResizerAbovePane then 3 else 1
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		CompositionStyleSheet = ReactModule.createElement(CompositionStyleSheet),
		NavigationPane = if p1.navigationPane then ReactModule.createElement(View, {
			ZIndex = 1,
			tag = CompositionTags.NavigationRegion.Root,
			Size = UDim2.new(0, UseSignalStateResult2, 1, 0),
			Interactable = NoIsSupportPaneModeMatch,
			backgroundStyle = BackgroundStyle
		}, { Slot = p1.navigationPane.element }) else nil,
		ContentPane = ReactModule.createElement(View, {
			ZIndex = 1,
			tag = CompositionTags.ContentRegion.Root,
			Position = UseSplitViewResizeModuleResult.contentPosition,
			Size = UseSplitViewResizeModuleResult.contentSize,
			Interactable = NoIsSupportPaneModeMatch,
			backgroundStyle = BackgroundStyle,
			onAbsoluteSizeChanged = p1.onContentRegionRectChanged,
			onAbsolutePositionChanged = p1.onContentRegionRectChanged
		}, p1.children),
		SupportPane = if p1.supportPane then ReactModule.createElement(View, {
			tag = Root,
			Position = _UDim2_1,
			Size = _UDim2_2,
			ZIndex = ZIndex,
			backgroundStyle = BackgroundStyle,
			onAbsoluteSizeChanged = UseResult,
			onAbsolutePositionChanged = p1.onSupportRegionRectChanged
		}, {
			Slot = if FFlagSplitPaneFixCollapseJank then ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = if XOffset == nil then UDim2.fromScale(1, 1) else UDim2.new(0, XOffset, 1, 0),
				Visible = XOffset == nil
			}, { Content = p1.supportPane.element }) else p1.supportPane.element
		}) else nil,
		SupportResizer = if NoIsSupportPaneModeMatch2 then ReactModule.createElement(PaneResizerModule, {
			Name = "SupportResizer",
			interactive = HasOnSupportPaneWidthChanged,
			position = UseSplitViewResizeModuleResult.resizerPosition,
			hitWidth = UseSplitViewResizeModuleResult.resizerHitWidth,
			ZIndex = if HasOnSupportPaneWidthChanged or IsSupportResizerAbovePane then 3 else 2,
			onDrag = if HasOnSupportPaneWidthChanged then UseSplitViewResizeModuleResult.onResizerDrag else nil,
			onDragEnd = if HasOnSupportPaneWidthChanged then UseSplitViewResizeModuleResult.onResizerDragEnd else nil
		}) else nil
	})
end)