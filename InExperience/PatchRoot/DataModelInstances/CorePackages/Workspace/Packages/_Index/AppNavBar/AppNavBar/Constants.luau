-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAppIaHomeSubTab = SharedFlagsModule.FFlagAppIaHomeSubTab
local FFlagAppIaHomeCampaignSubTab = SharedFlagsModule.FFlagAppIaHomeCampaignSubTab
local FFlagEnableIsChartsInSubTab = SharedFlagsModule.FFlagEnableIsChartsInSubTab
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local StudioCtaEventInfo = {
	STUDIO_CTA_EVENT_CONTEXT = "StudioCTA",
	STUDIO_CTA_EVENT_NAME_OPEN = "OpenStudioCreatePage",
	STUDIO_CTA_EVENT_NAME_MOUNT = "MountStudioButton",
	HOME_CONTAINER_SUB_TAB_PAGES = if FFlagAppIaHomeSubTab then { AppPage.Home, AppPage.Games } else nil
}

if FFlagEnableIsChartsInSubTab and FFlagAppIaHomeSubTab and not FlyoutSidePanelIXP.isChartsInSubTab() then
	table.remove(StudioCtaEventInfo.HOME_CONTAINER_SUB_TAB_PAGES, 2)
end
if FFlagAppIaHomeCampaignSubTab and FFlagAppIaHomeSubTab then
	table.insert(StudioCtaEventInfo.HOME_CONTAINER_SUB_TAB_PAGES, AppPage.Campaign)
end
return StudioCtaEventInfo