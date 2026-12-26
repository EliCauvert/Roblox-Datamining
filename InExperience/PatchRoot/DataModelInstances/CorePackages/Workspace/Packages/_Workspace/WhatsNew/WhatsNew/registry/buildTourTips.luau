-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.2ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local ConstantsModule = require(WhatsNew.Constants)
local FFlagWhatsNewCompleteOnOpenActionModule = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)
local _ = require(WhatsNew.Types)
local DeriveResolvedFieldsModule = require(script.Parent.DeriveResolvedFields)

local function appendWarning(List, TourTipsTruncated, ScreenScopeId) --[[ Line: 34 | Recovered 4 calls inlined by the compiler ]]
	if List ~= nil then
		table.insert(List, `{TourTipsTruncated}:{ScreenScopeId}`)
	end
end

local function createBuildContext(BuildContext, Deps, ScreenScopeId, TourType, Warnings)
	return {
		document = BuildContext,
		deps = Deps,
		screenScopeId = ScreenScopeId,
		tourType = TourType,
		warnings = Warnings,
		constants = BuildContext.constants,
		scopeTours = BuildContext.scopeTours
	}
end

local function filterEntriesInSubtree(List, BuildContext)
	-- upvalues: DeriveResolvedFieldsModule (copy)
	local List1 = {}
	
	for _, Value in List do
		if DeriveResolvedFieldsModule.isEntryInScopeSubtree(Value, BuildContext.screenScopeId, BuildContext.scopeTours) then
			table.insert(List1, Value)
		end
	end
	return List1
end

local function groupEntriesByScopeId(List1)
	local T = {}
	
	for _, Value in List1 do
		local List = T[Value.scopeId]
		
		if List == nil then
			List = {}
			T[Value.scopeId] = List
		end
		table.insert(List, Value)
	end
	return T
end

local function collectRelevantScopeIds(ScreenScopeId, List, ScopeTours)
	local Map = { [ScreenScopeId] = true }
	
	local function addAncestorChain(ParentScopeId)
		-- upvalues: Map (copy), ScreenScopeId (copy), ScopeTours (copy)
		local ParentScopeId1 = ParentScopeId
		while ParentScopeId1 ~= nil and not Map[ParentScopeId1] do
			Map[ParentScopeId1] = true
			
			if ParentScopeId1 == ScreenScopeId then break end
			local ScopeTour = ScopeTours[ParentScopeId1]
			ParentScopeId1 = if ScopeTour then ScopeTour.parentScopeId else nil
		end
	end
	
	for i in List do
		addAncestorChain(i)
	end
	local List1 = {}
	
	for i1 in Map do
		table.insert(List1, i1)
	end
	return List1
end

local function buildEmptyScopeTree(Ids, ScopeTours)
	local T = {}
	
	for _, Id in Ids do
		local ScopeTour = ScopeTours[Id]
		T[Id] = {
			id = Id,
			parentScopeId = if ScopeTour then ScopeTour.parentScopeId else nil,
			tourTips = {}
		}
	end
	return T
end

local function tryConsumeSteps(p1, p2): boolean --[[ Line: 135 | Recovered 3 calls inlined by the compiler ]]
	if p1.globalRemaining < p2 then
		return false
	else
		p1.globalRemaining -= p2
		
		return true
	end
end

local function markTruncated(p1, List, p2)
	-- upvalues: ConstantsModule (copy)
	if p1.truncated then return end
	p1.truncated = true
	local TourTipsTruncated = ConstantsModule.WarningCodes.TOUR_TIPS_TRUNCATED
	
	if List ~= nil then
		table.insert(List, `{TourTipsTruncated}:{p2}`)
	end
end

local function getScopePathFromScreen(ParentScopeId, ScreenScopeId, ScopeTours)
	local ParentScopeIds = {}
	local ParentScopeId1 = ParentScopeId
	while ParentScopeId1 ~= nil do
		table.insert(ParentScopeIds, 1, ParentScopeId1)
		
		if ParentScopeId1 == ScreenScopeId then break end
		local ScopeTour = ScopeTours[ParentScopeId1]
		ParentScopeId1 = if ScopeTour then ScopeTour.parentScopeId else nil
	end
	return ParentScopeIds
end

