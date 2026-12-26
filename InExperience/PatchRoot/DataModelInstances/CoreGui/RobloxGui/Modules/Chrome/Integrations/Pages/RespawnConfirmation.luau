-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ServiceModule = require(Chrome.Service)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtilsModule = require(script.Parent.InGameMenuIntegrationUtils)
local Enums = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Enums
local ResetCharacterPage = InGameMenuIntegrationUtilsModule.createPageOpenSignal("ResetCharacterPage")

return ServiceModule:register({
	label = "CoreScripts.InGameMenu.QuickActions.Respawn",
	initialAvailability = ServiceModule.AvailabilitySignal.Available,
	id = Enums.ActionBinding.Respawn,
	sideSheetPlacement = SideSheetPlacement.SessionAction,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function(_)
		-- upvalues: InGameMenuIntegrationUtilsModule (copy), ResetCharacterPage (copy)
		InGameMenuIntegrationUtilsModule.toggleIGMPage("ResetCharacterPage", ResetCharacterPage:get())
	end,
	isActivated = ResetCharacterPage,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), ResetCharacterPage (copy)
			return CommonIconModule("icons/actions/respawn", nil, ResetCharacterPage)
		end
	}
})