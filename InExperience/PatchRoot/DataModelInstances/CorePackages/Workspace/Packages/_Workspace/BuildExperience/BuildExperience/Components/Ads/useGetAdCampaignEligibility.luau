-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AdCampaignEligibilityModule = require(Parent.DataHydration.AdCampaignEligibility)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local CreateComputedFunction = SignalsModule.createComputed
local Computed = CreateComputedFunction(function()
	return nil
end)
local Computed1 = CreateComputedFunction(function(): string
	return "NotReady"
end)

return function(p1, p2)
	-- upvalues: AdCampaignEligibilityModule (copy), UseSignalStateFunction (copy), Computed (copy), Computed1 (copy)
	local Enabled: boolean = p1 ~= nil and p1 ~= 0
	local p3 = if Enabled then p2 or AdCampaignEligibilityModule.getAdCampaignEligibilityStore(false) else nil
	local AndFetchEligibility = if p3 == nil then nil else p3.getAndFetchEligibility(p1)
	local UseSignalStateResult = UseSignalStateFunction(if AndFetchEligibility == nil then Computed else AndFetchEligibility.data)
	local UseSignalStateResult1 = UseSignalStateFunction(if AndFetchEligibility == nil then Computed1 else AndFetchEligibility.status)
	
	return if UseSignalStateResult1 == "Ready" then UseSignalStateResult else nil, UseSignalStateResult1
end