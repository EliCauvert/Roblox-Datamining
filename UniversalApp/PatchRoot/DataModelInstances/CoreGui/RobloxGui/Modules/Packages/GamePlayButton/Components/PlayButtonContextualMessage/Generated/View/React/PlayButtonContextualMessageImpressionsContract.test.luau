local Parent = script:FindFirstAncestor("Components").Parent.Parent
require(Parent.Dev.ImpressionsDev.View.React.componentContract)(require(Parent.Dev.JestGlobals), (require(Parent.Dev.ReactTestingLibrary)))({
	package = "GamePlayButton",
	component = "PlayButtonContextualMessage",
	fixture = "dev/src/Fixtures/PlayButtonContextualMessage.json",
	dataVersion = "static",
	componentModule = require(script:FindFirstAncestor("PlayButtonContextualMessage")),
	fixtures = require(Parent.Dev.GamePlayButtonDev.Generated.GamePlayButtonDevFixtures),
	modes = { "scroll" }
})