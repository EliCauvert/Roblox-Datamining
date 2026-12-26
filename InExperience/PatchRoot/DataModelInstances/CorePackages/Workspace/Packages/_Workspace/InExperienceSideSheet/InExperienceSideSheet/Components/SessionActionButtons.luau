-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local View = require(Parent.Foundation).View
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableWhatsNew = SharedFlagsModule.FFlagEnableWhatsNew
local FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local WhatsNewAnchor = if FFlagEnableWhatsNew then require(Parent.WhatsNew).WhatsNewAnchor else nil
local GetSessionActionButtonsStoreModule = require(InExperienceSideSheet.Stores.GetSessionActionButtonsStore)
local FFlagPioneerSwitchServerNextToRespawn = require(InExperienceSideSheet.Flags).FFlagPioneerSwitchServerNextToRespawn
local _ = require(InExperienceSideSheet.Common.Types)
local BuildSessionActionButtonLayoutModule = require(InExperienceSideSheet.Utils.buildSessionActionButtonLayout)

local function getSessionActionButtonConfigs(p1)
	-- upvalues: GetSessionActionButtonsStoreModule (copy), FFlagShowSwitchServerButton (copy), IsPioneerLaunchFunction (copy), FFlagPioneerSwitchServerNextToRespawn (copy)
	local SessionActionButtonConfigs = GetSessionActionButtonsStoreModule(p1).sessionActionButtonConfigs
	
	if not FFlagShowSwitchServerButton and (not IsPioneerLaunchFunction() or not FFlagPioneerSwitchServerNextToRespawn) then
		return SessionActionButtonConfigs
	end
	local List = {}
	
	for _, SessionActionButtonConfig in SessionActionButtonConfigs do
		if SessionActionButtonConfig.getIsHidden == nil or not SessionActionButtonConfig.getIsHidden(p1) then
			table.insert(List, SessionActionButtonConfig)
		end
	end
	return List
end

return ReactModule.memo(function(p2)
	-- upvalues: SignalsReactModule (copy), getSessionActionButtonConfigs (copy), FFlagShowSwitchServerButton (copy), IsPioneerLaunchFunction (copy), FFlagPioneerSwitchServerNextToRespawn (copy), BuildSessionActionButtonLayoutModule (copy), ReactModule (copy), View (copy), FFlagEnableWhatsNew (copy), WhatsNewAnchor (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(getSessionActionButtonConfigs)
	local List = UseSignalStateResult
	
	if not FFlagShowSwitchServerButton and IsPioneerLaunchFunction() and not FFlagPioneerSwitchServerNextToRespawn then
		List = {}
		
		for _, Value in UseSignalStateResult do
			if Value.getIsHidden == nil or not Value.getIsHidden() then
				table.insert(List, Value)
			end
		end
	end
	local SessionActionButtonLayoutModule = BuildSessionActionButtonLayoutModule(List)
	local Element = ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = p2.layoutOrder
	}, SessionActionButtonLayoutModule)
	
	if FFlagEnableWhatsNew then
		return ReactModule.createElement(WhatsNewAnchor, { anchorId = "LeaveRespawn", LayoutOrder = p2.layoutOrder }, { SessionActions = Element })
	else
		return Element
	end
end)