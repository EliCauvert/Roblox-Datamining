-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local TelemetryService = game:GetService("TelemetryService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Config = {
	eventName = "GlobalAutoFocusFailureCounter",
	throttlingPercentage = 10000,
	description = "Records the number of times we detect global autofocus failing. If focus is re-gained, this re-enables the app to increment the counter again.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 6, 17 }
}
local Config1 = {
	eventName = "GlobalAutoFocusRecoveryCounter",
	throttlingPercentage = 10000,
	description = "Records the number of times we detect global autofocus recovery. If focus is regained then and lost again, this re-enables the app to increment the counter again.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 6, 17 }
}
local Config2 = {
	eventName = "GlobalAutoFocusFailureEvent",
	throttlingPercentage = 10000,
	description = "Records data associated with global autofocus failing. If focus is re-gained, this re-enables the app to send another event.",
	backends = { "Points" },
	lastUpdated = { 26, 6, 17 }
}

return {
	sendAutoFocusFailureCounter = function(p1)
		-- upvalues: TelemetryService (copy), Config (copy)
		TelemetryService:LogCounter(Config, {
			customFields = {
				FailureReason = if #p1 == 0 then "NoFocusTargets" else "FocusingTargetFailed"
			}
		})
	end,
	sendAutoFocusRecoveryCounter = function()
		-- upvalues: TelemetryService (copy), Config1 (copy), RunService (copy)
		TelemetryService:LogCounter(Config1)
		
		if RunService:IsStudio() then
			warn("[GlobalFocusTelemetry] Global autofocus recovered")
		end
	end,
	sendAutoFocusFailureEvent = function(Object, List, List1, List2, PrevRoute, CurrentRoute, OverlayType)
		-- upvalues: GuiService (copy), TelemetryService (copy), Config2 (copy), RunService (copy)
		local FullNames = {
			SelectedCoreObject = if GuiService.SelectedCoreObject then GuiService.SelectedCoreObject:GetFullName() else "nil",
			SelectedObject = if GuiService.SelectedObject then GuiService.SelectedObject:GetFullName() else "nil",
			FocusedGuiObject = if Object then Object:GetFullName() else "nil",
			OverlayType = OverlayType,
			PrevRoute = PrevRoute,
			CurrentRoute = CurrentRoute
		}
		
		if List then
			for i, Value in List do
				FullNames["PrevFocusTarget" .. i] = if Value then Value:GetFullName() else "nil"
			end
		end
		for i1, Value1 in List1 do
			FullNames["FocusTarget" .. i1] = if Value1 then Value1:GetFullName() else "nil"
		end
		if List2.moderationOverlay then
			FullNames.FocusPriority = "ModerationOverlay"
		elseif List2.centralOverlay then
			FullNames.FocusPriority = "CentralOverlay"
		elseif List2.contextualMenu then
			FullNames.FocusPriority = "ContextualMenu"
		elseif List2.popUp then
			FullNames.FocusPriority = "PopUp"
		elseif List2.peekView then
			FullNames.FocusPriority = "PeekView"
		elseif List2.routerView then
			FullNames.FocusPriority = "RouterView"
		elseif List2.subRouterView then
			FullNames.FocusPriority = "SubRouterView"
		elseif List2.globalNavBar then
			FullNames.FocusPriority = "GlobalNavBar"
		elseif List2.searchBar then
			FullNames.FocusPriority = "SearchBar"
		elseif List2.auxiliaryView then
			FullNames.FocusPriority = "AuxiliaryView"
		elseif List2.headerView then
			FullNames.FocusPriority = "HeaderView"
		end
		for Text, Value2 in pairs(List2) do
			FullNames["FocusSurface_" .. Text:gsub("^%l", string.upper)] = if Value2 then Value2:GetFullName() else "nil"
		end
		TelemetryService:LogEvent(Config2, {
			customFields = FullNames,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			}
		})
		
		if RunService:IsStudio() then
			warn("[GlobalFocusTelemetry] Global Auto Focus Failed:", FullNames)
		end
	end
}