local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Moments.Components.Feed.FeedTypes)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration

return function(p1)
	-- upvalues: FFlagMomentsDeferAvatarPostsHydration (copy), SignalsReactModule (copy)
	return if FFlagMomentsDeferAvatarPostsHydration then SignalsReactModule.useSignalState(p1.deferred.getLoadResult) else nil
end