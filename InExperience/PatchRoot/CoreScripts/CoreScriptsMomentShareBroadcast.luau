-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local ListenForMomentShareBroadcastModule = require(CorePackages.Workspace.Packages.Moments.ListenForMomentShareBroadcast)
local FFlagMomentsPostOutcomeShareAnalyticsModule = require(CorePackages.Workspace.Packages.Moments.FFlagMomentsPostOutcomeShareAnalytics)
local NewLocalization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
script.Destroying:Connect((ListenForMomentShareBroadcastModule({
	localize = function(p1)
		-- upvalues: NewLocalization (copy)
		return NewLocalization:Format(p1)
	end,
	showToast = function(Title, _)
		-- upvalues: GuiService (copy)
		GuiService:SendNotification({ Title = Title })
	end,
	getUniverseId = if FFlagMomentsPostOutcomeShareAnalyticsModule then function(): string
		return (tostring(game.GameId))
	end else nil
})))