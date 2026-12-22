local Parent = script:FindFirstAncestor("Components").Parent.Parent
require(Parent.Dev.ImpressionsDev.View.React.componentContract)(require(Parent.Dev.JestGlobals), (require(Parent.Dev.ReactTestingLibrary)))({
	package = "GameFilters",
	component = "FilterPillCarousel",
	fixture = "dev/src/Fixtures/FilterPillCarousel.json",
	dataVersion = "input",
	componentModule = require(script:FindFirstAncestor("FilterPillCarousel")),
	fixtures = require(Parent.Dev.GameFiltersDev.Generated.GameFiltersDevFixtures),
	modes = { "scroll" }
})