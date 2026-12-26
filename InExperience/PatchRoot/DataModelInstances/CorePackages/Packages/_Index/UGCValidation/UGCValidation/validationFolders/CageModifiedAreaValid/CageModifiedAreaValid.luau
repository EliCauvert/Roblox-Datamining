-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValuesModule = require(Parent.WrapTargetCageUVReferenceValues)
local CollisionTestUtilModule = require(Parent.util.CollisionTestUtil)
local StringUtilModule = require(Parent.util.StringUtil)
local UGCValidateExcludedUVModifyRequirements = game:DefineFastInt("UGCValidateExcludedUVModifyRequirements", 14)
local UGCValidatePartUVModifyRequirements = game:DefineFastInt("UGCValidatePartUVModifyRequirements", 45)
local UGCValidateRenderMeshInsideModifiedArea = game:DefineFastInt("UGCValidateRenderMeshInsideModifiedArea", 70)
local Number: number? = tonumber((game:DefineFastString("UGCValidateModifiedAreaPaddingModifier", "1.1")))
local Map = {
	[Enum.AssetType.LeftShoeAccessory] = {
		allowedParts = {
			LeftFoot = true,
			LeftLowerLeg = true,
			LeftUpperLeg = true
		},
		mainParts = { LeftFoot = true }
	},
	[Enum.AssetType.RightShoeAccessory] = {
		allowedParts = {
			RightFoot = true,
			RightLowerLeg = true,
			RightUpperLeg = true
		},
		mainParts = { RightFoot = true }
	}
}
local Categories = { ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING }
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.innerCagesData,
	ValidationEnumsModule.SharedDataMember.outerCagesData,
	ValidationEnumsModule.SharedDataMember.renderMeshesData
}

local function gatherUVs(AllowedParts)
	-- upvalues: WrapTargetCageUVReferenceValuesModule (copy)
	local List = {}
	
	for AllowedPart in AllowedParts do
		for _, Value in assert(WrapTargetCageUVReferenceValuesModule[AllowedPart], "Body area not found in UV reference values") do
			table.insert(List, Value)
		end
	end
	return List
end

local function lazyGetUVsExcludedForAssetType(p1)
	-- upvalues: WrapTargetCageUVReferenceValuesModule (copy), gatherUVs (copy)
	if not p1.uVsDisallowedForAssetType then
		local T = {}
		
		for i in WrapTargetCageUVReferenceValuesModule do
			if not p1.allowedParts[i] then
				T[i] = true
			end
		end
		p1.uVsDisallowedForAssetType = gatherUVs(T)
	end
	return p1.uVsDisallowedForAssetType
end

