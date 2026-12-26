-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local IconHostModule = require(script.Parent.IconHost)
local AnalyticsConstantsModule = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalyticsModule = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local ClosePeoplePageOpenedWithSideSheetModule = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local ToggleSideSheetModule = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagSideSheetOpenPeoplePage = require(InExperienceSideSheet.Flags).FFlagSideSheetOpenPeoplePage

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FFlagSideSheetOpenPeoplePage (copy), ClosePeoplePageOpenedWithSideSheetModule (copy), ToggleSideSheetModule (copy), SidesheetAnalyticsModule (copy), AnalyticsConstantsModule (copy), View (copy), IconHostModule (copy)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FFlagSideSheetOpenPeoplePage (upval), ClosePeoplePageOpenedWithSideSheetModule (upval), ToggleSideSheetModule (upval), SidesheetAnalyticsModule (upval), AnalyticsConstantsModule (upval)
		p1.onActivated()
		
		if FFlagSideSheetOpenPeoplePage then
			ClosePeoplePageOpenedWithSideSheetModule()
		end
		ToggleSideSheetModule(false)
		SidesheetAnalyticsModule.logSidesheetClosed(AnalyticsConstantsModule.Source.ItemSelected)
	end, { p1.onActivated })
	local UseRefResult = ReactModule.useRef(nil)
	
	return ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = p1.layoutOrder }, {
		IconHost = ReactModule.createElement(IconHostModule, { icon = p1.icon, notification = p1.notification }),
		ActivationOverlay = ReactModule.createElement(View, {
			tag = "size-full radius-circle",
			ZIndex = 10,
			onActivated = UseResult,
			selection = if p1.disableGamepadDirections then {
				NextSelectionLeft = if p1.disableGamepadDirections.left then UseRefResult else nil
			} else nil,
			ref = UseRefResult
		})
	})
end)