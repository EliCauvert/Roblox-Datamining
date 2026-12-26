-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local ReadAQSummaryNumberModule = require(Parent.util.readAQSummaryNumber)
local GetFFlagUGCValidateAQDynamicHeadMLHybridModule = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybrid)
local GetFFlagUGCValidateAQDynamicHeadMLHybridShadowModule = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridShadow)
local GetFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessagesModule = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessages)
local GetFFlagUGCValidateAQDynamicHeadMLHybridWarningsModule = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridWarnings)
local GetFIntUGCValidationDynamicHeadMLEyesMinScorePerMillionModule = require(Parent.flags.getFIntUGCValidationDynamicHeadMLEyesMinScorePerMillion)
local GetFIntUGCValidationDynamicHeadMLMouthMinScorePerMillionModule = require(Parent.flags.getFIntUGCValidationDynamicHeadMLMouthMinScorePerMillion)
local GetFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillionModule = require(Parent.flags.getFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillion)
local GetFIntUGCValidationDynamicHeadMinimumQualityPercentModule = require(Parent.flags.getFIntUGCValidationDynamicHeadMinimumQualityPercent)
local Step2aInfo = {
	step2a_left_eye_landmark_valid = ErrorSourceStringsModule.Keys.DynamicHeadCageMisalignedLeftEye,
	step2a_right_eye_landmark_valid = ErrorSourceStringsModule.Keys.DynamicHeadCageMisalignedRightEye,
	step2a_mouth_landmark_valid = ErrorSourceStringsModule.Keys.DynamicHeadCageMisalignedMouth
}
local Step2bDeformationInfo = {
	step2b_deformation_left_eye_close = ErrorSourceStringsModule.Keys.DynamicHeadLeftEyeNotClose,
	step2b_deformation_right_eye_close = ErrorSourceStringsModule.Keys.DynamicHeadRightEyeNotClose,
	step2b_deformation_mouth_open = ErrorSourceStringsModule.Keys.DynamicHeadMouthNotOpen,
	step2b_deformation_happy = ErrorSourceStringsModule.Keys.DynamicHeadHappyNotShown,
	step2b_deformation_sad = ErrorSourceStringsModule.Keys.DynamicHeadSadNotShown
}
local Step2bDeformationInfo1 = {
	step2b_deformation_left_eye_close = ErrorSourceStringsModule.Keys.FacsDeformation_LeftEyeNotClose,
	step2b_deformation_right_eye_close = ErrorSourceStringsModule.Keys.FacsDeformation_RightEyeNotClose,
	step2b_deformation_mouth_open = ErrorSourceStringsModule.Keys.FacsDeformation_MouthNotOpen,
	step2b_deformation_happy = ErrorSourceStringsModule.Keys.FacsDeformation_HappyNotShown,
	step2b_deformation_sad = ErrorSourceStringsModule.Keys.FacsDeformation_SadNotShown
}

local function requireStageCompleted(p1, p2)
	local v1 = p1[`{p2}_status`]
	
	if v1 ~= "completed" then
		error(`Measure_Dynamic_Head_ML_Hybrid: {p2} is {tostring(v1)}, expected completed. ` .. "A threshold here may be looser than the asset-quality cutoff.")
	end
end

local function meetsPerMillionCutoff(Step1HasEyesScore, p1: number): boolean --[[ Line: 89 | Recovered 3 calls inlined by the compiler ]]
	return p1 / 1000000 <= Step1HasEyesScore
end

local function warnExpressionQuality(p1, Step2bDeformationInfo)
	-- upvalues: ErrorSourceStringsModule (copy)
	if Step2bDeformationInfo.step2b_status == "completed" and Step2bDeformationInfo.score ~= nil and tonumber(Step2bDeformationInfo.score) ~= 100 then
		local function formatMetric(p2): string
			-- upvalues: Step2bDeformationInfo (copy)
			return string.format("%.2f", tonumber(Step2bDeformationInfo[p2]) or 0)
		end
		
		p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_DynamicHead, {
			left_eye_close = string.format("%.2f", tonumber(Step2bDeformationInfo.step2b_deformation_left_eye_close) or 0),
			right_eye_close = string.format("%.2f", tonumber(Step2bDeformationInfo.step2b_deformation_right_eye_close) or 0),
			mouth_open = string.format("%.2f", tonumber(Step2bDeformationInfo.step2b_deformation_mouth_open) or 0),
			is_happy = string.format("%.2f", tonumber(Step2bDeformationInfo.step2b_deformation_happy) or 0),
			is_sad = string.format("%.2f", tonumber(Step2bDeformationInfo.step2b_deformation_sad) or 0)
		})
	end
end

