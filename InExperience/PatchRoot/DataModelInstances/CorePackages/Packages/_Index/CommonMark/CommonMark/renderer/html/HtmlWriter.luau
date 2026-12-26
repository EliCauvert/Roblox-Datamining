-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local EscapingModule = require(CommonMark.internal.util.Escaping)
local _ = require(CommonMark.internal.port.LinkedHashMap)
local ByteFunction = string.byte
local Module = {}
Module.__index = Module

function Module.new(_buffer)
	-- upvalues: Module (copy)
	return (setmetatable({ _lastChar = 0, _buffer = _buffer, _n = #_buffer }, Module))
end

function Module:raw(p1)
	self:append(p1)
end

function Module:text(p1)
	-- upvalues: EscapingModule (copy)
	self:append(EscapingModule.escapeHtml(p1))
end

function Module:tag(p1, p2, p3)
	-- upvalues: EscapingModule (copy)
	self:append("<")
	self:append(p1)
	
	if p2 ~= nil and not p2:isEmpty() then
		for i, Value in p2:entrySet() do
			self:append(" ")
			self:append(EscapingModule.escapeHtml(i))
			
			if Value ~= nil then
				self:append("=\"")
				self:append(EscapingModule.escapeHtml(Value))
				self:append("\"")
			end
		end
	end
	if p3 then
		self:append(" /")
	end
	self:append(">")
end

function Module:line()
	if self._lastChar ~= 0 and self._lastChar ~= 10 then
		self:append("\n")
	end
end

function Module:append(EscapeHtmlResult)
	-- upvalues: ByteFunction (copy)
	self._n += 1
	self._buffer[self._n] = EscapeHtmlResult
	local CountEscapeHtmlResult = #EscapeHtmlResult
	
	if CountEscapeHtmlResult ~= 0 then
		self._lastChar = ByteFunction(EscapeHtmlResult, CountEscapeHtmlResult)
	end
end

return Module