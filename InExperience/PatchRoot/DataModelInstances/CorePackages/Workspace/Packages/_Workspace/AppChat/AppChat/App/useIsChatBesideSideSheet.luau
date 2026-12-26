-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu

return function(): boolean
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy), Parent (copy), UseSignalStateFunction (copy)
	if FFlagKeepSideSheetOpenBesideMenu then
		local ConnectDropdown = require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.ConnectDropdown
		
		return UseSignalStateFunction(require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet) == ConnectDropdown
	else
		return false
	end
end