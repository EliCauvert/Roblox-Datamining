-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local LocalizationService = game:GetService("LocalizationService")
local LoggingProtocolModule = require(script:FindFirstAncestor("FlyoutSidePanel").Parent.LoggingProtocol)
local FlyoutContentSettingsModule = require(script.Parent.Parent.Config.FlyoutContentSettings)
local Default = LoggingProtocolModule.default
local FlyoutRemoveAddSessionInfo = game:DefineFastFlag("FlyoutRemoveAddSessionInfo", false)
local FlyoutRemoveLegacyMoreGridItemClick = game:DefineFastFlag("FlyoutRemoveLegacyMoreGridItemClick", false)
local Data = {
	eventName = "coreui_flyout_side_panel_open",
	description = "FlyoutSidePanel open event, source can be Home, Chat, or Charts",
	links = "https://roblox.atlassian.net/browse/APPEXP-3739",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutSidePanelOpenEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2025, 10, 30 }
}
local Data1 = {
	eventName = "coreui_flyout_side_panel_close",
	description = "FlyoutSidePanel close event, source can be click, swipe, or shield",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutSidePanelCloseEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2025, 10, 30 }
}
local Data2 = {
	eventName = "coreui_flyout_tooltip_show",
	description = "Flyout tooltip show event",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/9318",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutTooltipShowEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2026, 1, 21 }
}
local Data3 = {
	eventName = "coreui_flyout_tooltip_dismiss",
	description = "Flyout tooltip dismiss event, source can be click or shield",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutTooltipDismissEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2025, 10, 30 }
}
local Data4 = {
	eventName = "coreui_flyout_content_item_click",
	description = "FlyoutSidePanel content item click event",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutContentItemClickEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2025, 10, 30 }
}
local Data5 = {
	eventName = "coreui_flyout_content_item_impression",
	description = "FlyoutSidePanel content item impression event",
	links = "https://roblox.atlassian.net/browse/MKTUJ-5174",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutContentItemImpressionEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2026, 9, 3 }
}
local Data6 = {
	eventName = "coreui_flyout_switch_account_click",
	description = "Flyout switch account click",
	links = "",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FlyoutSwitchAccountClickEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2026, 11, 5 }
}

local function checkEventNameMappings(IntegrationId) --[[ Line: 83 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FlyoutContentSettingsModule (copy)
	return if IntegrationId and FlyoutContentSettingsModule.EventNameMappings[IntegrationId] then FlyoutContentSettingsModule.EventNameMappings[IntegrationId] else IntegrationId or ""
end

local function logEventHelper(p1, p2, p3)
	-- upvalues: FlyoutRemoveAddSessionInfo (copy), FlyoutContentSettingsModule (copy), Default (copy), checkEventNameMappings (copy)
	local IntegrationId = p3.integrationId
	Default:logRobloxTelemetryEvent(p1, if FlyoutRemoveAddSessionInfo then {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddPlaceInstanceId,
		Enum.TelemetryStandardizedField.AddOsInfo
	} else {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddPlaceInstanceId,
		Enum.TelemetryStandardizedField.AddSessionInfo,
		Enum.TelemetryStandardizedField.AddOsInfo
	}, {
		integration_id = checkEventNameMappings(IntegrationId),
		source = p3.source,
		local_timestamp = os.time(),
		count = p3.count
	}, p2)
end

local function sendMoreGridItemClickEvent_legacy(p1, ItemType, LocalUserId, Url) --[[ Line: 142 | Recovered 1 call inlined by the compiler ]]
	p1:setRBXEventStream("moreGridItem", "moreGridItemClick", {
		itemType = ItemType,
		localUserId = LocalUserId,
		url = Url
	})
end

return {
	onFlyoutSidePanelClosed = function(p1)
		-- upvalues: logEventHelper (copy), Data1 (copy)
		logEventHelper(Data1, "flyout_close", p1)
	end,
	onFlyoutTooltipShown = function(p1)
		-- upvalues: logEventHelper (copy), Data2 (copy)
		logEventHelper(Data2, "flyout_tooltip_show", p1)
	end,
	onFlyoutTooltipDismissed = function(p1)
		-- upvalues: logEventHelper (copy), Data3 (copy)
		logEventHelper(Data3, "flyout_tooltip_dismiss", p1)
	end,
	onFlyoutContentItemClicked = function(p1)
		-- upvalues: logEventHelper (copy), Data4 (copy), Data1 (copy)
		logEventHelper(Data4, "flyout_item_click", p1)
		logEventHelper(Data1, "flyout_close", p1)
	end,
	onFlyoutContentItemImpressed = function(p1)
		-- upvalues: logEventHelper (copy), Data5 (copy)
		logEventHelper(Data5, "flyout_item_impression", p1)
	end,
	onFlyoutSwitchAccountClicked = function(p1)
		-- upvalues: logEventHelper (copy), Data6 (copy)
		logEventHelper(Data6, "flyout_switch_account_click", p1)
	end,
	sendMoreLegacyAndFlyoutItemClickEvent = function(p1, p2, LocalUserId, Url)
		-- upvalues: FlyoutContentSettingsModule (copy), logEventHelper (copy), Data4 (copy), Data1 (copy), FlyoutRemoveLegacyMoreGridItemClick (copy), sendMoreGridItemClickEvent_legacy (copy), checkEventNameMappings (copy)
		local CheckEventNameMappingsResult = checkEventNameMappings(p2)
		local Data = {
			source = "click",
			integrationId = CheckEventNameMappingsResult
		}
		logEventHelper(Data4, "flyout_item_click", Data)
		logEventHelper(Data1, "flyout_close", Data)
		
		if not FlyoutRemoveLegacyMoreGridItemClick then
			sendMoreGridItemClickEvent_legacy(p1, CheckEventNameMappingsResult, LocalUserId, Url)
		end
	end,
	sendPageLoadEvent = function(p1, RootPageTitle)
		-- upvalues: LocalizationService (copy), logEventHelper (copy), Data (copy)
		p1:setRBXEventStream("AppRouter", "luaPageLoad", {
			page = "more",
			locale = LocalizationService.RobloxLocaleId,
			rootPageTitle = RootPageTitle
		})
		logEventHelper(Data, "flyout_open", { source = RootPageTitle })
	end
}