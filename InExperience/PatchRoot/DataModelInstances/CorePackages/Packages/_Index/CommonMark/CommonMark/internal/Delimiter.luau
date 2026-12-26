-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script:FindFirstAncestor("CommonMark").node.Text)
local Module = {}
Module.__index = Module

function Module.new(Characters, DelimiterChar, _canOpen, _canClose, Previous)
	-- upvalues: Module (copy)
	return (setmetatable({
		next = nil,
		characters = Characters,
		delimiterChar = DelimiterChar,
		_canOpen = _canOpen,
		_canClose = _canClose,
		previous = Previous,
		_originalLength = #Characters
	}, Module))
end

function Module:canOpen()
	return self._canOpen
end

function Module:canClose()
	return self._canClose
end

function Module:length(): number
	return #self.characters
end

function Module:originalLength()
	return self._originalLength
end

function Module:getOpener()
	return self.characters[#self.characters]
end

function Module:getCloser()
	return self.characters[1]
end

function Module:getOpeners(p1: number)
	if not (p1 >= 1 and p1 <= self:length()) then
		error(`length must be between 1 and {self:length()}, was {p1}`)
	end
	return table.move(self.characters, #self.characters - p1 + 1, #self.characters, 1, {})
end

function Module:getClosers(p1: number)
	if not (p1 >= 1 and p1 <= self:length()) then
		error(`length must be between 1 and {self:length()}, was {p1}`)
	end
	return table.move(self.characters, 1, p1, 1, {})
end

return Module