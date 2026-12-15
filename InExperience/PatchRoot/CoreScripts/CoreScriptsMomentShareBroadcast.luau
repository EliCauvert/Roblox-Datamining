local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ListenForMomentShareBroadcastModule = require(CorePackages.Workspace.Packages.Moments.ListenForMomentShareBroadcast)
local FFlagMomentsPostOutcomeShareAnalyticsModule = require(CorePackages.Workspace.Packages.Moments.FFlagMomentsPostOutcomeShareAnalytics)
local NewResult = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
script.Destroying:Connect((ListenForMomentShareBroadcastModule({
	localize = function(p1)
		-- upvalues: NewResult (copy)
		return NewResult:Format(p1)
	end,
	showToast = function(Title, _)
		-- upvalues: GuiService (copy)
		GuiService:SendNotification({ Title = Title })
	end,
	getUniverseId = if FFlagMomentsPostOutcomeShareAnalyticsModule then function(): string
		return (tostring(game.GameId))
	end else nil
})))