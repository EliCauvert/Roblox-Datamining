local Squads = script:FindFirstAncestor("Squads")
local _ = Squads.Parent
local SquadsConstantsModule = require(Squads.SquadsConstants)
local SquadsAnalyticsModule = require(Squads.SquadsAnalytics)
local config = {
	title = "Feature.Squads.Label.PartyOperationFailed",
	body = "Feature.Squads.Description.PleaseTryAgain",
	confirm = "Feature.Squads.Action.Ok"
}
local config1 = {
	title = "Feature.Squads.Label.InvitedToExperience",
	body = "Feature.Squads.Description.InvitedToExperience",
	confirm = "Feature.Squads.Action.Retry"
}

return function(p1, p2, DIALOGINVITEDTOEXPERIENCE, Callback1)
	-- upvalues: SquadsConstantsModule (copy), config1 (copy), config (copy), SquadsAnalyticsModule (copy)
	local Config = if DIALOGINVITEDTOEXPERIENCE == SquadsConstantsModule.DIALOG_INVITED_TO_EXPERIENCE then config1 else config
	local Callback = nil
	
	local function _(p3)
		-- upvalues: SquadsAnalyticsModule (upval), p2 (copy), DIALOGINVITEDTOEXPERIENCE (copy), Callback (ref)
		SquadsAnalyticsModule.sendSquadDialogResponded(p2.getPartyId(false), DIALOGINVITEDTOEXPERIENCE, p3)
		
		if Callback then
			Callback()
		end
	end
	
	local function cancel()
		-- upvalues: SquadsAnalyticsModule (upval), p2 (copy), DIALOGINVITEDTOEXPERIENCE (copy), Callback (ref)
		SquadsAnalyticsModule.sendSquadDialogResponded(p2.getPartyId(false), DIALOGINVITEDTOEXPERIENCE, "cancel")
		
		if Callback then
			Callback()
		end
	end
	
	Callback = p1.showDialog({
		route = nil,
		title = Config.title,
		body = Config.body,
		actions = {
			{
				variant = "Emphasis",
				text = Config.confirm,
				onActivated = function()
					-- upvalues: SquadsAnalyticsModule (upval), p2 (copy), DIALOGINVITEDTOEXPERIENCE (copy), Callback (ref), Callback1 (copy)
					SquadsAnalyticsModule.sendSquadDialogResponded(p2.getPartyId(false), DIALOGINVITEDTOEXPERIENCE, "confirm")
					
					if Callback then
						Callback()
					end
					if Callback1 then
						Callback1()
					end
				end
			},
			{
				text = "CommonUI.Controls.Action.Cancel",
				variant = "Standard",
				onActivated = cancel
			}
		},
		onDismiss = cancel
	})
end