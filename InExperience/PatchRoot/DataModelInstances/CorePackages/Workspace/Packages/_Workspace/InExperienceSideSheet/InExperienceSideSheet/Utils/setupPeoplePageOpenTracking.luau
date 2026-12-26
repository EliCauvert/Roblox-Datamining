-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetSideSheetConfigStoreModule = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local GetDidSideSheetOpenWithPeoplePageModule = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local GetHasRoomForPeoplePageModule = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local GetSideSheetVisibilityModule = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local DoesMenuPageCloseSideSheetModule = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)
local ToggleSideSheetModule = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu
local Set = { Players = true, peoplepage = true }
local Flag = false

return function(p1)
	-- upvalues: Flag (ref), GetSideSheetConfigStoreModule (copy), Set (copy), GetDidSideSheetOpenWithPeoplePageModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), GetHasRoomForPeoplePageModule (copy), DoesMenuPageCloseSideSheetModule (copy), ToggleSideSheetModule (copy), GetSideSheetVisibilityModule (copy)
	if not Flag then
		Flag = true
		local SideSheetConfigStoreModule = GetSideSheetConfigStoreModule(false)
		
		local function isPeoplePage(p2): boolean --[[ Line: 45 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: Set (upval)
			return Set[p2 or ""] == true
		end
		
		local function updateIsPeoplePageOpen(Name) --[[ Line: 49 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: SideSheetConfigStoreModule (copy), p1 (copy), Set (upval), isPeoplePage (copy)
			SideSheetConfigStoreModule.setIsPeoplePageOpen(p1:GetVisibility() and isPeoplePage(Name))
		end
		
		p1.CurrentPageSignal:connect(function(p2)
			-- upvalues: Set (upval), GetDidSideSheetOpenWithPeoplePageModule (upval), FFlagKeepSideSheetOpenBesideMenu (upval), GetHasRoomForPeoplePageModule (upval), DoesMenuPageCloseSideSheetModule (upval), ToggleSideSheetModule (upval), SideSheetConfigStoreModule (copy), p1 (copy), GetSideSheetVisibilityModule (upval), isPeoplePage (copy), updateIsPeoplePageOpen (copy)
			if isPeoplePage(p2) or not GetDidSideSheetOpenWithPeoplePageModule() then
				if FFlagKeepSideSheetOpenBesideMenu and DoesMenuPageCloseSideSheetModule(p2) and p1:GetVisibility() and GetSideSheetVisibilityModule() then
					ToggleSideSheetModule(false)
				end
			elseif FFlagKeepSideSheetOpenBesideMenu and (GetHasRoomForPeoplePageModule() and not DoesMenuPageCloseSideSheetModule(p2)) then
				SideSheetConfigStoreModule.setDidSideSheetOpenWithPeoplePage(false)
			else
				ToggleSideSheetModule(false)
			end
			updateIsPeoplePageOpen(p2)
		end)
		p1.SettingsShowSignal:connect(function(p2)
			-- upvalues: SideSheetConfigStoreModule (copy), p1 (copy), Set (upval), isPeoplePage (copy), updateIsPeoplePageOpen (copy)
			if p2 then
				local CurrentPage = if p1.Pages then p1.Pages.CurrentPage else nil
				local Name = if CurrentPage then CurrentPage.Page.Name else nil
				updateIsPeoplePageOpen(Name)
			else
				SideSheetConfigStoreModule.setIsPeoplePageOpen(false)
			end
		end)
	end
end