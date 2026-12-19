local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local GamePlayButtonErrorsModule = require(GamePlayButton.Generated.GamePlayButtonErrors)

local function _(p1)
	return if p1 == nil then nil elseif type(p1.titleText) == "string" and type(p1.bodyText) == "string" and type(p1.primaryActionText) == "string" and type(p1.secondaryActionText) == "string" then p1 else nil
end

local _ = function(p1, p2, UpsellName)
	-- upvalues: GamePlayButtonAnalyticsModule (copy)
	GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
		universeId = p1.universeId,
		upsellName = UpsellName,
		playabilityStatus = p2.playabilityStatus,
		pageName = p2.pageName
	})
end

return {
	name = "UxTreatment",
	applies = function(p1, p2): boolean
		local Playability = p2.playability
		
		return p1.source ~= "action" and (not p2.isAfterVoiceUpsell and (Playability ~= nil and (Playability.playableUxTreatment ~= nil and (Playability.playableUxTreatment.treatment ~= nil and Playability.playabilityStatus == "Playable"))))
	end,
	run = function(p1, p2, Callback)
		-- upvalues: GamePlayButtonErrorsModule (copy), GamePlayButtonAnalyticsModule (copy), Parent (copy)
		local PlayableUxTreatment = p2.playability.playableUxTreatment
		
		if PlayableUxTreatment.treatment ~= "ReconfirmLaunchModal" then
			GamePlayButtonErrorsModule.report("uxTreatment", `playableUxTreatment treatment {PlayableUxTreatment.treatment} is unsupported for universeId {p1.universeId}`, { source = "PlayableUxTreatmentUnsupported", muted = true })
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				universeId = p1.universeId,
				playabilityStatus = p2.playabilityStatus,
				pageName = p2.pageName
			})
			
			return "continue"
		end
		local Data = PlayableUxTreatment.data
		local Data1 = if Data == nil then nil elseif type(Data.titleText) == "string" and type(Data.bodyText) == "string" and type(Data.primaryActionText) == "string" and type(Data.secondaryActionText) == "string" then Data else nil
		
		if Data1 == nil then
			GamePlayButtonErrorsModule.report("uxTreatment", `playableUxTreatment data is missing for treatment ReconfirmLaunchModal on universeId {p1.universeId}`, { source = "PlayableUxTreatmentMissingData", muted = true })
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "GameLaunch",
				universeId = p1.universeId,
				playabilityStatus = p2.playabilityStatus,
				pageName = p2.pageName
			})
			
			return "continue"
		else
			local CallbackResult = Callback(function(OnDismissed)
				-- upvalues: Parent (upval), Data1 (copy)
				return require(Parent.Host.RuntimeHost).getRuntimeHost().showDialog({
					route = "PlayButtonUpsellDialog",
					routeParameters = {
						titleText = Data1.titleText,
						bodyText = Data1.bodyText,
						actionButtonText = Data1.primaryActionText,
						secondaryActionText = Data1.secondaryActionText
					},
					onDismissed = OnDismissed
				})
			end)
			GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
				upsellName = "ReconfirmLaunchModal",
				universeId = p1.universeId,
				playabilityStatus = p2.playabilityStatus,
				pageName = p2.pageName
			})
			
			return CallbackResult:andThen(function(Result): string
				-- upvalues: p2 (copy)
				if Result == "action" then
					p2.hasShownUpsell = true
					
					return "continue"
				else
					return "stop"
				end
			end)
		end
	end
}