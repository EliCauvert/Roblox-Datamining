local MockGameTile = script:FindFirstAncestor("MockGameTile")
local Parent = MockGameTile.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockGameTile.Generated.MockGameTileDefinition), {
	viewModel = require(MockGameTile.MockGameTileViewModel),
	extensions = {},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockGameTile (copy)
		return require(MockGameTile.Data.Generated.MockGameTileFixtures)
	end
})