-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local ReactModule = require(Parent.React)
local _ = require(Parent.DataHydration.AdCampaignEligibility)
local _ = require(Parent.DataHydration.AdCampaigns)
local _ = require(Parent.DataHydration.CampaignStats)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAgentAdCampaignToolCallStatusFallbackModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignToolCallStatusFallback)
local UseRefreshAdsDataModule = require(script.Parent.useRefreshAdsData)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagEnablePaidAdsModule = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local AsPromiseFunction = HttpClientModule.asPromise
local ClassifyAdCampaignFailureFunction = CreatorAgentChatModule.classifyAdCampaignFailure

return function(UniverseId, ConversationId, p1)
	-- upvalues: SendBuildExperienceEventModule (copy), ReactModule (copy), FFlagEnablePaidAdsModule (copy), FFlagBuildAdsFundedNotCreatedError (copy), UseRefreshAdsDataModule (copy), FFlagBuildAgentAdCampaignCardModule (copy), HttpService (copy), FFlagBuildAgentAdCampaignToolCallStatusFallbackModule (copy), AsPromiseFunction (copy), CreatorAgentChatModule (copy), ClassifyAdCampaignFailureFunction (copy)
	local p2 = p1 or {}
	local SendEvent = p2.sendEvent or SendBuildExperienceEventModule
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local v1 = nil
	local v2 = nil
	local UseRefResult1 = nil
	local UseRefResult2 = nil
	
	if FFlagEnablePaidAdsModule then
		v1, v23 = ReactModule.useState(nil)
		UseRefResult1 = ReactModule.useRef(nil)
		UseRefResult2 = ReactModule.useRef(false)
	end
	local v3 = nil
	local v4 = nil
	
	if FFlagBuildAdsFundedNotCreatedError then
		v3, v27 = ReactModule.useState(nil)
	end
	local Callback1 = v2
	local Callback = v4
	local UseRefResult3 = UseRefResult1
	local UseRefResult4 = UseRefResult2
	local UseRefResult5 = ReactModule.useRef(false)
	local UseRefResult6 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult6 (copy)
		UseRefResult6.current = true
		
		return function()
			-- upvalues: UseRefResult6 (upval)
			UseRefResult6.current = false
		end
	end, {})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), FFlagEnablePaidAdsModule (upval), Callback1 (copy), FFlagBuildAdsFundedNotCreatedError (upval), Callback (copy)
		UseStateResult2_1(false)
		
		if FFlagEnablePaidAdsModule then
			Callback1(nil)
		end
		if FFlagBuildAdsFundedNotCreatedError then
			Callback(nil)
		end
	end, {})
	local UseResult1 = if FFlagBuildAdsFundedNotCreatedError then ReactModule.useCallback(function()
		-- upvalues: UseStateResult1 (copy), v1 (ref), UseResult (copy)
		if not UseStateResult1 or v1 ~= "funded_not_created" then
			UseResult()
		end
	end, { UseStateResult1, v1, UseResult }) else UseResult
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), FFlagEnablePaidAdsModule (upval), UseRefResult3 (copy), UseRefResult4 (copy), UseResult (copy)
		UseRefResult.current = nil
		
		if FFlagEnablePaidAdsModule then
			UseRefResult3.current = nil
			UseRefResult4.current = false
		end
		UseResult()
	end, { UniverseId, UseResult })
	local UseRefreshAdsDataModuleResult = UseRefreshAdsDataModule(UniverseId, {
		includeEligibility = true,
		adCampaignsStore = p2.adCampaignsStore,
		campaignStatsStore = p2.campaignStatsStore,
		adCampaignEligibilityStore = p2.adCampaignEligibilityStore
	})
	
	return {
		createCampaign = ReactModule.useCallback(function(Current, p3, ToolCallId, p4)
			-- upvalues: UniverseId (copy), UseRefResult5 (copy), FFlagEnablePaidAdsModule (upval), FFlagBuildAgentAdCampaignCardModule (upval), UseRefResult (copy), UseRefResult3 (copy), UseRefResult4 (copy), p2 (copy), HttpService (upval), FFlagBuildAdsFundedNotCreatedError (upval), Callback (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), FFlagBuildAgentAdCampaignToolCallStatusFallbackModule (upval), AsPromiseFunction (upval), CreatorAgentChatModule (upval), SendEvent (copy), ConversationId (copy), UseRefreshAdsDataModuleResult (copy), UseRefResult6 (copy), ClassifyAdCampaignFailureFunction (upval), Callback1 (copy)
			if UniverseId == nil or UniverseId == 0 or UseRefResult5.current then return end
			if FFlagEnablePaidAdsModule and Current == nil then return end
			if FFlagBuildAgentAdCampaignCardModule and p4 ~= nil then
				UseRefResult.current = p4.idempotencyKey
				UseRefResult3.current = Current
			end
			local Current1 = if FFlagEnablePaidAdsModule then UseRefResult3.current else nil
			local IsNotPaymentTypeMatch: boolean = Current1 ~= nil and (Current1.paymentType ~= Current.paymentType or Current1.campaignOption ~= Current.campaignOption)
			local Current2 = FFlagEnablePaidAdsModule and UseRefResult4.current
			
			if IsNotPaymentTypeMatch and not Current2 then
				UseRefResult.current = nil
			end
			if UseRefResult.current == nil then
				local GenerateIdempotencyKeyFunction = p2.generateIdempotencyKey
				UseRefResult.current = if GenerateIdempotencyKeyFunction == nil then HttpService:GenerateGUID(false) else GenerateIdempotencyKeyFunction()
			end
			if FFlagEnablePaidAdsModule then
				UseRefResult3.current = Current
			end
			if FFlagBuildAdsFundedNotCreatedError then
				Callback(Current)
			end
			UseRefResult5.current = true
			UseStateResult2(true)
			UseStateResult2_1(false)
			local Data = {
				universeId = UniverseId,
				idempotencyKey = UseRefResult.current
			}
			
			if FFlagEnablePaidAdsModule and Current ~= nil then
				Data.selectedOption = Current
			end
			if FFlagBuildAgentAdCampaignToolCallStatusFallbackModule and ToolCallId ~= nil and ToolCallId ~= "" then
				Data.toolCallId = ToolCallId
			end
			local CreateCampaignAsync = p2.createCampaignAsync or function(p5)
				-- upvalues: AsPromiseFunction (upval), CreatorAgentChatModule (upval)
				return AsPromiseFunction(CreatorAgentChatModule.getCreatorAgentChatStore(false).adCampaignCreate(p5))
			end
			local IdempotencyKey = Data.idempotencyKey
			local Copy = if FFlagBuildAgentAdCampaignCardModule and Data.selectedOption ~= nil then table.clone(Data.selectedOption) else nil
			CreateCampaignAsync(Data):andThen(function(Result)
				-- upvalues: SendEvent (upval), UniverseId (upval), ConversationId (upval), UseRefResult (upval), FFlagEnablePaidAdsModule (upval), UseRefResult3 (upval), UseRefResult4 (upval), UseRefreshAdsDataModuleResult (upval), UseRefResult5 (upval), UseRefResult6 (upval), UseStateResult2 (upval), FFlagBuildAdsFundedNotCreatedError (upval), Callback (upval), FFlagBuildAgentAdCampaignCardModule (upval), p3 (copy), IdempotencyKey (copy), Copy (copy)
				SendEvent("AD_CAMPAIGN_CREATE_SUCCESS", { universeId = UniverseId, conversationId = ConversationId }, { campaignId = Result.campaignId })
				UseRefResult.current = nil
				
				if FFlagEnablePaidAdsModule then
					UseRefResult3.current = nil
					UseRefResult4.current = false
				end
				UseRefreshAdsDataModuleResult()
				UseRefResult5.current = false
				
				if UseRefResult6.current then
					UseStateResult2(false)
					
					if FFlagBuildAdsFundedNotCreatedError then
						Callback(nil)
					end
				end
				if FFlagBuildAgentAdCampaignCardModule and p3 ~= nil then
					pcall(p3, Result.campaignId, IdempotencyKey, Copy)
				end
			end):catch(function(Err)
				-- upvalues: SendEvent (upval), UniverseId (upval), ConversationId (upval), UseRefResult5 (upval), FFlagEnablePaidAdsModule (upval), ClassifyAdCampaignFailureFunction (upval), UseRefResult4 (upval), FFlagBuildAdsFundedNotCreatedError (upval), UseRefResult6 (upval), UseStateResult2_1 (upval), Callback1 (upval), Callback (upval), UseStateResult2 (upval), FFlagBuildAgentAdCampaignCardModule (upval), p4 (copy)
				SendEvent("AD_CAMPAIGN_CREATE_FAILURE", { universeId = UniverseId, conversationId = ConversationId }, { error = tostring(Err) })
				UseRefResult5.current = false
				local Kind = if FFlagEnablePaidAdsModule then ClassifyAdCampaignFailureFunction(Err).kind else nil
				
				if FFlagEnablePaidAdsModule and Kind == "unknown" then
					UseRefResult4.current = true
				end
				if FFlagBuildAdsFundedNotCreatedError and Kind == "funded_not_created" then
					UseRefResult4.current = true
				end
				if UseRefResult6.current then
					UseStateResult2_1(true)
					
					if FFlagEnablePaidAdsModule then
						Callback1(Kind)
					end
					if FFlagBuildAdsFundedNotCreatedError and Kind ~= "funded_not_created" then
						Callback(nil)
					end
					UseStateResult2(false)
				end
				if FFlagBuildAgentAdCampaignCardModule and p4 ~= nil then
					pcall(p4.onFailed, Kind)
				end
			end)
		end, {
			UniverseId, ConversationId, UseRefreshAdsDataModuleResult, SendEvent,
			p2.createCampaignAsync, p2.generateIdempotencyKey
		}),
		clearCreateError = UseResult,
		dismissCreateError = UseResult1,
		refresh = UseRefreshAdsDataModuleResult,
		isCreatePending = UseStateResult,
		hasCreateError = UseStateResult1,
		createErrorKind = if FFlagEnablePaidAdsModule then v1 else nil,
		attemptedOption = if FFlagBuildAdsFundedNotCreatedError then v3 else nil
	}
end