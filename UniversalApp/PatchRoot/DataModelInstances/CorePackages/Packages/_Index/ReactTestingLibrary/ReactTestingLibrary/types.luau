local Parent = script.Parent.Parent
local TypesModule = {}
local _ = require(Parent.DomTestingLibrary).queries
local _ = require(script.Parent.jsHelpers["react-dom"]["test-utils"]).act
require(Parent.LuauPolyfill).Object.assign(TypesModule, require(Parent.DomTestingLibrary))

return TypesModule