-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local GetDidSideSheetOpenWithPeoplePageModule = require(InExperienceSideSheet.Utils.getDidSideSheetOpenWithPeoplePage)
local RegisterInGameMenuPeoplePageActionsModule = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)

return function()
	-- upvalues: GetDidSideSheetOpenWithPeoplePageModule (copy), RegisterInGameMenuPeoplePageActionsModule (copy)
	if GetDidSideSheetOpenWithPeoplePageModule() then
		RegisterInGameMenuPeoplePageActionsModule.closePeoplePage()
	end
end