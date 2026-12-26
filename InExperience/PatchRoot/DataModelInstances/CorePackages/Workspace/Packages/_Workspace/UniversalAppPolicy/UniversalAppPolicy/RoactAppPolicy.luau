-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local PolicyProviderModule = require(Parent.PolicyProvider)
local Logger = require(Parent.Loggers).Logger
local UniversalAppPolicyModule = require(script.Parent.UniversalAppPolicy)
PolicyProviderModule.Logger:setParent(Logger)

return UniversalAppPolicyModule