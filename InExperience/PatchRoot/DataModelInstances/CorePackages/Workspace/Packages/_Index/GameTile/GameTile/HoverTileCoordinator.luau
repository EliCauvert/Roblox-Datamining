-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Signal = require(script:FindFirstAncestor("GameTile").Parent.AppCommonLib).Signal
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Signal (copy), Module (copy)
	local Config = {
		hoveredKey = nil,
		waitingForHover = nil,
		changed = Signal.new()
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:requestHover(HoveredKey)
	if self.hoveredKey == HoveredKey then return end
	if self.waitingForHover == HoveredKey then return end
	if self.hoveredKey == nil or self.waitingForHover ~= nil then
		self.hoveredKey = HoveredKey
		self.waitingForHover = nil
		self.changed:fire(self.hoveredKey)
	else
		self.waitingForHover = HoveredKey
	end
end

function Module:cancelHover(HoveredKey)
	if self.hoveredKey == HoveredKey then
		if self.waitingForHover == nil then
			self.hoveredKey = nil
		else
			self.hoveredKey = self.waitingForHover
			self.waitingForHover = nil
		end
		self.changed:fire(self.hoveredKey)
	elseif self.waitingForHover == HoveredKey then
		self.waitingForHover = nil
	end
end

function Module:reset()
	local HoveredKey = self.hoveredKey
	self.waitingForHover = nil
	self.hoveredKey = nil
	
	if HoveredKey ~= nil then
		self.changed:fire(self.hoveredKey)
	end
end

Module.default = Module.new()

return Module