local BuyRobuxHeaderWidget = script:FindFirstAncestor("BuyRobuxHeaderWidget")
local Parent = BuyRobuxHeaderWidget.Parent
local ObserveUserModule = require(Parent.Data.observeUser)
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)

return {
	api = function(p1, p2)
		-- upvalues: BuyRobuxHeaderWidget (copy), ObserveUserModule (copy), DelayWhileActiveModule (copy)
		local function load()
			-- upvalues: p1 (copy), p2 (copy), BuyRobuxHeaderWidget (upval)
			if not p1.getHasFetched(false) and p2.identity.signInState(false) == "signedIn" then
				local IdentityCheckResult = p1.identityCheck()
				p1.fetch():andThen(function()
					-- upvalues: IdentityCheckResult (copy), p1 (upval), BuyRobuxHeaderWidget (upval)
					if not IdentityCheckResult() or p1.status(false) ~= "Ready" then return end
					local Number: number = tonumber((require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeAcknowledgeStateStore).get().getAcknowledgeTime(false))) or -1
					
					if p1.getIsVirtualItemAvailable(false) and Number < p1.getActiveVirtualItemStartTimeSecondsUtc(false) then
						p1.setShowBadge(true)
					end
					p1.setHasFetched(true)
				end):catch(function() end)
				
				return
			end
		end
		
		return {
			load = load,
			acknowledge = function()
				-- upvalues: p1 (copy), BuyRobuxHeaderWidget (upval), p2 (copy)
				if not p1.getHasFetched(false) or not p1.getIsVirtualItemAvailable(false) then return end
				local GetResult = require(BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeAcknowledgeStateStore).get()
				
				if (tonumber(GetResult.getAcknowledgeTime(false)) or -1) < p1.getActiveVirtualItemStartTimeSecondsUtc(false) then
					GetResult.setAcknowledgeTime((tostring((math.floor(p2.clock.wallTimeMillis() / 1000)))))
				end
				p1.setShowBadge(false)
			end,
			stop = ObserveUserModule(p2.identity, function()
				-- upvalues: DelayWhileActiveModule (upval), load (copy)
				return DelayWhileActiveModule(0, load)
			end)
		}
	end
}