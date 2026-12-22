local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: Parent (copy), GetRuntimeHostFunction (copy)
		local Text = tostring(p1.collectionId)
		local Home: string = if p2.appPage == "Home" then "home" else "charts"
		require(Parent.DiscoveryAnalytics.CommonGameAnalytics).reportSeeAllWithId(Text, p1.gameSetTargetId, p1.collectionPosition)
		GetRuntimeHostFunction().navigation.navigate("GamesList", {
			sortId = Text,
			sortKind = Home,
			collectionId = Text,
			sortPageId = Text,
			sortName = Text,
			pageContext = p2.appPage,
			sortIndex = if Home == "home" then tonumber(p1.collectionPosition) else nil
		})
	end
}