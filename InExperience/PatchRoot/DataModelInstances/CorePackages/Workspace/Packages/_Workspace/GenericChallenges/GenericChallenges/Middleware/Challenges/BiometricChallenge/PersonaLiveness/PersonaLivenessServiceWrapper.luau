-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local PromiseModule = require(script:FindFirstAncestor("GenericChallenges").Parent.Promise)
local FacialAgeEstimationServiceAvailableEngineFeature = game:GetEngineFeature("FacialAgeEstimationServiceAvailable")
local FacialAgeEstimationService = if FacialAgeEstimationServiceAvailableEngineFeature then game:GetService("FacialAgeEstimationService") else nil

return {
	isAvailable = function()
		-- upvalues: FacialAgeEstimationServiceAvailableEngineFeature (copy), FacialAgeEstimationService (copy)
		return FacialAgeEstimationServiceAvailableEngineFeature and FacialAgeEstimationService:IsAvailable()
	end,
	startFlow = function(InquiryId, SessionToken)
		-- upvalues: PromiseModule (copy), FacialAgeEstimationService (copy)
		return PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
			-- upvalues: FacialAgeEstimationService (upval), InquiryId (copy), SessionToken (copy)
			local Success, Result = pcall(function()
				-- upvalues: FacialAgeEstimationService (upval), InquiryId (upval), SessionToken (upval)
				return FacialAgeEstimationService:InquiryAsync({ inquiryId = InquiryId, sessionToken = SessionToken })
			end)
			
			if not Success then
				Callback(Result)
				
				return
			end
			local ResultType = Result.resultType
			
			if ResultType == Enum.FacialAgeEstimationResultType.Complete then
				Callback1(InquiryId)
				
				return
			end
			if ResultType == Enum.FacialAgeEstimationResultType.Cancel then
				Callback({ resultType = ResultType })
				
				return
			end
			if ResultType == Enum.FacialAgeEstimationResultType.Error then
				Callback({ resultType = ResultType })
			end
		end)
	end
}