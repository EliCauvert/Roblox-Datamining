-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ContextActionService = game:GetService("ContextActionService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local SignalsModule = require(Parent.Signals)
local AnalyticsConstantsModule = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalyticsModule = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local EnumsModule = require(InExperienceSideSheet.Common.Enums)
local GetIntegrationsStoreModule = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local ClosePeoplePageOpenedWithSideSheetModule = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local GetSideSheetVisibilityModule = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local ToggleSideSheetModule = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagSideSheetOpenPeoplePage = require(InExperienceSideSheet.Flags).FFlagSideSheetOpenPeoplePage
local FFlagShowSwitchServerButton = require(Parent.SharedFlags).FFlagShowSwitchServerButton
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch

local function createActionBinding(KeyCodes)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(function()
		return function() end
	end)
	
	return {
		keyCodes = KeyCodes,
		getOnActivated = Signal1,
		setOnActivated = Signal2_1,
		getIsEnabled = Signal,
		setIsEnabled = Signal2
	}
end

return function()
	-- upvalues: EnumsModule (copy), createActionBinding (copy), FFlagShowSwitchServerButton (copy), IsPioneerLaunchFunction (copy), SignalsModule (copy), GetIntegrationsStoreModule (copy), FFlagSideSheetOpenPeoplePage (copy), ClosePeoplePageOpenedWithSideSheetModule (copy), ToggleSideSheetModule (copy), SidesheetAnalyticsModule (copy), AnalyticsConstantsModule (copy), GetSideSheetVisibilityModule (copy), ContextActionService (copy)
	local Map = {
		[EnumsModule.ActionBinding.Leave] = createActionBinding({ Enum.KeyCode.L, Enum.KeyCode.ButtonX }),
		[EnumsModule.ActionBinding.Respawn] = createActionBinding({ Enum.KeyCode.R, Enum.KeyCode.ButtonY })
	}
	
	if FFlagShowSwitchServerButton or IsPioneerLaunchFunction() then
		Map[EnumsModule.ActionBinding.SwitchServer] = createActionBinding(nil)
	end
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: GetIntegrationsStoreModule (upval), Map (copy), FFlagSideSheetOpenPeoplePage (upval), ClosePeoplePageOpenedWithSideSheetModule (upval), ToggleSideSheetModule (upval), SidesheetAnalyticsModule (upval), AnalyticsConstantsModule (upval)
		for _, Value in GetIntegrationsStoreModule(p1).getSessionActionIntegrations(p1) do
			local Entry = Map[Value.id]
			
			if Entry then
				Entry.setOnActivated(function()
					-- upvalues: Value (copy), FFlagSideSheetOpenPeoplePage (upval), ClosePeoplePageOpenedWithSideSheetModule (upval), ToggleSideSheetModule (upval), SidesheetAnalyticsModule (upval), AnalyticsConstantsModule (upval)
					return function()
						-- upvalues: Value (upval), FFlagSideSheetOpenPeoplePage (upval), ClosePeoplePageOpenedWithSideSheetModule (upval), ToggleSideSheetModule (upval), SidesheetAnalyticsModule (upval), AnalyticsConstantsModule (upval)
						Value.activated()
						
						if FFlagSideSheetOpenPeoplePage then
							ClosePeoplePageOpenedWithSideSheetModule()
						end
						ToggleSideSheetModule(false)
						SidesheetAnalyticsModule.logSidesheetClosed(AnalyticsConstantsModule.Source.ItemSelected)
					end
				end)
			end
		end
	end)
	local Effect1 = SignalsModule.createEffect(function(p2)
		-- upvalues: GetSideSheetVisibilityModule (upval), Map (copy), IsPioneerLaunchFunction (upval), FFlagShowSwitchServerButton (upval), ContextActionService (upval)
		if GetSideSheetVisibilityModule(p2) then
			for i, ActionBinding in Map do
				if not IsPioneerLaunchFunction() and not FFlagShowSwitchServerButton or ActionBinding.keyCodes ~= nil then
					local function FunctionToBind(_, UserInputState, _)
						-- upvalues: ActionBinding (copy)
						if UserInputState == Enum.UserInputState.Begin then
							ActionBinding.getOnActivated()()
						end
					end
					
					if ActionBinding.getIsEnabled(p2) then
						ContextActionService:BindCoreAction(i, FunctionToBind, false, unpack(ActionBinding.keyCodes))
					else
						ContextActionService:UnbindCoreAction(i)
					end
				end
			end
		else
			for i in Map do
				ContextActionService:UnbindCoreAction(i)
			end
		end
	end)
	
	return {
		sessionActionBindings = Map,
		cleanUp = function()
			-- upvalues: Effect1 (copy), Effect (copy)
			Effect1()
			Effect()
		end
	}
end