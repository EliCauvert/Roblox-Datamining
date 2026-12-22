local ChatEligibilityDriverModule = require(script.Parent.ChatEligibilityDriver)
local GetRuntimeHostFunction = require(script:FindFirstAncestor("Squads").Parent.Host.RuntimeHost).getRuntimeHost
local InviteControllerModule = require(script.Parent.InviteController)
local PartySyncDriverModule = require(script.Parent.PartySyncDriver)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), ChatEligibilityDriverModule (copy), PartySyncDriverModule (copy), InviteControllerModule (copy)
	local Host = p1.host or GetRuntimeHostFunction()
	local GetResult = require(script.Parent.Generated.StateStores.PartyStateStore).get()
	local GetResult1 = require(script.Parent.Generated.StateStores.InviteStateStore).get()
	local GetResult2 = require(script.Parent.Generated.StateStores.ChatEligibilityStateStore).get()
	GetResult.adoptStored()
	local StartResult = ChatEligibilityDriverModule({ host = Host, chat = GetResult2 }).start()
	local PartySyncDriverModuleResult = PartySyncDriverModule({
		host = Host,
		party = GetResult,
		invite = GetResult1,
		chat = GetResult2
	})
	local StartResult1 = PartySyncDriverModuleResult.start()
	local StartResult2 = InviteControllerModule({
		host = Host,
		party = GetResult,
		invite = GetResult1,
		toast = p1.toast,
		launchExperience = p1.launchExperience
	}).start()
	
	return {
		stop = function()
			-- upvalues: StartResult2 (copy), StartResult1 (copy), StartResult (copy)
			StartResult2()
			StartResult1()
			StartResult()
		end,
		setViewFlags = PartySyncDriverModuleResult.setViewFlags
	}
end