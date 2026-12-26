-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script.Parent.Parent.Parent
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local FetchEditablesModule = require(Parent.validationSystem.dataFetchModules.FetchEditables)
local FetchCurveAnimationsModule = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimations)
local FetchCurveAnimComputedFramesModule = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimComputedFrames)
local FetchContentIdsModule = require(Parent.validationSystem.dataFetchModules.FetchContentIds)
local FetchHSRAssetsModule = require(Parent.validationSystem.dataFetchModules.FetchHSRAssets)
local FetchCurveAnimBoneDataModule = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimBoneData)
local FetchFullBodyPartsMetricsModule = require(Parent.validationSystem.dataFetchModules.FetchFullBodyPartsMetrics)
local _ = require(Parent.util.Types)
local SharedDataMember = ValidationEnumsModule.SharedDataMember
local GetFFlagUGCValidationAllowFullVaasModule = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local GetFFlagUGCValidateHeadAboveTorsoModule = require(Parent.flags.getFFlagUGCValidateHeadAboveTorso)
local ResetPhysicsDataModule = require(Parent.util.resetPhysicsData)
local List = {
	SharedDataMember.renderMeshesData,
	SharedDataMember.innerCagesData,
	SharedDataMember.outerCagesData,
	SharedDataMember.meshTextures
}
local Module = { DATA_FETCH_FAILURE = {} }

function Module.storeDesiredData(DataFetchFailures, p1)
	-- upvalues: GetFFlagUGCValidationAllowFullVaasModule (copy), ValidationEnumsModule (copy), ResetPhysicsDataModule (copy), List (copy), FetchEditablesModule (copy), Module (copy), SharedDataMember (copy), FetchCurveAnimationsModule (copy), FetchCurveAnimComputedFramesModule (copy), FetchContentIdsModule (copy), FetchHSRAssetsModule (copy), FetchCurveAnimBoneDataModule (copy), GetFFlagUGCValidateHeadAboveTorsoModule (copy), FetchFullBodyPartsMetricsModule (copy)
	local RootInstance = DataFetchFailures.rootInstance
	local PreloadedEditableMeshes = DataFetchFailures.consumerConfig.preloadedEditableMeshes or {}
	local PreloadedEditableImages = DataFetchFailures.consumerConfig.preloadedEditableImages or {}
	
	if not GetFFlagUGCValidationAllowFullVaasModule() and DataFetchFailures.consumerConfig.consumerEnv ~= ValidationEnumsModule.ConsumerEnv.IEC then
		pcall(ResetPhysicsDataModule, { RootInstance }, {
			isServer = DataFetchFailures.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend,
			bypassFlags = {}
		})
	end
	local IsConsumerEnvMatch = DataFetchFailures.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.IEC
	
	for _, Value in List do
		if p1[Value] then
			local Success, Result = pcall(function()
				-- upvalues: FetchEditablesModule (upval), RootInstance (copy), Value (copy), IsConsumerEnvMatch (copy), PreloadedEditableMeshes (copy), PreloadedEditableImages (copy)
				return (FetchEditablesModule.getDatas(RootInstance, Value, IsConsumerEnvMatch, PreloadedEditableMeshes, PreloadedEditableImages))
			end)
			
			if Success and Result then
				DataFetchFailures[Value] = Result
			else
				DataFetchFailures[Value] = Module.DATA_FETCH_FAILURE
			end
		end
	end
	local v1 = nil
	
	if p1[SharedDataMember.curveAnimations] then
		local Data
		Data, v21 = FetchCurveAnimationsModule.getData(RootInstance, DataFetchFailures.consumerConfig)
		
		if not Data then
			Data = Module.DATA_FETCH_FAILURE
		end
		DataFetchFailures.curveAnimations = Data
	end
	if p1[SharedDataMember.curveAnimComputedFrames] then
		if DataFetchFailures.curveAnimations and DataFetchFailures.curveAnimations ~= Module.DATA_FETCH_FAILURE then
			DataFetchFailures.curveAnimComputedFrames = FetchCurveAnimComputedFramesModule.getData(DataFetchFailures.curveAnimations, v1) or Module.DATA_FETCH_FAILURE
		else
			DataFetchFailures.curveAnimComputedFrames = Module.DATA_FETCH_FAILURE
		end
	end
	if p1[SharedDataMember.contentIds] then
		DataFetchFailures.contentIds = FetchContentIdsModule.getData(DataFetchFailures)
	end
	if p1[SharedDataMember.hsrAssets] then
		DataFetchFailures.hsrAssets = FetchHSRAssetsModule.getData(RootInstance, DataFetchFailures.consumerConfig) or Module.DATA_FETCH_FAILURE
	end
	if p1[SharedDataMember.curveAnimBoneData] then
		DataFetchFailures[SharedDataMember.curveAnimBoneData] = FetchCurveAnimBoneDataModule.getData(DataFetchFailures[SharedDataMember.curveAnimations])
	end
	if GetFFlagUGCValidateHeadAboveTorsoModule() and p1[SharedDataMember.fullBodyPartsMetrics] then
		if DataFetchFailures.uploadCategory == ValidationEnumsModule.UploadCategory.FULL_BODY and DataFetchFailures.renderMeshesData and DataFetchFailures.renderMeshesData ~= Module.DATA_FETCH_FAILURE then
			local Success1, Result1 = pcall(FetchFullBodyPartsMetricsModule.getData, DataFetchFailures)
			
			if Success1 and Result1 then
				DataFetchFailures.fullBodyPartsMetrics = Result1
			else
				DataFetchFailures.fullBodyPartsMetrics = {}
			end
		else
			DataFetchFailures.fullBodyPartsMetrics = {}
		end
	end
end

return Module