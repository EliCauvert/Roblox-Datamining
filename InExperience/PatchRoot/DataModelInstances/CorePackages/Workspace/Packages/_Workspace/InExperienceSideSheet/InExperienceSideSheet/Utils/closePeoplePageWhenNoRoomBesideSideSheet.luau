-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetDidSideSheetOpenWithPeoplePageModule = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local GetHasRoomForPeoplePageModule = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local GetSideSheetVisibilityModule = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local RegisterInGameMenuPeoplePageActionsModule = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)

return function(p1): boolean
	-- upvalues: GetSideSheetVisibilityModule (copy), GetDidSideSheetOpenWithPeoplePageModule (copy), GetHasRoomForPeoplePageModule (copy), RegisterInGameMenuPeoplePageActionsModule (copy)
	local SideSheetVisibilityModule = GetSideSheetVisibilityModule(false)
	local DidSideSheetOpenWithPeoplePageModule = GetDidSideSheetOpenWithPeoplePageModule(false)
	
	if not SideSheetVisibilityModule or not DidSideSheetOpenWithPeoplePageModule then
		return false
	elseif GetHasRoomForPeoplePageModule(false, p1) then
		return false
	else
		RegisterInGameMenuPeoplePageActionsModule.closePeoplePage(p1)
		
		return true
	end
end