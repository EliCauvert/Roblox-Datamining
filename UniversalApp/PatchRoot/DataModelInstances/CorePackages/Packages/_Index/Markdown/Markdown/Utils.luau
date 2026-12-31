local InteractionsModule = require(script.interactions)

return {
	interactions = {
		handlersFor = InteractionsModule.handlersFor,
		spanProps = InteractionsModule.spanProps
	},
	joinTags = require(script.joinTags),
	mergeContexts = require(script.mergeContexts),
	processSoftBreaks = require(script.processSoftBreaks)
}