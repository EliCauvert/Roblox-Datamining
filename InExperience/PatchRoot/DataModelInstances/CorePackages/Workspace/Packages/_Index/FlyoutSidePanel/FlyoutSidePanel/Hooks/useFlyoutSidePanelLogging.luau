-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local UseFlyoutTradesEntryExposureLoggingModule = require(FlyoutSidePanel.Hooks.useFlyoutTradesEntryExposureLogging)
local UseFlyoutProfileEntryExposureLoggingModule = require(FlyoutSidePanel.Hooks.useFlyoutProfileEntryExposureLogging)
local UseCTAChangeMorePageFlyoutButtonTextExposureLoggingModule = require(FlyoutSidePanel.Hooks.useCTAChangeMorePageFlyoutButtonTextExposureLogging)
local UseFlyoutTradesEntryImpressionLoggingModule = require(FlyoutSidePanel.Hooks.useFlyoutTradesEntryImpressionLogging)
local UseFlyoutSidePanelExposureLoggingModule = require(FlyoutSidePanel.Hooks.useFlyoutSidePanelExposureLogging)
local FFlagFlyoutTradesEntryExposureLoggingModule = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryExposureLogging)
local FFlagFlyoutProfileEntryExposureLoggingModule = require(FlyoutSidePanel.Flags.FFlagFlyoutProfileEntryExposureLogging)
local FFlagFlyoutTradesEntryImpressionLoggingModule = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryImpressionLogging)
local FFlagFlyoutSidePanelIxpEnabledModule = require(FlyoutSidePanel.Flags.FFlagFlyoutSidePanelIxpEnabled)
local FFlagEnableFlyoutSessionTrackingModule = require(FlyoutSidePanel.Flags.FFlagEnableFlyoutSessionTracking)
local UseFlyoutSessionTrackingModule = if FFlagEnableFlyoutSessionTrackingModule then require(FlyoutSidePanel.Hooks.useFlyoutSessionTracking) else nil
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableMeTabProfile = SharedFlagsModule.FFlagEnableMeTabProfile
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlagsModule.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled
local FFlagRenameMessagesToInboxIxpEnabled = SharedFlagsModule.FFlagRenameMessagesToInboxIxpEnabled
local UseRenameMessagesToInboxExposureLoggingModule = if FFlagRenameMessagesToInboxIxpEnabled then require(FlyoutSidePanel.Hooks.useRenameMessagesToInboxExposureLogging) else nil

return function(p1)
	-- upvalues: FFlagEnableFlyoutSessionTrackingModule (copy), UseFlyoutSessionTrackingModule (copy), FFlagFlyoutTradesEntryExposureLoggingModule (copy), UseFlyoutTradesEntryExposureLoggingModule (copy), FFlagFlyoutProfileEntryExposureLoggingModule (copy), FFlagEnableMeTabProfile (copy), UseFlyoutProfileEntryExposureLoggingModule (copy), FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled (copy), UseCTAChangeMorePageFlyoutButtonTextExposureLoggingModule (copy), FFlagRenameMessagesToInboxIxpEnabled (copy), UseRenameMessagesToInboxExposureLoggingModule (copy), FFlagFlyoutTradesEntryImpressionLoggingModule (copy), UseFlyoutTradesEntryImpressionLoggingModule (copy), FFlagFlyoutSidePanelIxpEnabledModule (copy), UseFlyoutSidePanelExposureLoggingModule (copy)
	if FFlagEnableFlyoutSessionTrackingModule then
		UseFlyoutSessionTrackingModule()
	end
	if FFlagFlyoutTradesEntryExposureLoggingModule then
		UseFlyoutTradesEntryExposureLoggingModule()
	end
	if FFlagFlyoutProfileEntryExposureLoggingModule and FFlagEnableMeTabProfile then
		UseFlyoutProfileEntryExposureLoggingModule()
	end
	if FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then
		UseCTAChangeMorePageFlyoutButtonTextExposureLoggingModule()
	end
	if FFlagRenameMessagesToInboxIxpEnabled then
		UseRenameMessagesToInboxExposureLoggingModule(p1)
	end
	if FFlagFlyoutTradesEntryImpressionLoggingModule then
		UseFlyoutTradesEntryImpressionLoggingModule(p1)
	end
	if FFlagFlyoutSidePanelIxpEnabledModule then
		UseFlyoutSidePanelExposureLoggingModule()
	end
end