-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local CorePackages = game:GetService("CorePackages")
local AccountUpgradeModule = require(CorePackages.Workspace.Packages.AccountUpgrade)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local ServiceModule = require(script:FindFirstAncestor("Chrome").Service)
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local ReactModule = require(CorePackages.Packages.React)
local Pioneer = AccountUpgradeModule.AccountUpgradeFlow.Pioneer
local v1 = nil

local function openAccountUpsell()
	-- upvalues: AccountUpgradeModule (copy), Pioneer (copy), v1 (ref)
	if AccountUpgradeModule.InExperienceController.mount({
		flow = Pioneer,
		onComplete = function(p1)
			-- upvalues: v1 (upval)
			if p1.reason == "success" and v1 then
				v1.availability:unavailable()
			end
		end
	}) == "already_mounted" then
		AccountUpgradeModule.InExperienceController.unmount()
	end
end

local function AccountUpsellIntegration(p1)
	-- upvalues: ReactModule (copy), InExperienceSideSheetModule (copy), openAccountUpsell (copy)
	return ReactModule.createElement(InExperienceSideSheetModule.AccountUpsell, {
		layoutOrder = p1.layoutOrder,
		placement = p1.placement,
		onActivated = openAccountUpsell
	})
end

local Data = if IsPioneerLaunchFunction() then {
	id = "AccountUpsell",
	label = "CoreScripts.InGameMenu.UnlockMore.Title",
	activated = function() end,
	sideSheetPlacement = ChromeModule.Enums.SideSheetPlacement.ScrollableContentBottom,
	components = { Widget = AccountUpsellIntegration }
} else nil

if Data then
	Data.initialAvailability = ServiceModule.AvailabilitySignal.Unavailable
	local RegisterResult = ServiceModule:register(Data)
	v1 = RegisterResult
	task.spawn(function()
		-- upvalues: AccountUpgradeModule (copy), Pioneer (copy), RegisterResult (copy)
		if AccountUpgradeModule.Eligibility.getAvailability(Pioneer).granted then
			RegisterResult.availability:available()
		end
	end)
end
return v1 or {}