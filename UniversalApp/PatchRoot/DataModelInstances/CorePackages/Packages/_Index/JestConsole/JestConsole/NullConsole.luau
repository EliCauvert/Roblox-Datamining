local Default = require(script.Parent.CustomConsole).default
local self = setmetatable({}, { __index = Default })
self.__index = self

function self.new(...)
	-- upvalues: Default (copy), self (copy)
	return (setmetatable(Default.new(...), self))
end

function self:assert() end

function self:debug() end

function self:dir() end

function self:error() end

function self:info() end

function self:log() end

function self:time() end

function self:timeEnd() end

function self:timeLog() end

function self:trace() end

function self:warn() end

function self:group() end

function self:groupCollapsed() end

function self:groupEnd() end

return { default = self }