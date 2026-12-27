local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration)
local PinnedOutfitGetPinnedOutfitStoreModule = require(Parent.DataHydration.PinnedOutfitGetPinnedOutfitStore)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local Computed = SignalsModule.createComputed(function()
	return nil
end)

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), PinnedOutfitGetPinnedOutfitStoreModule (copy), Computed (copy)
	local UseSignalStateResult = UseSignalStateFunction(PinnedOutfitGetPinnedOutfitStoreModule)
	local AndFetchPinnedOutfit = if p1 then UseSignalStateResult.getAndFetchPinnedOutfit(p1) else nil
	local UseSignalStateResult1 = UseSignalStateFunction(if AndFetchPinnedOutfit then AndFetchPinnedOutfit.data else Computed)
	
	return if UseSignalStateResult1 then UseSignalStateResult1.outfitId else nil, (UseSignalStateFunction(if AndFetchPinnedOutfit then AndFetchPinnedOutfit.status else Computed))
end