-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Set = {
	communitySidebar = true,
	ItemDetailsPage = true,
	[require(script:FindFirstAncestor("Groups").Parent.SocialLuaAnalytics).Analytics.Enums.Sources.ProfilePlatform] = true
}
table.freeze(Set)

return function(p1)
	-- upvalues: Set (copy)
	return if p1 == nil or p1 == "" then "direct" elseif Set[p1] then p1 else "unknown"
end