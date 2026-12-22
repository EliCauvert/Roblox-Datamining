return (table.freeze({
	AmpWizard = require(script:FindFirstAncestor("GamePlayButton").Parent.Host.createDialogRoute)("PortPlaceholder"),
	Routes = table.freeze({
		AmpWizard = "PortPlaceholder",
		SquadMenu = "GameDetailsSquad"
	})
}))