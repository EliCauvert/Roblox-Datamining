-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script:FindFirstAncestor("CurrencyTransfers").Parent
local SetPromptDismissedInPageScopeFunction = require(Parent.PromptsServerDrivenUi).setPromptDismissedInPageScope
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local List = {
	"HomeIncomingRobuxTransferParentalGateBanner",
	"HomeIncomingRobuxTransferAgeGateBanner"
}

local function dismissPromptTypes(Callback, List)
	local T = {}
	local List1 = {}
	
	for _, Value in List do
		for _, Value1 in Callback(Value) do
			if not T[Value1] then
				T[Value1] = true
				table.insert(List1, Value1)
			end
		end
	end
	return List1
end

local Callback = if FFlagSduiDismissPromptPageScope then function(p1, List)
	-- upvalues: SetPromptDismissedInPageScopeFunction (copy)
	if typeof(p1) ~= "string" or p1 == "" then return end
	for _, Value in List do
		SetPromptDismissedInPageScopeFunction(p1, Value)
	end
end else nil

local function reportDismissForAllPromptTypes(Callback, Networking, List, PromptId)
	local Promise = nil
	
	for _, Value in List do
		local CallbackResult = Callback(Networking, Value, PromptId)
		
		if Promise == nil then
			Promise = CallbackResult
		else
			Promise = Promise:andThen(function()
				-- upvalues: CallbackResult (copy)
				return CallbackResult
			end)
		end
	end
	return Promise
end

return {
	createCallbacks = function(p2)
		-- upvalues: List (copy), Parent (copy), FFlagSduiDismissPromptPageScope (copy), Callback (ref), dismissPromptTypes (copy), reportDismissForAllPromptTypes (copy)
		local PromptId = p2.promptId
		local OnReportPromptDismissFailedFunction = p2.onReportPromptDismissFailed
		
		return {
			optimisticHide = function()
				-- upvalues: Parent (upval), FFlagSduiDismissPromptPageScope (upval), p2 (copy), Callback (upval), dismissPromptTypes (upval), List (copy)
				local DismissEntryFunction: (any) -> () = require(Parent.SduiSharedUtilities).getSduiApiStore().dismissEntry
				
				if not FFlagSduiDismissPromptPageScope and DismissEntryFunction == nil then return end
				local OptimisticHidePromptType = p2.optimisticHidePromptType
				
				if typeof(OptimisticHidePromptType) == "string" and OptimisticHidePromptType ~= "" then
					if not FFlagSduiDismissPromptPageScope then
						DismissEntryFunction(OptimisticHidePromptType)
						
						return
					end
					if DismissEntryFunction ~= nil then
						DismissEntryFunction(OptimisticHidePromptType)
					end
					Callback(p2.configKey, { OptimisticHidePromptType })
				else
					if not FFlagSduiDismissPromptPageScope then
						dismissPromptTypes(DismissEntryFunction, List)
						
						return
					end
					if DismissEntryFunction ~= nil then
						dismissPromptTypes(DismissEntryFunction, List)
					end
					Callback(p2.configKey, List)
				end
			end,
			commitDismiss = function()
				-- upvalues: Parent (upval), FFlagSduiDismissPromptPageScope (upval), Callback (upval), p2 (copy), List (copy), dismissPromptTypes (upval), reportDismissForAllPromptTypes (upval), PromptId (copy), OnReportPromptDismissFailedFunction (copy)
				local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
				local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
				local DismissEntry = SduiApiStore.dismissEntry
				local ConfigKeys = {}
				
				if FFlagSduiDismissPromptPageScope then
					Callback(p2.configKey, List)
				end
				if DismissEntry ~= nil then
					ConfigKeys = dismissPromptTypes(DismissEntry, List)
				end
				local Networking = p2.networking
				
				if Networking ~= nil then
					reportDismissForAllPromptTypes(require(Parent.SduiSharedContent).reportPromptDismiss, Networking, List, PromptId):andThen(function()
						-- upvalues: DismissEntry (copy), ConfigKeys (ref), SduiApiStore (copy), SduiSharedUtilitiesModule (copy)
						if DismissEntry ~= nil then
							for _, ConfigKey in ConfigKeys do
								SduiApiStore.refreshFromApi({
									configKey = ConfigKey,
									loadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(ConfigKey)
								})
							end
						end
					end):catch(function(Err)
						-- upvalues: OnReportPromptDismissFailedFunction (upval)
						if OnReportPromptDismissFailedFunction then
							OnReportPromptDismissFailedFunction(Err)
						end
					end)
				end
			end
		}
	end,
	INCOMING_TRANSFER_HOMEPAGE_BANNER_PROMPT_TYPES = List
}