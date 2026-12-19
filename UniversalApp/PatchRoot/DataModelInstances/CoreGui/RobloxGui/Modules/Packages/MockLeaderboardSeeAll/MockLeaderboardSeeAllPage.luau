local MockLeaderboardSeeAll = script:FindFirstAncestor("MockLeaderboardSeeAll")
local Parent = MockLeaderboardSeeAll.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockLeaderboardSeeAll.Generated.MockLeaderboardSeeAllDefinition), {
	viewModel = require(MockLeaderboardSeeAll.MockLeaderboardSeeAllViewModel),
	extensions = require(MockLeaderboardSeeAll.MockLeaderboardSeeAllPageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockLeaderboardSeeAll (copy)
		return require(MockLeaderboardSeeAll.Data.Generated.MockLeaderboardSeeAllFixtures)
	end
})