local List = {
	function(p1, p2): boolean
		-- upvalues: ReadAQSummaryNumberModule (copy), GetFIntUGCValidationDynamicHeadMLEyesMinScorePerMillionModule (copy), ErrorSourceStringsModule (copy), GetFIntUGCValidationDynamicHeadMLMouthMinScorePerMillionModule (copy), meetsPerMillionCutoff (copy)
		local Step1Status = p2.step1_status
		
		if Step1Status ~= "completed" then
			error(`Measure_Dynamic_Head_ML_Hybrid: step1 is {tostring(Step1Status)}, expected completed. ` .. "A threshold here may be looser than the asset-quality cutoff.")
		end
		local Flag = true
		
		if not meetsPerMillionCutoff(ReadAQSummaryNumberModule(p2, "step1_has_eyes_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1), GetFIntUGCValidationDynamicHeadMLEyesMinScorePerMillionModule()) then
			p1:fail(ErrorSourceStringsModule.Keys.FacialFeaturePresence_EyesMissing)
			Flag = false
		end
		if not meetsPerMillionCutoff(ReadAQSummaryNumberModule(p2, "step1_has_mouth_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1), GetFIntUGCValidationDynamicHeadMLMouthMinScorePerMillionModule()) then
			p1:fail(ErrorSourceStringsModule.Keys.FacialFeaturePresence_MouthMissing)
			Flag = false
		end
		return Flag
	end,
	function(p1, p2): boolean
		-- upvalues: Step2aInfo (copy)
		local Step2aStatus = p2.step2a_status
		
		if Step2aStatus ~= "completed" then
			error(`Measure_Dynamic_Head_ML_Hybrid: step2a is {tostring(Step2aStatus)}, expected completed. ` .. "A threshold here may be looser than the asset-quality cutoff.")
		end
		local Flag = true
		
		for i, Value in Step2aInfo do
			local v1 = p2[i]
			
			if v1 == "0" then
				p1:fail(Value)
				Flag = false
			elseif v1 ~= "1" then
				error(`Measure_Dynamic_Head_ML_Hybrid: {i} is not "1" or "0": {tostring(v1)}`)
			end
		end
		return Flag
	end,
	function(p3, p4): boolean
		-- upvalues: GetFIntUGCValidationDynamicHeadMinimumQualityPercentModule (copy), GetFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessagesModule (copy), Step2bDeformationInfo1 (copy), Step2bDeformationInfo (copy), ReadAQSummaryNumberModule (copy)
		local Step2bStatus = p4.step2b_status
		
		if Step2bStatus ~= "completed" then
			error(`Measure_Dynamic_Head_ML_Hybrid: step2b is {tostring(Step2bStatus)}, expected completed. ` .. "A threshold here may be looser than the asset-quality cutoff.")
		end
		local Flag = true
		local FIntUGCValidationDynamicHeadMinimumQualityPercentModuleRatio = GetFIntUGCValidationDynamicHeadMinimumQualityPercentModule() / 100
		
		for i, Value in if GetFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessagesModule() then Step2bDeformationInfo1 else Step2bDeformationInfo do
			if ReadAQSummaryNumberModule(p4, i, "Measure_Dynamic_Head_ML_Hybrid") <= FIntUGCValidationDynamicHeadMinimumQualityPercentModuleRatio then
				p3:fail(Value)
				Flag = false
			end
		end
		return Flag
	end,
	function(p5, p6): boolean
		-- upvalues: ReadAQSummaryNumberModule (copy), GetFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillionModule (copy), ErrorSourceStringsModule (copy), meetsPerMillionCutoff (copy)
		local Step3Status = p6.step3_status
		
		if Step3Status ~= "completed" then
			error(`Measure_Dynamic_Head_ML_Hybrid: step3 is {tostring(Step3Status)}, expected completed. ` .. "A threshold here may be looser than the asset-quality cutoff.")
		end
		if meetsPerMillionCutoff(ReadAQSummaryNumberModule(p6, "step3_animation_pass_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1), GetFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillionModule()) then
			return true
		else
			p5:fail(ErrorSourceStringsModule.Keys.RenderedAnimation_RequiredExpressionsMissing)
			
			return false
		end
	end
}

return {
	categories = { ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD },
	fflag = GetFFlagUGCValidateAQDynamicHeadMLHybridModule,
	shadowFlag = GetFFlagUGCValidateAQDynamicHeadMLHybridShadowModule,
	knownAqsUserErrors = {
		MISSING_CAGE_INFO = ErrorSourceStringsModule.Keys.DynamicHeadMISSINGCAGE,
		NO_FACS = ErrorSourceStringsModule.Keys.DynamicHeadNOFACS
	},
	run = function(p5, p6)
		-- upvalues: List (copy), GetFFlagUGCValidateAQDynamicHeadMLHybridWarningsModule (copy), warnExpressionQuality (copy)
		local MeasureDynamicHeadMlHybrid = p6.aqsSummaryData.Measure_Dynamic_Head_ML_Hybrid
		
		if MeasureDynamicHeadMlHybrid == nil then
			error("Measure_Dynamic_Head_ML_Hybrid: missing AQS summary data")
		end
		local Count = 0
		
		for i, Value in MeasureDynamicHeadMlHybrid do
			if i ~= "measurement_score" then
				Count += 1
				
				for _, Value1 in List do
					if not Value1(p5, Value) then break end
				end
				if GetFFlagUGCValidateAQDynamicHeadMLHybridWarningsModule() then
					warnExpressionQuality(p5, Value)
				end
			end
		end
		if Count == 0 then
			error("Measure_Dynamic_Head_ML_Hybrid: AQS summary has no head mesh")
		end
	end
}