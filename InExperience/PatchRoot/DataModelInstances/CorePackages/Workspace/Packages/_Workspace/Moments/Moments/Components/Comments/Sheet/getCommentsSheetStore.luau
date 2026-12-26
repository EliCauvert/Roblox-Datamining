-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsModule = require(Parent.Signals)
local MomentsGetMomentsCommentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local GetCommentCollectionStoreModule = require(Moments.Components.Comments.GetCommentCollectionStore)
local MomentsGetMomentsCommentsStoreModuleResult = MomentsGetMomentsCommentsStoreModule(false)
local CommentCollectionStoreModule = GetCommentCollectionStoreModule(false)
local OwnerGeneration = MomentsGetMomentsCommentsStoreModuleResult.getOwnerGeneration(false)
local Data = {
	stopObservingOwner = nil,
	store = require(script.Parent.createCommentsSheetStore)()
}
Data.stopObservingOwner = SignalsModule.createEffect(function(p1)
	-- upvalues: MomentsGetMomentsCommentsStoreModuleResult (copy), OwnerGeneration (ref), Data (copy), CommentCollectionStoreModule (copy)
	local OwnerGeneration1 = MomentsGetMomentsCommentsStoreModuleResult.getOwnerGeneration(p1)
	
	if OwnerGeneration1 ~= OwnerGeneration then
		OwnerGeneration = OwnerGeneration1
		Data.store.reset()
		CommentCollectionStoreModule.clear()
	end
end)

return SignalsModule.createComputed(function(_)
	-- upvalues: Data (copy)
	return Data.store
end)