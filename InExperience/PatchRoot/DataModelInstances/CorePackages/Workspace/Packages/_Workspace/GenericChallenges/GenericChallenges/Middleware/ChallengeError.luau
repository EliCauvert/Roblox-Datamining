-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local ErrorKindModule = require(GenericChallenges.Types.ErrorKind)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Module = {}
Module.__index = Module

function Module.new(Kind, Data)
	-- upvalues: Module (copy)
	return (setmetatable({ kind = Kind, data = Data }, Module))
end

function Module.match(p1)
	-- upvalues: LuauPolyfillModule (copy), Module (copy)
	return LuauPolyfillModule.instanceof(p1, Module)
end

function Module:matchAbandoned(): boolean
	-- upvalues: Module (copy), ErrorKindModule (copy)
	return Module.match(self) and self.kind == ErrorKindModule.Abandoned
end

return Module