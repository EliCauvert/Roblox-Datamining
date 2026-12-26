-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local UtilsModule = require(script:FindFirstAncestor("VrSpatialUi").Utils)
local Module = {}
Module.__index = Module

function Module:getCFrame()
	return self.part.CFrame
end

function Module:setCFrame(p1)
	self.part.CFrame = p1
end

function Module:updateTransparency()
	if self.dragBarState == "Hovering" then
		self.dragBarImage.ImageTransparency = 0.2
		
		return
	end
	if self.dragBarState == "Dragging" then
		self.dragBarImage.ImageTransparency = 0
	else
		self.dragBarImage.ImageTransparency = 0.6
	end
end

function Module:updateState()
	if self.dragging then
		self.dragBarState = "Dragging"
	elseif self.hovering and not self.dragging then
		self.dragBarState = "Hovering"
	else
		self.dragBarState = "Idle"
	end
	self:updateTransparency()
end

function Module:startDrag(UiGroupOffSet)
	self.everDragged = true
	self.dragging = true
	self.uiGroupOffSet = UiGroupOffSet
	self:updateState()
end

function Module:isEverDragged()
	return self.everDragged
end

function Module:dragEnd()
	self.dragging = false
	self:updateState()
end

function Module:startHover()
	self.hovering = true
	self:updateState()
end

function Module:hoverEnd()
	self.hovering = false
	self:updateState()
end

function Module:show()
	self.part.Parent = self.partsParent
end

function Module:hide()
	self.part.Parent = nil
end

function Module:rescale(p1)
	-- upvalues: UtilsModule (copy)
	self.part.Size *= p1
	
	if self.uiGroupOffSet then
		self.uiGroupOffSet = UtilsModule.rescaleCFramePosition(self.uiGroupOffSet, p1)
	end
end

function Module.new(Part, DragBarImage)
	-- upvalues: Module (copy)
	local Data = {
		hovering = false,
		dragging = false,
		everDragged = false,
		dragBarState = "Idle",
		uiGroupOffSet = nil,
		part = Part,
		dragBarImage = DragBarImage,
		partsParent = Part.Parent
	}
	setmetatable(Data, Module)
	Data.dragBarImage.ImageTransparency = 0.6
	
	return Data
end

return Module