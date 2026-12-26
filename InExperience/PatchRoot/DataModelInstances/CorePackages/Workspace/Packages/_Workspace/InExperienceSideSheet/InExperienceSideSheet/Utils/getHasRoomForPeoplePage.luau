-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local DisplayModule = require(Parent.Display)
local _ = require(Parent.Signals)
local ConstantsModule = require(InExperienceSideSheet.Common.Constants)
local FlagsModule = require(InExperienceSideSheet.Flags)
local GetSideSheetDrawerWidthModule = require(script.Parent.getSideSheetDrawerWidth)
local HasRoomForPeoplePageModule = require(script.Parent.hasRoomForPeoplePage)
local FFlagClosePeoplePageWhenNoRoomBesideSideSheet = FlagsModule.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = FlagsModule.FFlagKeepSideSheetOpenBesideMenu

return function(p1, p2)
	-- upvalues: GetSideSheetDrawerWidthModule (copy), ConstantsModule (copy), FFlagKeepSideSheetOpenBesideMenu (copy), DisplayModule (copy), FFlagClosePeoplePageWhenNoRoomBesideSideSheet (copy), HasRoomForPeoplePageModule (copy)
	local p3 = p1 ~= nil and p1
	local SideSheetDrawerWidthModule = GetSideSheetDrawerWidthModule(p3)
	
	if SideSheetDrawerWidthModule <= 0 then
		SideSheetDrawerWidthModule = ConstantsModule.NominalSideSheetWidth
	end
	if FFlagKeepSideSheetOpenBesideMenu then
		local DisplayStore = DisplayModule.GetDisplayStore(p3)
		local DeviceSafePadding = DisplayStore.getDeviceSafePadding(p3)
		local X = if p2 == nil then DisplayStore.getViewportSize(p3).X else p2
		
		return ConstantsModule.MinMenuWidthBesideSideSheet * (SideSheetDrawerWidthModule / ConstantsModule.NominalSideSheetWidth) <= X - (SideSheetDrawerWidthModule + math.max(0, ConstantsModule.MenuScreenMargin - DeviceSafePadding.left)) - math.max(0, ConstantsModule.MenuScreenMargin - DeviceSafePadding.right)
	end
	local XDelta = nil
	if FFlagClosePeoplePageWhenNoRoomBesideSideSheet and p2 ~= nil then
		XDelta = p2
	else
		local DisplayStore = DisplayModule.GetDisplayStore(p3)
		local DeviceSafePadding = DisplayStore.getDeviceSafePadding(p3)
		XDelta = DisplayStore.getViewportSize(p3).X - DeviceSafePadding.left - DeviceSafePadding.right
	end
	return HasRoomForPeoplePageModule(XDelta, SideSheetDrawerWidthModule)
end