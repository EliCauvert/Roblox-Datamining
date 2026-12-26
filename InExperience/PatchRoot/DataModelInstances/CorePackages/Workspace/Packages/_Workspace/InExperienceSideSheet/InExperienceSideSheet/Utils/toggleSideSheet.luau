-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetDrawerVisibleStoreFunction = require(InExperienceSideSheet.Parent.Drawer).Stores.GetDrawerVisibleStore
local FlagsModule = require(InExperienceSideSheet.Flags)
local GetSideSheetConfigStoreModule = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local GetHasRoomForPeoplePageModule = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local RegisterInGameMenuPeoplePageActionsModule = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local FFlagSideSheetOpenPeoplePage = FlagsModule.FFlagSideSheetOpenPeoplePage

return function(p1)
	-- upvalues: GetDrawerVisibleStoreFunction (copy), FFlagSideSheetOpenPeoplePage (copy), GetHasRoomForPeoplePageModule (copy), GetSideSheetConfigStoreModule (copy), RegisterInGameMenuPeoplePageActionsModule (copy)
	local DrawerVisibleStore = GetDrawerVisibleStoreFunction(false)
	local HasRoomForPeoplePageModule = FFlagSideSheetOpenPeoplePage and (p1 and GetHasRoomForPeoplePageModule())
	
	if FFlagSideSheetOpenPeoplePage and p1 then
		GetSideSheetConfigStoreModule(false).setDidSideSheetOpenWithPeoplePage(HasRoomForPeoplePageModule)
	end
	DrawerVisibleStore.setDrawerVisible(p1)
	
	if HasRoomForPeoplePageModule then
		task.delay(0, function()
			-- upvalues: DrawerVisibleStore (copy), RegisterInGameMenuPeoplePageActionsModule (upval)
			if DrawerVisibleStore.getDrawerVisible(false) then
				RegisterInGameMenuPeoplePageActionsModule.openPeoplePage()
			end
		end)
	end
end