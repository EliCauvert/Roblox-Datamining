local config = {
	communitySidebar = true,
	ItemDetailsPage = true,
	[require(script:FindFirstAncestor("Groups").Parent.SocialLuaAnalytics).Analytics.Enums.Sources.ProfilePlatform] = true
}
table.freeze(config)

return function(p1)
	-- upvalues: config (copy)
	return if p1 == nil or p1 == "" then "direct" elseif config[p1] then p1 else "unknown"
end