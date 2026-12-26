-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentsGetOutfitLookStoreModule = require(Parent.DataHydration.MomentsGetOutfitLookStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local CreateComputedFunction = SignalsModule.createComputed
local Data = {
	data = CreateComputedFunction(function()
		return nil
	end),
	status = CreateComputedFunction(function(): string
		return "NotReady"
	end)
}

return function(A: number)
	-- upvalues: MomentsGetOutfitLookStoreModule (copy), Data (copy), UseSignalStateFunction (copy)
	local Enabled: boolean = A ~= nil and A > 0
	local AndFetchLookByOutfit = if Enabled then MomentsGetOutfitLookStoreModule(false).getAndFetchLookByOutfit(A) else Data
	local UseSignalStateResult = UseSignalStateFunction(AndFetchLookByOutfit.data)
	local UseSignalStateResult1 = UseSignalStateFunction(AndFetchLookByOutfit.status)
	local Look = if UseSignalStateResult == nil then nil else UseSignalStateResult.look
	local Loading: string = if Enabled and UseSignalStateResult1 ~= "Failed" and (UseSignalStateResult1 ~= "Ready" or Look ~= nil) then if Look == nil then "Loading" else "Ready" else "Unavailable"
	
	return {
		status = Loading,
		look = if Loading == "Ready" then Look else nil
	}
end