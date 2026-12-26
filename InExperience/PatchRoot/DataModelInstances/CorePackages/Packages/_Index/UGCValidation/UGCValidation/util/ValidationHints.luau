-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.9ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local BoundsCalculatorModule = require(Parent.util.BoundsCalculator)
local BoundsDataUtilsModule = require(Parent.util.BoundsDataUtils)
local ParseContentIdsModule = require(Parent.util.ParseContentIds)
local GetMeshInfoModule = require(Parent.util.getMeshInfo)
local GetMeshVertsModule = require(Parent.util.getMeshVerts)
local Config = { MeshPart = { "MeshId" } }
local Config1 = { MeshPart = { MeshId = true } }

local function validateMeshIds(Part, p1)
	-- upvalues: ParseContentIdsModule (copy), Config (copy), Config1 (copy)
	if ParseContentIdsModule.parseWithErrorCheck({}, {}, Part, Config, Config1, p1) then
		return true
	else
		return false, { Part.Name .. " does not have a MeshId" }
	end
end

local function validateAllMeshParts(p1, p2)
	-- upvalues: ConstantsModule (copy), validateMeshIds (copy)
	local ValidateMeshIdsResult2 = nil
	for _, Value in ConstantsModule.ASSET_TYPE_INFO do
		if Value.isBodyPart then
			for i, SubPart in pairs(Value.subParts) do
				local Part = p1[i]
				
				if not Part or Part.ClassName ~= "MeshPart" then
					return false, { i .. " missing" }
				end
				if Part.Name ~= i then
					return false, { i .. " input data is incorrectly set-up" }
				end
				local ValidateMeshIdsResult
				ValidateMeshIdsResult, ValidateMeshIdsResult2 = validateMeshIds(Part, p2)
				
				if not ValidateMeshIdsResult then
					return false, ValidateMeshIdsResult2
				end
				local Map = { [SubPart.rigAttachmentToParent.name] = 0 }
				local Count = 1
				
				for OtherAttachment in SubPart.otherAttachments do
					if string.find(OtherAttachment, "RigAttachment$") ~= nil then
						Map[OtherAttachment] = 0
						Count += 1
					end
				end
				local Count1 = 0
				
				for _, Attachment in Part:GetChildren() do
					if Attachment.ClassName == "Attachment" and Map[Attachment.Name] then
						if Map[Attachment.Name] == 1 then
							return false, {
								i .. " has duplicate rig attachments: " .. Attachment.Name
							}
						end
						Map[Attachment.Name] += 1
						Count1 += 1
					end
				end
				if Count1 ~= Count then
					return false, { "Missing rig attachments" }
				end
			end
		end
	end
	return true
end

local function isWindowValid(p3, p4): boolean
	return p3 <= p4
end

local List = { "X", "Y", "Z" }

local function calculateScalingWindow(CombineBoundsResult, Bounds)
	-- upvalues: BoundsDataUtilsModule (copy), List (copy)
	local BoundsDimensions, _, BoundsDimensions3 = BoundsDataUtilsModule.calculateBoundsDimensions(CombineBoundsResult)
	local Data = {
		meshSize = BoundsDimensions,
		overallSize = BoundsDimensions3,
		scaleTypes = {}
	}
	
	for i, Bound in Bounds do
		local Config = { max = math.huge, min = -math.huge }
		
		for _, Value in List do
			Config[Value] = {
				min = 0.00005 + Bound.minSize[Value] / BoundsDimensions[Value],
				max = Bound.maxSize[Value] / BoundsDimensions3[Value] - 0.00005
			}
			Config[Value].ok = Config[Value].min <= Config[Value].max
			Config.max = math.min(Config.max, Config[Value].max)
			Config.min = math.max(Config.min, Config[Value].min)
		end
		Config.ok = Config.min <= Config.max
		Data.scaleTypes[i] = Config
	end
	return Data
end

local function combineScalingWindows(List)
	local T = {}
	
	for _, Value in List do
		for i, ScaleType in Value.scaleTypes do
			T[i] = T[i] or { max = math.huge, min = -math.huge }
			T[i].max = math.min(T[i].max, ScaleType.max)
			T[i].min = math.max(T[i].min, ScaleType.min)
		end
	end
	return T
end

local function createFinalResults(p3)
	-- upvalues: List (copy)
	local Data = { meshSize = p3.meshSize, overallSize = p3.overallSize }
	
	for i, ScaleType in p3.scaleTypes do
		local T = {}
		
		for _, Value in List do
			T[Value] = ScaleType[Value]
		end
		T.ok = ScaleType.ok
		T.min = ScaleType.min
		T.max = ScaleType.max
		Data[i] = T
	end
	return Data
end

