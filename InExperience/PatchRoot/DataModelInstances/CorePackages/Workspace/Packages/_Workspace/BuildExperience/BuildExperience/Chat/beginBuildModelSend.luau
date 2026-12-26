-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs
local _ = require(Parent.DataHydration.CreatorCredit)
local _ = require(BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore)
local ChatConstantsModule = require(script.Parent.chatConstants)
local FFlagBuildExperiencePaywallBlockTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)

local function withModelTier(BlockDetails, Tier)
	return {
		modelTier = if BlockDetails == nil or BlockDetails.modelTier == nil then Tier else BlockDetails.modelTier,
		requiredRobux = if BlockDetails == nil then nil else BlockDetails.requiredRobux,
		availableRobux = if BlockDetails == nil then nil else BlockDetails.availableRobux
	}
end

local function isAvailable(p1, Id): boolean
	if p1 == nil then
		return Id == "default"
	end
	for _, Value in p1.available do
		if Value.id == Id then
			return true
		end
	end
	return false
end

local function awaitRefreshedQuota(p2, Tier, IsCurrent)
	-- upvalues: ChatConstantsModule (copy)
	local GetTierQuotaSummarySignalsFunction = p2.getTierQuotaSummarySignals
	local RefreshTierQuotaSummaryFunction = p2.refreshTierQuotaSummary
	
	if GetTierQuotaSummarySignalsFunction == nil or RefreshTierQuotaSummaryFunction == nil then
		return nil
	end
	local DataResult = GetTierQuotaSummarySignalsFunction("PRODUCT_BUILD", Tier).data(false)
	local ProductBuild = RefreshTierQuotaSummaryFunction("PRODUCT_BUILD", Tier)
	local NewClockTime = os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS
	local DataResult1 = nil
	while IsCurrent() and os.clock() < NewClockTime do
		local StatusResult = ProductBuild.status(false)
		
		if StatusResult == "Failed" then
			return nil
		end
		DataResult1 = ProductBuild.data(false)
		
		if StatusResult == "Ready" and DataResult1 ~= nil and DataResult1 ~= DataResult then
			return DataResult1
		end
		task.wait()
	end
	return nil
end