local function entryToTourTip(NestedGatewayTip, NestedGatewayTip1)
	-- upvalues: FFlagWhatsNewCompleteOnOpenActionModule (copy)
	return {
		stepCount = 1,
		id = NestedGatewayTip.id,
		scopeId = NestedGatewayTip.scopeId,
		title = NestedGatewayTip.title,
		text = NestedGatewayTip.text,
		icon = NestedGatewayTip.icon,
		enabled = NestedGatewayTip.enabled,
		publishedTime = NestedGatewayTip.publishedTime,
		disabledTime = NestedGatewayTip.disabledTime,
		expired = NestedGatewayTip.expired,
		seen = NestedGatewayTip.seen,
		optOutCount = NestedGatewayTip.optOutCount,
		adopted = NestedGatewayTip.adopted,
		toShow = NestedGatewayTip.toShow,
		anchorId = NestedGatewayTip1.anchorId,
		completeOnOpenActionKey = if FFlagWhatsNewCompleteOnOpenActionModule then NestedGatewayTip1.completeOnOpenActionKey else nil,
		side = NestedGatewayTip1.side,
		align = NestedGatewayTip1.align
	}
end

local function buildNestedGatewayTip(NestedGatewayTip, Scope, NestedGatewayTip1)
	return {
		icon = nil,
		enabled = true,
		publishedTime = nil,
		disabledTime = nil,
		expired = false,
		seen = nil,
		optOutCount = 0,
		adopted = false,
		toShow = true,
		stepCount = 1,
		id = `gateway:{NestedGatewayTip.id}`,
		scopeId = NestedGatewayTip.parentScopeId or NestedGatewayTip.id,
		title = NestedGatewayTip1.title,
		text = NestedGatewayTip1.text,
		anchorId = NestedGatewayTip.anchorId or "",
		side = NestedGatewayTip.side,
		align = NestedGatewayTip.align,
		gateway = {
			openActionKey = NestedGatewayTip.openActionKey or "",
			closeActionKey = NestedGatewayTip.closeActionKey or "",
			scope = Scope
		}
	}
end

local function addPlainTipToScope(p1, p2, p3, _, p4, BuildContext): boolean
	-- upvalues: ConstantsModule (copy), appendWarning (copy), tryConsumeSteps (copy)
	local TryConsumeStepsResult: boolean = tryConsumeSteps(p4, 1)
	if TryConsumeStepsResult then
		table.insert(p3[p1].tourTips, p2)
		
		return true
	end
	local Warnings = BuildContext.warnings
	local ScreenScopeId = BuildContext.screenScopeId
	
	if not p4.truncated then
		p4.truncated = true
		local TourTipsTruncated = ConstantsModule.WarningCodes.TOUR_TIPS_TRUNCATED
		appendWarning(Warnings, TourTipsTruncated, ScreenScopeId)
	end
	return false
end

local function ensureNestedGateway(ParentScopeId, Key, p1, p2, p3, BuildContext): boolean
	-- upvalues: ConstantsModule (copy), DeriveResolvedFieldsModule (copy), buildNestedGatewayTip (copy), appendWarning (copy), tryConsumeSteps (copy)
	if p2[Key] ~= nil then
		return true
	end
	local ScopeTour = BuildContext.scopeTours[Key]
	
	if ScopeTour == nil then
		return false
	end
	local TryConsumeStepsResult: boolean = tryConsumeSteps(p3, 1)
	if TryConsumeStepsResult then
		local Labels = DeriveResolvedFieldsModule.getLabels(ScopeTour, BuildContext.tourType)
		
		if not DeriveResolvedFieldsModule.hasLabels(Labels) then
			local Warnings = BuildContext.warnings
			local GatewayCopyFallback = ConstantsModule.WarningCodes.GATEWAY_COPY_FALLBACK
			appendWarning(Warnings, GatewayCopyFallback, Key)
		end
		local NestedGatewayTip = buildNestedGatewayTip(ScopeTour, p1[Key], Labels)
		table.insert(p1[ParentScopeId].tourTips, NestedGatewayTip)
		p2[Key] = { parentScopeId = ParentScopeId, tip = NestedGatewayTip }
		
		return true
	else
		local Warnings = BuildContext.warnings
		local ScreenScopeId = BuildContext.screenScopeId
		
		if not p3.truncated then
			p3.truncated = true
			local TourTipsTruncated = ConstantsModule.WarningCodes.TOUR_TIPS_TRUNCATED
			appendWarning(Warnings, TourTipsTruncated, ScreenScopeId)
		end
		return false
	end
