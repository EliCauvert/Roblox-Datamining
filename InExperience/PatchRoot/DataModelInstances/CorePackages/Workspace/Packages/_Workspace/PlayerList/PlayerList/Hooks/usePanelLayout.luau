-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local SignalsReactModule = require(Parent1.SignalsReact)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local ConstantsModule = require(Parent.Common.Constants)
local ComputeMobilePanelSizeModule = require(Parent.Common.computeMobilePanelSize)
local ComputeDesktopPanelHeightModule = require(Parent.Common.computeDesktopPanelHeight)
local PanelContentHeightStoreModule = require(Parent.Common.PanelContentHeightStore)
local LayoutValuesContextModule = require(Parent.Common.LayoutValuesContext)
local GetDeviceBottomInsetModule = require(Parent.Common.getDeviceBottomInset)
local UseViewportSizeModule = require(Parent.Hooks.useViewportSize)
local FFlagPlayerListReskinModule = require(Parent.Flags.FFlagPlayerListReskin)
local FFlagPlayerListFixPlatformLeaderboardSizingModule = require(Parent.Flags.FFlagPlayerListFixPlatformLeaderboardSizing)

return function(p1, p2: number, p3)
	-- upvalues: UseViewportSizeModule (copy), UseTokensFunction (copy), ReactModule (copy), LayoutValuesContextModule (copy), SignalsReactModule (copy), PanelContentHeightStoreModule (copy), ConstantsModule (copy), UseScaledValueFunction (copy), GetDeviceBottomInsetModule (copy), ComputeMobilePanelSizeModule (copy), FFlagPlayerListReskinModule (copy), FFlagPlayerListFixPlatformLeaderboardSizingModule (copy), ComputeDesktopPanelHeightModule (copy)
	local UseViewportSizeModuleResult = UseViewportSizeModule()
	local UseTokensResult = UseTokensFunction()
	local Scale = UseTokensResult.Config.UI.Scale
	local TopBarOffset = ReactModule.useContext(LayoutValuesContextModule).TopBarOffset or 0
	local UseSignalStateResult: number = SignalsReactModule.useSignalState(PanelContentHeightStoreModule.getBodyContentHeight)
	local ScaledHeaderHeight = ConstantsModule.HEADER_HEIGHT * Scale
	local ScaledColumnHeaderHeight = ConstantsModule.COLUMN_HEADER_HEIGHT * Scale
	local ScaledPlatformRowHeight = ConstantsModule.PLATFORM_ROW_HEIGHT * Scale
	local ScaledRowPitch = ConstantsModule.ROW_PITCH * Scale
	local ScaledStatColumnWidth = ConstantsModule.STAT_COLUMN_WIDTH * Scale
	local ScaledPeopleMinWidth = ConstantsModule.PEOPLE_MIN_WIDTH * Scale
	local Size200: number = UseTokensResult.Size.Size_200
	local UseScaledValueResult = UseScaledValueFunction(ConstantsModule.PANEL_SIZE_MIN_CAP)
	local UseScaledValueResult1 = UseScaledValueFunction(ConstantsModule.PANEL_SIZE_MAX_CAP)
	local MobileMaxStatColumns = if p1 then ConstantsModule.MOBILE_MAX_STAT_COLUMNS else ConstantsModule.DESKTOP_MAX_STAT_COLUMNS
	local NewScaledPeopleMinWidth = ScaledPeopleMinWidth + math.min(p2, MobileMaxStatColumns) * ScaledStatColumnWidth
	local X = nil
	local Y = nil
	
	if p1 then
		local Largest = math.max(ConstantsModule.MOBILE_EDGE_GAP, ConstantsModule.MOBILE_EDGE_GAP * Scale)
		local MobilePanelSizeModule = ComputeMobilePanelSizeModule(UseViewportSizeModuleResult, UseScaledValueResult, UseScaledValueResult1, TopBarOffset + Largest + GetDeviceBottomInsetModule() + Largest)
		X = MobilePanelSizeModule.X
		Y = MobilePanelSizeModule.Y
	else
		X = if p3 then ConstantsModule.PLATFORM_PANEL_WIDTH * Scale else 2 * Size200 + NewScaledPeopleMinWidth
		local NewScaledHeaderHeight = ScaledHeaderHeight + ConstantsModule.PANEL_HEADER_DIVIDER_HEIGHT * Scale
		
		if FFlagPlayerListReskinModule and p3 then
			NewScaledHeaderHeight += ConstantsModule.PANEL_TABS_HEIGHT * Scale
		end
		local NewNewScaledHeaderHeight = NewScaledHeaderHeight + UseSignalStateResult
		local NewScaledColumnHeaderHeight = ScaledColumnHeaderHeight + ConstantsModule.DESKTOP_MIN_VISIBLE_ROWS * ScaledRowPitch
		
		if FFlagPlayerListFixPlatformLeaderboardSizingModule and p3 then
			NewScaledColumnHeaderHeight = math.max(NewScaledColumnHeaderHeight, ConstantsModule.PLATFORM_BODY_MIN_HEIGHT * Scale)
		end
		Y = ComputeDesktopPanelHeightModule(UseViewportSizeModuleResult.Y, NewNewScaledHeaderHeight, NewScaledHeaderHeight + NewScaledColumnHeaderHeight)
	end
	return {
		panelWidth = X,
		panelHeight = Y,
		headerHeight = ScaledHeaderHeight,
		columnHeaderHeight = ScaledColumnHeaderHeight,
		rowHeight = ScaledPlatformRowHeight,
		statWidth = ScaledStatColumnWidth,
		maxStatColumns = MobileMaxStatColumns
	}
end