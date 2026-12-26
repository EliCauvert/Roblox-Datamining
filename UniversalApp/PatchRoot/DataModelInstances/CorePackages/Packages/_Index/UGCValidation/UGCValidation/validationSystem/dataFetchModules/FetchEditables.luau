-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local Parent = script.Parent.Parent.Parent
local CreateEditableInstancesForContextModule = require(Parent.util.createEditableInstancesForContext)
local GetMeshSizeModule = require(Parent.util.getMeshSize)
local SharedDataMember = require(Parent.validationSystem.ValidationEnums).SharedDataMember
local _ = require(Parent.util.Types)
local GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecksFixedAlgo)
local Module = {
	cleanup = function(List)
		for i, Value in List do
			if Value.createdInValidation then
				Value.editable:Destroy()
			end
			if Value.isPBR ~= nil then
				for _, Value1 in Value do
					if typeof(Value1) == "table" and Value1.createdInValidation then
						Value1.editable:Destroy()
					end
				end
			end
			List[i] = nil
		end
	end
}

local function getMeshData(Object, p1, p2)
	-- upvalues: CreateEditableInstancesForContextModule (copy), GetMeshSizeModule (copy)
	local MeshContent = Object:IsA("MeshPart") and Object.MeshContent or Content.fromUri(Object.MeshId)
	local EditableMeshEditableInstanceInfo, EditableMeshEditableInstanceInfo2 = CreateEditableInstancesForContextModule.getEditableInstanceInfo(MeshContent, p2, "EditableMesh", p1)
	
	if not EditableMeshEditableInstanceInfo then
		return false
	end
	local MeshSize = nil
	local Scale = nil
	
	if Object:IsA("MeshPart") then
		if Object.MeshContent.SourceType == Enum.ContentSourceType.Object then
			MeshSize = GetMeshSizeModule({
				editableMesh = EditableMeshEditableInstanceInfo2.instance
			})
			Scale = Vector3.new(1, 1, 1)
		else
			MeshSize = Object.MeshSize
			Scale = Object.Size / Object.MeshSize
		end
	elseif Object:IsA("SpecialMesh") then
		MeshSize = GetMeshSizeModule({
			editableMesh = EditableMeshEditableInstanceInfo2.instance
		})
		Scale = Object.Scale
	end
	return true, {
		editable = EditableMeshEditableInstanceInfo2.instance,
		createdInValidation = EditableMeshEditableInstanceInfo2.created,
		originalSize = MeshSize,
		scale = Scale
	}
end

local function getTextureData(Part: Part, p1, p2)
	-- upvalues: GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule (copy), CreateEditableInstancesForContextModule (copy), Module (copy)
	local SurfaceAppearance = Part:FindFirstChildWhichIsA("SurfaceAppearance")
	local Data = if SurfaceAppearance == nil then {
		isPBR = false,
		Texture = if Part:IsA("MeshPart") then Part.TextureContent else Content.fromUri(Part.TextureId)
	} else {
		isPBR = true,
		ColorMap = SurfaceAppearance.ColorMapContent,
		MetalnessMap = SurfaceAppearance.MetalnessMapContent,
		NormalMap = SurfaceAppearance.NormalMapContent,
		RoughnessMap = SurfaceAppearance.RoughnessMapContent,
		EmissiveMask = SurfaceAppearance.EmissiveMaskContent
	}
	local Data1 = { isPBR = Data.isPBR }
	
	if GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule() and SurfaceAppearance ~= nil then
		Data1.EmissiveTint = SurfaceAppearance.EmissiveTint
		Data1.EmissiveStrength = SurfaceAppearance.EmissiveStrength
	end
	for i, Entry in Data do
		if GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule() then
			if i == "isPBR" or i == "EmissiveTint" or i == "EmissiveStrength" or Entry.SourceType == Enum.ContentSourceType.None then
				continue
			end
		elseif i == "isPBR" or Entry.SourceType == Enum.ContentSourceType.None then
			continue
		end
		local EditableImageEditableInstanceInfo, EditableImageEditableInstanceInfo2 = CreateEditableInstancesForContextModule.getEditableInstanceInfo(Entry, p2, "EditableImage", p1)
		
		if not EditableImageEditableInstanceInfo then
			Module.cleanup(Data1)
			
			return false
		end
		Data1[i] = {
			editable = EditableImageEditableInstanceInfo2.instance,
			createdInValidation = EditableImageEditableInstanceInfo2.created
		}
	end
	return true, Data1
