local Workspace = game:GetService("Workspace")
local CaptureServiceModule = require(script.Parent.Parent.Services.CaptureService)
local _ = require(script.Parent.Types)
local ChannelIds = { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
local Callback = nil

local function _(Vector)
	return Vector3int16.new(math.round(Vector.X), math.round(Vector.Y), (math.round(Vector.Z)))
end

local function chunkRegions(Vector, Vector1)
	local List = {}
	
	for i = Vector.X, Vector1.X, 32 do
		for i1 = Vector.Y, Vector1.Y, 32 do
			for i2 = Vector.Z, Vector1.Z, 32 do
				table.insert(List, Region3int16.new(Vector3int16.new(i, i1, i2), (Vector3int16.new(math.min(i + 32 - 1, Vector1.X), math.min(i1 + 32 - 1, Vector1.Y), (math.min(i2 + 32 - 1, Vector1.Z))))))
			end
		end
	end
	return List
end

local function toStuds(p1): Region3
	local Min = p1.Min
	local Max = p1.Max
	
	return Region3.new(Vector3.new(Min.X, Min.Y, Min.Z) * 4, Vector3.new(Max.X + 1, Max.Y + 1, Max.Z + 1) * 4)
end

local function isSameVoxel(VoxelChannels, VoxelChannels1, p1, p2, p3): boolean
	return VoxelChannels.SolidMaterial[p1][p2][p3] == VoxelChannels1.SolidMaterial[p1][p2][p3] and VoxelChannels.SolidOccupancy[p1][p2][p3] == VoxelChannels1.SolidOccupancy[p1][p2][p3] and VoxelChannels.LiquidOccupancy[p1][p2][p3] == VoxelChannels1.LiquidOccupancy[p1][p2][p3]
end

local function hasChangedVoxel(VoxelChannels, VoxelChannels1, Size): boolean
	-- upvalues: isSameVoxel (copy)
	for i = 1, Size.X do
		for i1 = 1, Size.Y do
			for i2 = 1, Size.Z do
				if not isSameVoxel(VoxelChannels, VoxelChannels1, i, i1, i2) then
					return true
				end
			end
		end
	end
	return false
end

local function restoreChunk(Terrain, p1, Region)
	-- upvalues: ChannelIds (copy), hasChangedVoxel (copy), isSameVoxel (copy)
	local VoxelChannels = Terrain:ReadVoxelChannels(Region, 4, ChannelIds)
	Terrain:PasteRegion(p1.pasted, p1.min, true)
	local VoxelChannels1 = Terrain:ReadVoxelChannels(Region, 4, ChannelIds)
	Terrain:PasteRegion(p1.live, p1.min, true)
	local Size = VoxelChannels.Size
	
	if not hasChangedVoxel(VoxelChannels, VoxelChannels1, Size) then return end
	local VoxelChannels2 = Terrain:ReadVoxelChannels(Region, 4, ChannelIds)
	
	for i = 1, Size.X do
		for i1 = 1, Size.Y do
			for i2 = 1, Size.Z do
				if not isSameVoxel(VoxelChannels, VoxelChannels1, i, i1, i2) then
					VoxelChannels2.SolidMaterial[i][i1][i2] = VoxelChannels.SolidMaterial[i][i1][i2]
					VoxelChannels2.SolidOccupancy[i][i1][i2] = VoxelChannels.SolidOccupancy[i][i1][i2]
					VoxelChannels2.LiquidOccupancy[i][i1][i2] = VoxelChannels.LiquidOccupancy[i][i1][i2]
				end
			end
		end
	end
	Terrain:WriteVoxelChannels(Region, 4, {
		SolidMaterial = VoxelChannels2.SolidMaterial,
		SolidOccupancy = VoxelChannels2.SolidOccupancy,
		LiquidOccupancy = VoxelChannels2.LiquidOccupancy
	})
end

local function destroyChunks(List)
	for _, value in List do
		value.live:Destroy()
		value.pasted:Destroy()
	end
end

return function(p2)
	-- upvalues: Workspace (copy), CaptureServiceModule (copy), Callback (ref), chunkRegions (copy), restoreChunk (copy), toStuds (copy), destroyChunks (copy)
	local Scene = p2.scene
	local Terrain = Scene.terrain
	local OriginOffset = Scene.originOffset
	local Terrain1 = Workspace.Terrain
	
	if Terrain == nil or OriginOffset == nil or Terrain1 == nil then
		return nil
	end
	local TerrainRegionExtents = CaptureServiceModule:GetTerrainRegionExtents(Terrain)
	local HubPositionRatio = (p2.hubPosition - OriginOffset) / 4
	local NewMin = TerrainRegionExtents.Min + HubPositionRatio
	local Vector3int16_1 = Vector3int16.new(math.round(NewMin.X), math.round(NewMin.Y), (math.round(NewMin.Z)))
	local NewMax = TerrainRegionExtents.Max + HubPositionRatio
	local Vector3int16_2 = Vector3int16.new(math.round(NewMax.X), math.round(NewMax.Y), (math.round(NewMax.Z)))
	
	if Callback ~= nil then
		Callback()
	end
	local ChunkRegionsResult = chunkRegions(Vector3int16_1, Vector3int16_2)
	local CopyRegionResults = {}
	
	for i, value in ChunkRegionsResult do
		CopyRegionResults[i] = Terrain1:CopyRegion(value)
	end
	local t = {}
	local Success, Result = pcall(function()
		-- upvalues: Terrain1 (copy), Terrain (copy), Vector3int16_1 (copy), ChunkRegionsResult (copy), t (copy), CopyRegionResults (copy)
		Terrain1:PasteRegion(Terrain, Vector3int16_1, true)
		
		for i, value in ChunkRegionsResult do
			t[i] = {
				min = value.Min,
				live = CopyRegionResults[i],
				pasted = Terrain1:CopyRegion(value)
			}
		end
	end)
	
	if not Success then
		for i1, value1 in ChunkRegionsResult do
			Terrain1:PasteRegion(CopyRegionResults[i1], value1.Min, true)
			CopyRegionResults[i1]:Destroy()
		end
		for _, value2 in t do
			value2.pasted:Destroy()
		end
		error(Result, 0)
	end
	local Flag = false
	
	local function restore()
		-- upvalues: Flag (ref), p2 (copy), Callback (upval), restore (copy), t (copy), restoreChunk (upval), Terrain1 (copy), toStuds (upval), ChunkRegionsResult (copy), destroyChunks (upval)
		if Flag then return end
		Flag = true
		p2.hasPastedTerrain = false
		
		if Callback == restore then
			Callback = nil
		end
		for i, value in t do
			restoreChunk(Terrain1, value, toStuds(ChunkRegionsResult[i]))
		end
		destroyChunks(t)
	end
	
	Callback = restore
	p2.hasPastedTerrain = true
	
	return restore
end