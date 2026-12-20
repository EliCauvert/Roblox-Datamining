local ConfigModule = require(script.config)

return {
	alignedAnsiStyleSerializer = require(script.alignedAnsiStyleSerializer),
	makeGlobalConfig = ConfigModule.makeGlobalConfig,
	makeProjectConfig = ConfigModule.makeProjectConfig
}