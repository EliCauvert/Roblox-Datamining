local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local GamePlayButtonInFlightPlayabilityEffects = require(Parent.Host.HostScope).declare("GamePlayButton.inFlightPlayabilityEffects", function()
	return {}
end)

local function _(p1, p2)
	local OnNotPlayable = p1.onNotPlayable
	
	return if p2 == nil or p2.isPlayable ~= false or OnNotPlayable == nil then "continue" else { reroute = OnNotPlayable }
end

return {
	name = "checkPlayabilityBeforeLaunch",
	applies = function(p1): boolean
		return p1.checkPlayabilityBeforeLaunch == true
	end,
	run = function(p1)
		-- upvalues: Parent (copy), PromiseModule (copy), GamePlayButtonInFlightPlayabilityEffects (copy), SignalsModule (copy)
		local AndFetch = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().getAndFetch(p1.universeId)
		
		if AndFetch.status(false) == "NotReady" then
			return PromiseModule.new(function(Callback2, _, Callback: (any) -> ())
				-- upvalues: GamePlayButtonInFlightPlayabilityEffects (upval), SignalsModule (upval), AndFetch (copy), p1 (copy)
				local Effect = nil
				local Flag = false
				
				local function finish()
					-- upvalues: Flag (ref), Effect (ref), GamePlayButtonInFlightPlayabilityEffects (upval)
					Flag = true
					local Callback: () -> () = Effect
					Effect = nil
					
					if Callback then
						GamePlayButtonInFlightPlayabilityEffects.get()[Callback] = nil
						Callback()
					end
				end
				
				Effect = SignalsModule.createEffect(function(p2)
					-- upvalues: Flag (ref), AndFetch (upval), Callback2 (copy), p1 (upval), Effect (ref), GamePlayButtonInFlightPlayabilityEffects (upval)
					if Flag or AndFetch.status(p2) == "NotReady" then return end
					local DataResult = AndFetch.data(false)
					local OnNotPlayable = p1.onNotPlayable
					Callback2(if DataResult == nil or DataResult.isPlayable ~= false or OnNotPlayable == nil then "continue" else { reroute = OnNotPlayable })
					Flag = true
					local Callback: () -> () = Effect
					Effect = nil
					
					if Callback then
						GamePlayButtonInFlightPlayabilityEffects.get()[Callback] = nil
						Callback()
					end
				end)
				
				if Flag then
					Flag = true
					local Callback1: () -> () = Effect
					Effect = nil
					
					if Callback1 then
						GamePlayButtonInFlightPlayabilityEffects.get()[Callback1] = nil
						Callback1()
					end
				elseif Effect ~= nil then
					GamePlayButtonInFlightPlayabilityEffects.get()[Effect] = true
				end
				Callback(finish)
			end)
		else
			local DataResult = AndFetch.data(false)
			local OnNotPlayable = p1.onNotPlayable
			
			return PromiseModule.resolve(if DataResult == nil or DataResult.isPlayable ~= false or OnNotPlayable == nil then "continue" else { reroute = OnNotPlayable })
		end
	end
}