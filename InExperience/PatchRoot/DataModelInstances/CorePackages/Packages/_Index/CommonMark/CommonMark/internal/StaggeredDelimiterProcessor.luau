-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local _ = require(CommonMark.parser.delimiter.DelimiterRun)
local Module = {}
Module.__index = Module

function Module.new(_delim)
	-- upvalues: Module (copy)
	return (setmetatable({
		_minLength = 0,
		_rejectsByMultipleOf3Rule = false,
		_delim = _delim,
		_processors = {}
	}, Module))
end

function Module:getOpeningCharacter()
	return self._delim
end

function Module:getClosingCharacter()
	return self._delim
end

function Module:getMinLength()
	return self._minLength
end

function Module:add(p1)
	local MinLength = p1:getMinLength()
	local Flag = false
	
	for i, Processor in ipairs(self._processors) do
		local MinLength1 = Processor:getMinLength()
		
		if MinLength1 < MinLength then
			table.insert(self._processors, i, p1)
			Flag = true
			break
		else
			if MinLength == MinLength1 then
				error(`Cannot add two delimiter processors for char '{string.char(self._delim)}' and minimum length {MinLength}; ` .. `conflicting processors: {tostring(Processor)}, {tostring(p1)}`)
			end
		end
	end
	if not Flag then
		table.insert(self._processors, p1)
		self._minLength = MinLength
	end
	local _rejectsByMultipleOf3Rule = true
	
	for _, Processor in ipairs(self._processors) do
		if Processor._rejectsByMultipleOf3Rule ~= true then
			_rejectsByMultipleOf3Rule = false
		end
	end
	self._rejectsByMultipleOf3Rule = _rejectsByMultipleOf3Rule
end

function Module:findProcessor(LengthResult)
	for _, Processor in ipairs(self._processors) do
		if Processor:getMinLength() <= LengthResult then
			return Processor
		end
	end
	return self._processors[1]
end

function Module:process(p2, p3)
	return self:findProcessor(p2:length()):process(p2, p3)
end

return Module