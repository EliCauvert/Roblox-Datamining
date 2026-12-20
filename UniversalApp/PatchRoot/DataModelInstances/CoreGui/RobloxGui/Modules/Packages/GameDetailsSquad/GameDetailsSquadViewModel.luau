local Parent = script:FindFirstAncestor("GameDetailsSquad").Parent
local GetFunction = require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).get
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: Parent (copy), GetFunction (copy), SignalsModule (copy), HostFlagsModule (copy), GetRuntimeHostFunction (copy)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	
	local function press(State, IsPrivateParty, JoinAttemptOrigin)
		-- upvalues: p1 (copy), GetFunction (upval)
		local RouteParametersResult = p1.routeParameters(false)
		local UniverseId = RouteParametersResult.universeId
		
		if type(UniverseId) == "string" then
			GetFunction().press({
				eventContext = "SquadContextualMenu",
				source = "button",
				universeId = UniverseId,
				state = State,
				referralSource = RouteParametersResult.referralSource,
				isPrivateParty = IsPrivateParty,
				joinAttemptOrigin = JoinAttemptOrigin
			})
			
			return
		end
	end
	
	return {
		items = SignalsModule.createComputed(function(p2)
			-- upvalues: LocalizationStore (copy), HostFlagsModule (upval)
			local List = {
				{
					id = "joinWithParty",
					text = LocalizationStore.getText("Feature.Squads.Action.JoinWithParty")(p2)
				}
			}
			
			if HostFlagsModule().FFlagEnablePrivatePartyStartJoin2 then
				table.insert(List, {
					id = "joinWithPrivateParty",
					text = LocalizationStore.getText("Feature.Squads.Action.JoinWithPrivateParty")(p2)
				})
			end
			table.insert(List, {
				id = "soloPlay",
				text = LocalizationStore.getText("Feature.Squads.Label.SoloPlay")(p2)
			})
			
			return List
		end),
		onItemActivated = function(p2)
			-- upvalues: press (copy), GetRuntimeHostFunction (upval)
			if p2 == "joinWithParty" then
				press("PlayableWithParty")
			elseif p2 == "joinWithPrivateParty" then
				press("PlayableWithParty", true)
			elseif p2 == "soloPlay" then
				press("Playable", nil, "SquadJoinSoloButton")
			end
			GetRuntimeHostFunction().navigation.goBack()
		end
	}
end