end

local function ensureScopeChainForEntry(ScopeId, p1, p2, p3, BuildContext): boolean
	-- upvalues: getScopePathFromScreen (copy), ensureNestedGateway (copy)
	local ScopePathFromScreen = getScopePathFromScreen(ScopeId, BuildContext.screenScopeId, BuildContext.scopeTours)
	
	for i = 1, #ScopePathFromScreen - 1 do
		if not ensureNestedGateway(ScopePathFromScreen[i], ScopePathFromScreen[i + 1], p1, p2, p3, BuildContext) then
			return false
		end
	end
	return true
end

local function buildScopeTourForScreen(BuildContext, p4)
	-- upvalues: filterEntriesInSubtree (copy), groupEntriesByScopeId (copy), collectRelevantScopeIds (copy), buildEmptyScopeTree (copy), DeriveResolvedFieldsModule (copy), ensureScopeChainForEntry (copy), entryToTourTip (copy), ConstantsModule (copy), appendWarning (copy), tryConsumeSteps (copy)
	local ScopeTour = BuildContext.scopeTours[BuildContext.screenScopeId]
	local ParentScopeId = if ScopeTour then ScopeTour.parentScopeId else nil
	local MaxTourTips = BuildContext.constants.maxTourTips
	local FilterEntriesInSubtreeResult = filterEntriesInSubtree(p4, BuildContext)
	local EmptyScopeTree = buildEmptyScopeTree(collectRelevantScopeIds(BuildContext.screenScopeId, groupEntriesByScopeId(FilterEntriesInSubtreeResult), BuildContext.scopeTours), BuildContext.scopeTours)
	local Data = { truncated = false, globalRemaining = MaxTourTips }
	local T = {}
	
	for _, Value in FilterEntriesInSubtreeResult do
		local DeriveEntryDisplayResult = DeriveResolvedFieldsModule.deriveEntryDisplay(Value, BuildContext.tourType, BuildContext.deps)
		
		if DeriveEntryDisplayResult.toShow and ensureScopeChainForEntry(Value.scopeId, EmptyScopeTree, T, Data, BuildContext) then
			local EntryToTourTipResult = entryToTourTip(DeriveEntryDisplayResult, Value)
			local ScopeId = Value.scopeId
			local TryConsumeStepsResult: boolean = tryConsumeSteps(Data, 1)
			if TryConsumeStepsResult then
				table.insert(EmptyScopeTree[ScopeId].tourTips, EntryToTourTipResult)
			else
				local Warnings = BuildContext.warnings
				local ScreenScopeId = BuildContext.screenScopeId
				
				if not Data.truncated then
					Data.truncated = true
					local TourTipsTruncated = ConstantsModule.WarningCodes.TOUR_TIPS_TRUNCATED
					appendWarning(Warnings, TourTipsTruncated, ScreenScopeId)
				end
			end
		end
	end
	local EmptyScopeTreeEntry = EmptyScopeTree[BuildContext.screenScopeId]
	
	return if EmptyScopeTreeEntry == nil then {
		truncated = false,
		globalTotalSteps = 0,
		scope = {
			id = BuildContext.screenScopeId,
			parentScopeId = ParentScopeId,
			tourTips = {}
		}
	} else {
		scope = EmptyScopeTreeEntry,
		truncated = Data.truncated,
		globalTotalSteps = DeriveResolvedFieldsModule.countScopeSteps(EmptyScopeTreeEntry)
	}
end

return function(BuildContext, Deps, ScreenScopeId, TourType, p5, Warnings)
	-- upvalues: buildScopeTourForScreen (copy)
	return (buildScopeTourForScreen({
		document = BuildContext,
		deps = Deps,
		screenScopeId = ScreenScopeId,
		tourType = TourType,
		warnings = Warnings,
		constants = BuildContext.constants,
		scopeTours = BuildContext.scopeTours
	}, p5))
end