local Object = require(script.Parent.LuauPolyfill).Object
local DomTestingLibraryModule = {}
local GetQueriesForElement = require(script["get-queries-for-element"]).getQueriesForElement
local QueriesModule = require(script.queries)
local QueryHelpersModule = require(script["query-helpers"])
Object.assign(DomTestingLibraryModule, require(script.queries))
Object.assign(DomTestingLibraryModule, require(script["wait-for"]))
Object.assign(DomTestingLibraryModule, require(script["wait-for-element-to-be-removed"]))
DomTestingLibraryModule.getDefaultNormalizer = require(script.matches).getDefaultNormalizer
Object.assign(DomTestingLibraryModule, require(script["get-node-text"]))
Object.assign(DomTestingLibraryModule, require(script.events))
Object.assign(DomTestingLibraryModule, require(script["get-queries-for-element"]))
Object.assign(DomTestingLibraryModule, require(script.screen))
Object.assign(DomTestingLibraryModule, require(script["query-helpers"]))
Object.assign(DomTestingLibraryModule, require(script["pretty-dom"]))
local ConfigModule = require(script.config)
DomTestingLibraryModule.configure = ConfigModule.configure
DomTestingLibraryModule.getConfig = ConfigModule.getConfig
Object.assign(DomTestingLibraryModule, require(script.suggestions))
DomTestingLibraryModule.within = GetQueriesForElement
DomTestingLibraryModule.queries = QueriesModule
DomTestingLibraryModule.queryHelpers = QueryHelpersModule
DomTestingLibraryModule.document = require(script.jsHelpers.document)
local _ = require(script.types)

return DomTestingLibraryModule