end

local function getCageData(WrapLayer, IsOuterCagesDataMatch, p3, p4)
	-- upvalues: CreateEditableInstancesForContextModule (copy), GetMeshSizeModule (copy)
	local CageMeshContent = nil
	local CageOrigin = nil
	if IsOuterCagesDataMatch or WrapLayer.ClassName ~= "WrapLayer" then
		CageMeshContent = WrapLayer.CageMeshContent
		CageOrigin = WrapLayer.CageOrigin
	else
		CageMeshContent = WrapLayer.ReferenceMeshContent
		CageOrigin = WrapLayer.ReferenceOrigin
	end
	local EditableMeshEditableInstanceInfo, EditableMeshEditableInstanceInfo2 = CreateEditableInstancesForContextModule.getEditableInstanceInfo(CageMeshContent, p4, "EditableMesh", p3)
	
	if EditableMeshEditableInstanceInfo then
		return true, {
			editable = EditableMeshEditableInstanceInfo2.instance,
			createdInValidation = EditableMeshEditableInstanceInfo2.created,
			originalSize = GetMeshSizeModule({
				editableMesh = EditableMeshEditableInstanceInfo2.instance
			}),
			origin = CageOrigin
		}
	else
		return false
	end
end

local function getDataInstance(Object, OuterCagesData)
	-- upvalues: SharedDataMember (copy)
	local Object1 = Object:IsA("MeshPart") and Object or Object:FindFirstChildOfClass("SpecialMesh")
	
	if Object1 then
		local BaseWrap = Object:FindFirstChildWhichIsA("BaseWrap")
		
		if OuterCagesData == SharedDataMember.renderMeshesData then
			return true, Object1
		elseif OuterCagesData == SharedDataMember.meshTextures then
			local HasSurfaceAppearance = Object1:FindFirstChildWhichIsA("SurfaceAppearance") ~= nil
			local IsNotTextureIdMatch: boolean = Object1.ClassName == "SpecialMesh" and Object1.TextureId ~= ""
			
			return Object1.ClassName == "MeshPart" and Object1.TextureContent.SourceType ~= Enum.ContentSourceType.None or (HasSurfaceAppearance or IsNotTextureIdMatch), Object1
		elseif OuterCagesData == SharedDataMember.outerCagesData and BaseWrap then
			return BaseWrap.CageMeshContent.SourceType ~= Enum.ContentSourceType.None, BaseWrap
		elseif OuterCagesData == SharedDataMember.innerCagesData and BaseWrap and BaseWrap.ClassName == "WrapLayer" then
			return BaseWrap.ReferenceMeshContent.SourceType ~= Enum.ContentSourceType.None, BaseWrap
		end
	end
	return false
end

function Module.getDatas(Object, OuterCagesData, p3, p4, p5)
	-- upvalues: getDataInstance (copy), SharedDataMember (copy), getMeshData (copy), getCageData (copy), getTextureData (copy), Module (copy)
	local T = {}
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	
	for _, Descendant in Descendants do
		local DataInstance, DataInstance2 = getDataInstance(Descendant, OuterCagesData)
		
		if DataInstance then
			local v1 = nil
			local v2 = nil
			
			if OuterCagesData == SharedDataMember.renderMeshesData then
				v1, v33 = getMeshData(DataInstance2, p3, p4)
			elseif OuterCagesData == SharedDataMember.innerCagesData or OuterCagesData == SharedDataMember.outerCagesData then
				v1, v33 = getCageData(DataInstance2, OuterCagesData == SharedDataMember.outerCagesData, p3, p4)
			elseif OuterCagesData == SharedDataMember.meshTextures then
				v1, v33 = getTextureData(DataInstance2, p3, p5)
			end
			if not v1 or v2 == nil then
				Module.cleanup(T)
				
				return
			end
			T[Descendant.Name] = v2
		end
	end
	return T
end

return Module