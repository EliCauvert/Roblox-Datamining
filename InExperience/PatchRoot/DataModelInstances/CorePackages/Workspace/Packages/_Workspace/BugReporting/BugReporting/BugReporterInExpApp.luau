local Parent = script:FindFirstAncestor("BugReporting").Parent
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local BugReporterInExpContainerModule = require(script.Parent.BugReporterInExpContainer)
local BugReporterInExpResultModalModule = require(script.Parent.BugReporterInExpResultModal)
local GetInExpBugReportStoreModule = require(script.Parent.Stores.GetInExpBugReportStore)

return function()
	-- upvalues: GetInExpBugReportStoreModule (copy), ReactModule (copy), BugReporterInExpContainerModule (copy), BugReporterInExpResultModalModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy)
	local InExpBugReportStoreModule = GetInExpBugReportStoreModule(false)
	local UseReportIdResult = InExpBugReportStoreModule.useReportId()
	local UseResultResult = InExpBugReportStoreModule.useResult()
	local Element = if UseReportIdResult == nil then if UseResultResult == nil then nil else ReactModule.createElement(BugReporterInExpResultModalModule, {
		succeeded = UseResultResult == "succeeded",
		onClose = InExpBugReportStoreModule.dismissResult
	}) else ReactModule.createElement(BugReporterInExpContainerModule, {
		key = tostring(UseReportIdResult),
		onClose = InExpBugReportStoreModule.close,
		onReportComplete = InExpBugReportStoreModule.showResult
	})
	
	return if Element == nil then nil else ReactModule.createElement(FocusRoot, {
		isIsolated = true,
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
	}, { Content = Element })
end