return {
	preprocessDataAsync = function(p4, p5)
		-- upvalues: validateAllMeshParts (copy), ConstantsModule (copy), GetMeshInfoModule (copy), GetMeshVertsModule (copy)
		local ValidateAllMeshPartsResult, ValidateAllMeshPartsResult2 = validateAllMeshParts(p4, p5)
		
		if not ValidateAllMeshPartsResult then
			return { ok = false, errors = ValidateAllMeshPartsResult2 }
		end
		local MeshData = {}
		local MeshVertsModule2 = nil
		local MeshInfoModule2 = nil
		
		for _, Value in ConstantsModule.ASSET_TYPE_INFO do
			if Value.isBodyPart then
				for SubPart in Value.subParts do
					assert(p4[SubPart].ClassName == "MeshPart")
					local v1 = p4[SubPart]
					local MeshInfoModule, MeshInfoModule3
					MeshInfoModule, MeshInfoModule2, MeshInfoModule3 = GetMeshInfoModule(v1, ConstantsModule.MESH_CONTENT_TYPE.RENDER_MESH, p5)
					
					if not MeshInfoModule then
						return { ok = false, errors = MeshInfoModule2 }
					end
					MeshData[v1.MeshId] = {}
					local Mesh = MeshData[v1.MeshId]
					local MeshVertsModule, MeshVertsModule3
					MeshVertsModule, MeshVertsModule2, MeshVertsModule3 = GetMeshVertsModule(MeshInfoModule3, p5)
					
					if not MeshVertsModule then
						return { ok = false, errors = MeshVertsModule2 }
					end
					Mesh.verts = MeshVertsModule3
				end
			end
		end
		return { ok = true, cache = { meshData = MeshData } }
	end,
	isPreprocessDataCached = function(p6, p7): boolean
		-- upvalues: ConstantsModule (copy)
		local MeshData = p7.meshData
		
		for _, Value in ConstantsModule.ASSET_TYPE_INFO do
			if Value.isBodyPart then
				for SubPart in pairs(Value.subParts) do
					local Part = p6[SubPart]
					
					if Part and Part.ClassName == "MeshPart" and Part.MeshId ~= "" then
						if not MeshData then
							return false
						end
						local Mesh = MeshData[Part.MeshId]
						
						if not Mesh then
							return false
						elseif not Mesh.verts then
							return false
						end
						continue
					end
				end
			end
		end
		return true
	end,
	calculateScaleToValidateBoundsAsync = function(p8, p9, p10)
		-- upvalues: validateAllMeshParts (copy), BoundsCalculatorModule (copy), BoundsDataUtilsModule (copy), calculateScalingWindow (copy), ConstantsModule (copy), combineScalingWindows (copy), createFinalResults (copy)
		local ValidateAllMeshPartsResult, ValidateAllMeshPartsResult2 = validateAllMeshParts(p8, p9)
		
		if not ValidateAllMeshPartsResult then
			return { ok = false, errors = ValidateAllMeshPartsResult2 }
		end
		local IndividualFullBodyPartsData, IndividualFullBodyPartsData2, IndividualFullBodyPartsData3 = BoundsCalculatorModule.calculateIndividualFullBodyPartsData(p8, p9, p10, true)
		
		if not IndividualFullBodyPartsData then
			return {
				ok = false,
				errors = IndividualFullBodyPartsData2 or { "Errors calculating parts metrics" }
			}
		end
		local CombineBoundsResult = {}
		
		for _, Value in IndividualFullBodyPartsData3 do
			CombineBoundsResult = BoundsDataUtilsModule.combineBounds(CombineBoundsResult, Value.boundsData)
		end
		local Data = {
			FullBody = calculateScalingWindow(CombineBoundsResult, ConstantsModule.FULL_BODY_BOUNDS)
		}
		
		for i, Value1 in ConstantsModule.ASSET_TYPE_INFO do
			if Value1.isBodyPart then
				local CombineBoundsResult1 = {}
				
				for SubPart in Value1.subParts do
					CombineBoundsResult1 = BoundsDataUtilsModule.combineBounds(CombineBoundsResult1, IndividualFullBodyPartsData3[SubPart].boundsData)
				end
				Data[i.Name] = calculateScalingWindow(CombineBoundsResult1, ConstantsModule.ASSET_TYPE_INFO[i].bounds)
			end
		end
		local Scale: number? = nil
		local ScaleType = nil
		
		for i, Value2 in combineScalingWindows(Data) do
			if Value2.min <= Value2.max then
				if Value2.min <= 1 and Value2.max >= 1 then
					Scale = 1
					ScaleType = i
					break
				else
					local Min = if math.abs(1 - Value2.min) < math.abs(1 - Value2.max) then Value2.min else Value2.max
					
					if not Scale or math.abs(1 - Min) < math.abs(1 - Scale) then
						Scale = Min
						ScaleType = i
					end
				end
			end
		end
		local Data1 = {
			ok = true,
			Overall = { ok = Scale ~= nil, scale = Scale, scaleType = ScaleType }
		}
		
		for i, Entry in Data do
			Data1[i] = createFinalResults(Entry)
		end
		return Data1
	end
}