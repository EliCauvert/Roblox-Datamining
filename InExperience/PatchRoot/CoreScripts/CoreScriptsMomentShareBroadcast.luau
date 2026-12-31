local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local NewResult = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
script.Destroying:Connect((require(CorePackages.Workspace.Packages.Moments.ListenForMomentShareBroadcast)({
	localize = function(p1)
		-- upvalues: NewResult (copy)
		return NewResult:Format(p1)
	end,
	showToast = function(Title, _)
		-- upvalues: GuiService (copy)
		GuiService:SendNotification({ Title = Title })
	end,
	getUniverseId = if require(CorePackages.Workspace.Packages.SharedFlags).FFlagMomentsPostOutcomeShareAnalytics then function(): string
		return (tostring(game.GameId))
	end else nil
})))