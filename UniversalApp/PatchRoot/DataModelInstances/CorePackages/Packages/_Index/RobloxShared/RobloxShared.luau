local v1 = script

return {
	cleanLoadStringStack = require(v1.cleanLoadStringStack),
	dedent = require(v1.dedent).dedent,
	escapePatternCharacters = require(v1.escapePatternCharacters).escapePatternCharacters,
	ensureDirectoryExists = require(v1.ensureDirectoryExists),
	getDataModelService = require(v1.getDataModelService),
	getParent = require(v1.getParent),
	expect = require(v1.expect),
	getRelativePath = require(v1.getRelativePath),
	RobloxInstance = require(v1.RobloxInstance),
	nodeUtils = require(v1.nodeUtils),
	normalizePromiseError = require(v1.normalizePromiseError),
	pruneDeps = require(v1.pruneDeps),
	redactStackTrace = require(v1.redactStackTrace),
	stripAnsi = require(v1.stripAnsi),
	Writeable = require(v1.Writeable).Writeable
}