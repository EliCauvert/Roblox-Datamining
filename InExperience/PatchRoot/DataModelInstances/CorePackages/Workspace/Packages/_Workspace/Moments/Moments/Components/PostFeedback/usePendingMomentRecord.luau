-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)

return function(MomentId)
	-- upvalues: SignalsReactModule (copy), MomentsGetMomentsUserStoreModule (copy)
	for _, Value in SignalsReactModule.useSignalState(MomentsGetMomentsUserStoreModule(false).getPendingUserMoments) do
		if Value ~= nil then
			for _, Value1 in Value do
				if Value1.moment.momentId == MomentId then
					return if Value1.publishedMoment == nil then Value1 else nil
				end
			end
		end
	end
	return nil
end