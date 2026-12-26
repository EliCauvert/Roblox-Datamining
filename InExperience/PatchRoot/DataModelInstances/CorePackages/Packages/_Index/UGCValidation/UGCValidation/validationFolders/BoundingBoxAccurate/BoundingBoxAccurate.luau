-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local BodyAssetMasksRendererModule = require(Parent.util.bodyAssetMasksRenderer)
local AccurateBoundingBoxRasterUtilModule = require(Parent.util.AccurateBoundingBoxRasterUtil)

local function getAssetTypeFromUploadEnum(p1) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	return if p1.uploadEnum and p1.uploadEnum.assetType then p1.uploadEnum.assetType else nil
end

local function buildEditableMeshesFromSharedData(p1)
	local T = {}
	
	for ChildName, Value in p1.renderMeshesData do
		local Child = p1.rootInstance:FindFirstChild(ChildName, true)
		
		if not Child and p1.rootInstance.Name == ChildName then
			Child = p1.rootInstance
		end
		if Child and Value.editable then
			T[Child] = { MeshId = { created = false, instance = Value.editable } }
		end
	end
	return T
end

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.renderMeshesData
	},
	expectedFailures = {},
	run = function(p2, p3)
		-- upvalues: buildEditableMeshesFromSharedData (copy), ValidationEnumsModule (copy), AccurateBoundingBoxRasterUtilModule (copy), BodyAssetMasksRendererModule (copy), ErrorSourceStringsModule (copy), getAssetTypeFromUploadEnum (copy)
		local AssetTypeFromUploadEnum = getAssetTypeFromUploadEnum(p3)
		
		if not AssetTypeFromUploadEnum then return end
		local RootInstance = p3.rootInstance
		local Data = {
			shouldYield = false,
			assetTypeEnum = AssetTypeFromUploadEnum,
			isServer = p3.consumerConfig.validationEnv == ValidationEnumsModule.ValidationEnv.Backend,
			editableMeshes = buildEditableMeshesFromSharedData(p3)
		}
		local NewBodyAssetMasksRenderer, NewBodyAssetMasksRenderer2 = BodyAssetMasksRendererModule.new(RootInstance, AccurateBoundingBoxRasterUtilModule.getBoundsViewsForAssetType(AssetTypeFromUploadEnum), Data)
		
		if NewBodyAssetMasksRenderer then
			local ValidateResult, ValidateResult2 = AccurateBoundingBoxRasterUtilModule.validate(RootInstance, NewBodyAssetMasksRenderer2, Data)
			
			if not ValidateResult and ValidateResult2 then
				for _, Reason1 in ValidateResult2 do
					p2:fail(ErrorSourceStringsModule.Keys.BoundingBox_ValidationFailed, { reason = Reason1 })
				end
			end
		else
			if NewBodyAssetMasksRenderer2 then
				for _, Reason in NewBodyAssetMasksRenderer2 do
					p2:fail(ErrorSourceStringsModule.Keys.BoundingBox_ValidationFailed, { reason = Reason })
				end
			end
		end
	end
}