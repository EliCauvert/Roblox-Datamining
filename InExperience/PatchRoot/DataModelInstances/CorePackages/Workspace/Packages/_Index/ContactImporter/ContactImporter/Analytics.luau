-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Context = require(script:FindFirstAncestor("ContactImporter").dependencies).SocialLibraries.Context
local ContactImporterAnalyticsContextModule = require(script.ContactImporterAnalyticsContext)

return {
	setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
	Context = ContactImporterAnalyticsContextModule,
	connect = Context.getConnect(ContactImporterAnalyticsContextModule),
	useAnalytics = require(script.useAnalytics),
	EventNames = require(script.Enums.EventNames),
	EntryPoints = require(script.Enums.ContactImporterEntryPoints),
	FieldNames = require(script.FieldNames),
	AnalyticsService = require(script.AnalyticsService)
}