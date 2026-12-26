-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	ViewportQueryOptions = require(script.options.ViewportQueryOptions),
	RangeQueryOptions = require(script.options.RangeQueryOptions),
	DataModelTraversalOptions = require(script.options.DataModelTraversalOptions),
	getSourceAssetsInView = require(script.getSourceAssetsInView),
	getSourceAssetsInRange = require(script.getSourceAssetsInRange),
	createLazyInstanceCollector = require(script.traversal.createLazyInstanceCollector),
	isSourceAsset = require(script.isSourceAsset),
	calculatePotentialAudibility = require(script.audio.calculatePotentialAudibility),
	getAudibleVolume = require(script.audio.getAudibleVolume),
	isAudible = require(script.audio.isAudible)
}