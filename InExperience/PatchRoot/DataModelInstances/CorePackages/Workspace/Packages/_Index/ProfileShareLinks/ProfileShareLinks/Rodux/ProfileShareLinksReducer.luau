-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")

return require(ProfileShareLinks.Parent.Rodux).createReducer({}, {
	[require(ProfileShareLinks.Networking.Networking).ShareLinksNetworking.GetOrGenerateLink.Succeeded.name] = function(_, p1)
		return p1.responseBody
	end
})