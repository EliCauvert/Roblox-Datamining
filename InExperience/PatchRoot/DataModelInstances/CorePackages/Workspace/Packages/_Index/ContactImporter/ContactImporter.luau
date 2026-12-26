-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return {
	ContactImporterManager = require(script.ContactImporterManager),
	Actions = require(script.Actions),
	ContactsList = require(script.ContactsList.Components.ContactsList),
	ContactsRevokedAccessDialog = require(script.ContactsList.Components.ContactsRevokedAccessDialog),
	installReducer = require(script.installReducer),
	ShowContactImporterParams = require(script.installReducer.ShowContactImporterParams),
	FindFriendsModal = require(script.FindFriendsModal),
	ContactImporterLandingPage = require(script.ContactImporterLandingPage),
	Networking = require(script.Networking),
	Signals = require(script.Signals),
	RoduxKey = require(script.Common.Constants).RODUX_KEY,
	Constants = require(script.Common.Constants),
	TextKeys = require(script.Common.TextKeys),
	Utils = require(script.Utils),
	Flags = require(script.Flags),
	dependencies = require(script.dependencies),
	useBeginContactImporter = require(script.Hooks.useBeginContactImporter),
	["jest.config"] = script["jest.config"]
}