-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ParseAndCheckHttpResponse = require(script.parseAndCheckHttpResponse).parseAndCheckHttpResponse
local SerializeFetchParameter = require(script.serializeFetchParameter).serializeFetchParameter
local SelectHttpOptionsAndBodyModule = require(script.selectHttpOptionsAndBody)

return {
	parseAndCheckHttpResponse = ParseAndCheckHttpResponse,
	serializeFetchParameter = SerializeFetchParameter,
	fallbackHttpConfig = SelectHttpOptionsAndBodyModule.fallbackHttpConfig,
	selectHttpOptionsAndBody = SelectHttpOptionsAndBodyModule.selectHttpOptionsAndBody,
	checkFetcher = require(script.checkFetcher).checkFetcher,
	createSignalIfSupported = require(script.createSignalIfSupported).createSignalIfSupported,
	selectURI = require(script.selectURI).selectURI,
	createHttpLink = require(script.createHttpLink).createHttpLink,
	HttpLink = require(script.HttpLink).HttpLink,
	rewriteURIForGET = require(script.rewriteURIForGET).rewriteURIForGET
}