return function(p3, p4, p5, p6)
	-- upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (copy), CreatorAgentChatModule (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), awaitRefreshedQuota (copy), withModelTier (copy)
	if p3 == nil then
		return nil
	end
	local AcquireLockResult = p3.acquireLock()
	
	if AcquireLockResult == nil then
		return nil
	else
		local IsSelected = p6 ~= nil and p6.isSelected
		local Advanced: string = if FFlagBuildExperienceAdvancedPreviewSpecs and p6 ~= nil and p6.previewSpecName == "build-on-mobile-advanced" then "advanced" else "default"
		local CaptureSendConfigurationResult = CreatorAgentChatModule.captureSendConfiguration(if IsSelected then Advanced else assert(p3.getSelection(false)).intendedTier, p5)
		local Flag = false
		local Flag1 = false
		local v1 = nil
		local CasSessionId = nil
		
		local function isCurrent(): boolean --[[ Line: 115 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), p3 (copy), v1 (ref), CasSessionId (ref)
			return not Flag and (p3.getSelection(false) ~= nil and (v1 == nil or v1.getCasSessionId() == CasSessionId))
		end
		
		return {
			prepare = function(p7)
				-- upvalues: Flag1 (ref), Flag (ref), p3 (copy), v1 (ref), CasSessionId (ref), CaptureSendConfigurationResult (copy), AcquireLockResult (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (upval), IsSelected (copy), awaitRefreshedQuota (upval), p4 (copy), isCurrent (copy), CreatorAgentChatModule (upval), withModelTier (upval)
				assert(not Flag1, "A model send attempt can only prepare once")
				Flag1 = true
				
				if Flag or (p3.getSelection(false) == nil or v1 ~= nil and v1.getCasSessionId() ~= CasSessionId) then
					return nil, nil
				end
				local NoCasSessionId = p7.getCasSessionId() == nil
				
				if NoCasSessionId then
					p3.restoreTier(CaptureSendConfigurationResult.tier)
				end
				local PrepareSessionResult, PrepareSessionResult2 = p7.prepareSession({
					sendConfiguration = CaptureSendConfigurationResult,
					isCancelled = function(): boolean
						-- upvalues: Flag (upval), p3 (upval), v1 (upval), CasSessionId (upval), isCurrent (upval)
						return not isCurrent()
					end
				})
				
				if Flag or (p3.getSelection(false) == nil or v1 ~= nil and v1.getCasSessionId() ~= CasSessionId) then
					return nil, nil
				end
				if PrepareSessionResult == nil and PrepareSessionResult2 == nil then
					if not Flag then
						Flag = true
						p3.releaseLock(AcquireLockResult)
					end
					return nil, nil
				else
					if PrepareSessionResult == nil or p7.getCasSessionId() ~= PrepareSessionResult then
						return nil, {
							kind = "setup",
							errorCode = if PrepareSessionResult2 == nil then nil else PrepareSessionResult2.errorCode,
							reason = if PrepareSessionResult2 == nil then nil else PrepareSessionResult2.fundingReason,
							setupError = PrepareSessionResult2,
							blockDetails = if FFlagBuildExperiencePaywallBlockTelemetryModule and PrepareSessionResult2 ~= nil and PrepareSessionResult2.fundingReason ~= nil and PrepareSessionResult2.fundingDetails == nil then {
								requiredRobux = nil,
								availableRobux = nil,
								modelTier = CaptureSendConfigurationResult.tier
							} else nil
						}
					end
					v1 = p7
					CasSessionId = PrepareSessionResult
					local Models = p7.getModels(false)
					
					if not NoCasSessionId and Models ~= nil then
						p3.restoreTier(Models.current)
					end
					local Tier = if NoCasSessionId or IsSelected == true then CaptureSendConfigurationResult.tier else assert(p3.getSelection(false)).intendedTier
					p3.restoreTier(Tier)
					local IsDefault = nil
					
					if Models == nil then
						IsDefault = Tier == "default"
					else
						IsDefault = false
						
						for _, Value in Models.available do
							if Value.id == Tier then
								IsDefault = true
								break
							end
						end
					end
					if not IsDefault then
						return nil, { kind = "unavailable" }
					end
					local Frozen = table.freeze({
						tier = Tier,
						experiment = CaptureSendConfigurationResult.experiment,
						sessionId = PrepareSessionResult,
						universeId = p7.universeId,
						placeId = p7.placeId
					})
					local AwaitRefreshedQuotaResult = awaitRefreshedQuota(p4, Frozen.tier, isCurrent)
					
					if Flag or (p3.getSelection(false) == nil or v1 ~= nil and v1.getCasSessionId() ~= CasSessionId) then
						return nil, nil
					end
					if AwaitRefreshedQuotaResult == nil or AwaitRefreshedQuotaResult.allowed == nil then
						return nil, { kind = "quota" }
					end
					if not AwaitRefreshedQuotaResult.allowed then
						return nil, {
							kind = "denied",
							errorCode = CreatorAgentChatModule.ErrorCodes.OutOfCredits,
							reason = AwaitRefreshedQuotaResult.reason,
							blockDetails = if FFlagBuildExperiencePaywallBlockTelemetryModule then withModelTier(AwaitRefreshedQuotaResult.blockDetails, Frozen.tier) else nil
						}
					end
					local Models1 = p7.getModels(false)
					local Tier1 = Frozen.tier
					local IsDefault1 = nil
					
					if Models1 == nil then
						IsDefault1 = Tier1 == "default"
					else
						IsDefault1 = false
						
						for _, Value1 in Models1.available do
							if Value1.id == Tier1 then
								IsDefault1 = true
								break
							end
						end
					end
					if IsDefault1 then
						return Frozen, nil
					else
						return nil, { kind = "unavailable" }
					end
				end
			end,
			isCurrent = isCurrent,
			release = function()
				-- upvalues: Flag (ref), p3 (copy), AcquireLockResult (copy)
				if not Flag then
					Flag = true
					p3.releaseLock(AcquireLockResult)
				end
			end,
			unlockSelection = function()
				-- upvalues: p3 (copy), AcquireLockResult (copy)
				p3.releaseLock(AcquireLockResult)
			end
		}
	end
end