-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("GraphQLServer").Parent.LuauPolyfill)

return {
	default = require(script.Parent.Parent.utils).mergeResolvers({
		require(script.Parent.UserResolver).default,
		require(script.Parent.PlayerResolver).default,
		require(script.Parent.OmniFeed).default,
		require(script.Parent.ScalarResolver).default,
		require(script.Parent.VirtualEventResolver),
		require(script.Parent.ExperienceResolver),
		require(script.Parent.ProfileInsightsResolver),
		require(script.Parent.AmpUpsellResolver).default,
		require(script.Parent.UserProfileResolver),
		require(script.Parent.FriendsResolver),
		(require(script.Parent.ShareLinkResolver))
	})
}