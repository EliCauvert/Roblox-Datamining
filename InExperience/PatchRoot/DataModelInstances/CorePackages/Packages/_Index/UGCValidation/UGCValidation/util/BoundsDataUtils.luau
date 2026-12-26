-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local CalculateMinMaxModule = require(Parent.util.calculateMinMax)
local Module = {}

function Module.combineBounds(p1, p2)
	-- upvalues: CalculateMinMaxModule (copy), Module (copy)
	local MinMaxModule, MinMaxModule2 = CalculateMinMaxModule(p1.minMeshCorner, p1.maxMeshCorner, p2.minMeshCorner, p2.maxMeshCorner)
	local MinMaxModule1, MinMaxModule2_1 = CalculateMinMaxModule(p1.minRigAttachment, p1.maxRigAttachment, p2.minRigAttachment, p2.maxRigAttachment)
	local Data = {
		minMeshCorner = MinMaxModule,
		maxMeshCorner = MinMaxModule2,
		minRigAttachment = MinMaxModule1,
		maxRigAttachment = MinMaxModule2_1
	}
	Module.setOverallBounds(Data)
	
	return Data
end

function Module.expandMeshBounds(p1, p2)
	-- upvalues: CalculateMinMaxModule (copy)
	p1.minMeshCorner, p1.maxMeshCorner = CalculateMinMaxModule(p1.minMeshCorner, p1.maxMeshCorner, p2, p2)
end

function Module.expandRigAttachmentBounds(p1, p2)
	-- upvalues: CalculateMinMaxModule (copy)
	p1.minRigAttachment, p1.maxRigAttachment = CalculateMinMaxModule(p1.minRigAttachment, p1.maxRigAttachment, p2, p2)
end

function Module.setOverallBounds(p1)
	-- upvalues: CalculateMinMaxModule (copy)
	p1.minOverall, p1.maxOverall = CalculateMinMaxModule(p1.minMeshCorner, p1.maxMeshCorner, p1.minRigAttachment, p1.maxRigAttachment)
end

function Module.calculateBoundsCenters(p1)
	local MinMeshCornerRatio = if p1.minMeshCorner and p1.maxMeshCorner then (p1.minMeshCorner + p1.maxMeshCorner) / 2 else nil
	local MinRigAttachmentRatio = if p1.minRigAttachment and p1.maxRigAttachment then (p1.minRigAttachment + p1.maxRigAttachment) / 2 else nil
	
	if p1.minOverall and p1.maxOverall then
		return MinMeshCornerRatio, MinRigAttachmentRatio, (p1.minOverall + p1.maxOverall) / 2
	else
		return MinMeshCornerRatio, MinRigAttachmentRatio, nil
	end
end

function Module.calculateBoundsDimensions(p1)
	local MaxMeshCornerDelta = if p1.minMeshCorner and p1.maxMeshCorner then p1.maxMeshCorner - p1.minMeshCorner else nil
	local MaxRigAttachmentDelta = if p1.minRigAttachment and p1.maxRigAttachment then p1.maxRigAttachment - p1.minRigAttachment else nil
	
	if p1.minOverall and p1.maxOverall then
		return MaxMeshCornerDelta, MaxRigAttachmentDelta, p1.maxOverall - p1.minOverall
	else
		return MaxMeshCornerDelta, MaxRigAttachmentDelta, nil
	end
end

return Module