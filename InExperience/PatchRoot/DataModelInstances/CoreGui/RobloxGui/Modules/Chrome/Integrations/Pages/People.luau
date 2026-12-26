-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ServiceModule = require(Chrome.Service)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtilsModule = require(script.Parent.InGameMenuIntegrationUtils)
local IntegrationIds = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants.IntegrationIds
local PlayersPage = InGameMenuIntegrationUtilsModule.createPageOpenSignal("PlayersPage")

return ServiceModule:register({
	label = "CoreScripts.InGameMenu.PageTitle.Players",
	initialAvailability = ServiceModule.AvailabilitySignal.Available,
	id = IntegrationIds.People,
	sideSheetPlacement = SideSheetPlacement.AboveFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.MenuBesideSheet else nil,
	activated = function(_)
		-- upvalues: InGameMenuIntegrationUtilsModule (copy), PlayersPage (copy)
		InGameMenuIntegrationUtilsModule.toggleIGMPage("PlayersPage", PlayersPage:get())
	end,
	isActivated = PlayersPage,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), PlayersPage (copy)
			return CommonIconModule("icons/menu/friends", "icons/menu/friendsOn", PlayersPage)
		end
	}
})