local function lazyGetUVsForAssetType(p2) --[[ Line: 106 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: gatherUVs (copy)
	if not p2.uVsForAssetType then
		p2.uVsForAssetType = gatherUVs(p2.allowedParts)
	end
	return p2.uVsForAssetType
end

local function lazyGetMainUVsForAssetType(p2) --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: gatherUVs (copy)
	if not p2.mainUVsForAssetType then
		p2.mainUVsForAssetType = gatherUVs(p2.mainParts)
	end
	return p2.mainUVsForAssetType
end

return {
	categories = Categories,
	requiredData = RequiredData,
	conditionalData = {},
	expectedFailures = {},
	run = function(p2, p3)
		-- upvalues: Map (copy), lazyGetUVsExcludedForAssetType (copy), UGCValidationService (copy), UGCValidateExcludedUVModifyRequirements (copy), ErrorSourceStringsModule (copy), StringUtilModule (copy), gatherUVs (copy), UGCValidatePartUVModifyRequirements (copy), Number (copy), CollisionTestUtilModule (copy), UGCValidateRenderMeshInsideModifiedArea (copy), lazyGetUVsForAssetType (copy), lazyGetMainUVsForAssetType (copy)
		local AssetType = p3.uploadEnum.assetType
		local Entry = Map[AssetType]
		
		if not Entry then return end
		local Handle = p3.innerCagesData.Handle
		local Handle1 = p3.outerCagesData.Handle
		
		if not Handle or not Handle1 then return end
		local Origin = Handle.origin
		local Origin1 = Handle1.origin
		local LazyGetUVsExcludedForAssetTypeResult = lazyGetUVsExcludedForAssetType(Entry)
		
		if #LazyGetUVsExcludedForAssetTypeResult > 0 then
			local EditableMeshNumModifiedCageUVsInSet, EditableMeshNumModifiedCageUVsInSet2, EditableMeshNumModifiedCageUVsInSet3 = UGCValidationService:CalculateEditableMeshNumModifiedCageUVsInSet(LazyGetUVsExcludedForAssetTypeResult, Handle.editable, Origin, Handle1.editable, Origin1)
			assert(EditableMeshNumModifiedCageUVsInSet == #LazyGetUVsExcludedForAssetTypeResult, "all the UVs in allExcludedUVsForBodyArea sent in to CalculateEditableMeshNumModifiedCageUVsInSet should be unique")
			
			if EditableMeshNumModifiedCageUVsInSet2 ~= 0 then
				local Value = EditableMeshNumModifiedCageUVsInSet3 / EditableMeshNumModifiedCageUVsInSet2 * 100
				
				if UGCValidateExcludedUVModifyRequirements < Value then
					p2:fail(ErrorSourceStringsModule.Keys.CageUV_TooManyExcludedModified, {
						modifiedPercent = tostring((math.floor(Value))),
						assetTypeName = AssetType.Name,
						maxPercent = tostring(UGCValidateExcludedUVModifyRequirements),
						allowedArea = StringUtilModule.keysToString(Entry.allowedParts, "/")
					})
				end
			end
		end
		local LazyGetMainUVsForAssetTypeResult = lazyGetMainUVsForAssetType(Entry)
		
		if #LazyGetMainUVsForAssetTypeResult > 0 then
			local EditableMeshNumModifiedCageUVsInSet1, _, EditableMeshNumModifiedCageUVsInSet3_1 = UGCValidationService:CalculateEditableMeshNumModifiedCageUVsInSet(LazyGetMainUVsForAssetTypeResult, Handle.editable, Origin, Handle1.editable, Origin1)
			assert(EditableMeshNumModifiedCageUVsInSet1 == #LazyGetMainUVsForAssetTypeResult, "all the UVs in allUVsForBodyArea sent in to CalculateEditableMeshNumModifiedCageUVsInSet should be unique")
			local Value2 = EditableMeshNumModifiedCageUVsInSet3_1 / EditableMeshNumModifiedCageUVsInSet1 * 100
			
			if Value2 < UGCValidatePartUVModifyRequirements then
				p2:fail(ErrorSourceStringsModule.Keys.CageUV_TooFewMainModified, {
					assetTypeName = AssetType.Name,
					requiredPercent = tostring(UGCValidatePartUVModifyRequirements),
					mainArea = StringUtilModule.keysToString(Entry.mainParts, "/"),
					currentPercent = tostring((math.floor(Value2)))
				})
			end
		end
		local LazyGetUVsForAssetTypeResult = lazyGetUVsForAssetType(Entry)
		
		if #LazyGetUVsForAssetTypeResult > 0 then
			local Handle2 = p3.renderMeshesData.Handle
			
			if not Handle2 then return end
			local EditableMeshModifiedCageBoundingBox, EditableMeshModifiedCageBoundingBox2 = UGCValidationService:CalculateEditableMeshModifiedCageBoundingBox(LazyGetUVsForAssetTypeResult, Handle.editable, Origin, Handle1.editable, Origin1)
			local EditableMeshVerts = UGCValidationService:GetEditableMeshVerts(Handle2.editable)
			
			if not EditableMeshVerts or #EditableMeshVerts == 0 then
				p2:fail(ErrorSourceStringsModule.Keys.CageUV_RenderMeshBoundsCheckFailed)
				
				return
			end
			local ScaledEditableMeshModifiedCageBoundingBox = EditableMeshModifiedCageBoundingBox2 * Number
			local Count = 0
			
			for _, EditableMeshVert in EditableMeshVerts do
				if CollisionTestUtilModule.pointInAxisAlignedBounds(EditableMeshVert, EditableMeshModifiedCageBoundingBox, ScaledEditableMeshModifiedCageBoundingBox) then
					Count += 1
				end
			end
			local Value1 = Count / #EditableMeshVerts * 100
			
			if Value1 < UGCValidateRenderMeshInsideModifiedArea then
				p2:fail(ErrorSourceStringsModule.Keys.CageUV_RenderMeshOutsideModifiedArea, {
					currentPercent = tostring((math.floor(Value1))),
					allowedArea = StringUtilModule.keysToString(Entry.allowedParts, "/"),
					requiredPercent = tostring(UGCValidateRenderMeshInsideModifiedArea)
				})
			end
		end
	end
}