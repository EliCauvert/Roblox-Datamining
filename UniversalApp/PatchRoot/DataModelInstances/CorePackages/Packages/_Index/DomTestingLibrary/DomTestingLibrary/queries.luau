local Object = require(script.Parent.Parent.LuauPolyfill).Object
local QueriesModule = {}
Object.assign(QueriesModule, require(script["placeholder-text"]))
Object.assign(QueriesModule, require(script.text))
Object.assign(QueriesModule, require(script["display-value"]))
Object.assign(QueriesModule, require(script["test-id"]))

return QueriesModule