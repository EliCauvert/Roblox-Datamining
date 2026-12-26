-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.2ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local ConstantsModule = require(WhatsNew.Constants)
local EnumsModule = require(WhatsNew.Enums)
local _ = require(WhatsNew.Types)
local FFlagWhatsNewSkipTextLengthValidationModule = require(WhatsNew.Flags.FFlagWhatsNewSkipTextLengthValidation)
local ScopeActionsModule = require(script.Parent.ScopeActions)

local function appendError(List, InvalidDisabledTime, p1) --[[ Line: 22 | Recovered 14 calls inlined by the compiler ]]
	table.insert(List, `{InvalidDisabledTime}:{p1}`)
end

local function isNonEmptyString(DisabledTime): boolean --[[ Line: 26 | Recovered 5 calls inlined by the compiler ]]
	return DisabledTime ~= nil and DisabledTime ~= ""
end

local function isoDateToUnix(DisabledTime) --[[ Line: 30 | Recovered 3 calls inlined by the compiler ]]
	local _DateTime = DateTime.fromIsoDate(DisabledTime)
	
	return _DateTime and _DateTime.UnixTimestamp or nil
end

local function getRegistryEntries(p1, WhatsNew) --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnumsModule (copy)
	return if WhatsNew == EnumsModule.TourType.WhatsNew then p1.whatsNew else p1.onboarding
end

local function validateConstants(p1, Errors)
	-- upvalues: FFlagWhatsNewSkipTextLengthValidationModule (copy), ConstantsModule (copy), appendError (copy)
	local Constants = p1.constants
	local Data = {
		maxTourTips = Constants.maxTourTips,
		maxOptOutCount = Constants.maxOptOutCount
	}
	
	if not FFlagWhatsNewSkipTextLengthValidationModule then
		local TextMaxLength = Constants.textMaxLength
		
		if TextMaxLength ~= nil then
			Data.textMaxLength = TextMaxLength
		end
	end
	for i, Entry in Data do
		if typeof(Entry) ~= "number" or Entry <= 0 then
			appendError(Errors, ConstantsModule.ErrorCodes.INVALID_CONSTANTS, `{i}`)
		end
	end
end

local function validateScopeKeys(p2, Errors)
	-- upvalues: ConstantsModule (copy), appendError (copy)
	for i, ScopeTour in p2.scopeTours do
		if ScopeTour.id ~= i then
			appendError(Errors, ConstantsModule.ErrorCodes.SCOPE_KEY_MISMATCH, `{i}->{ScopeTour.id}`)
		end
	end
end

local function validateEntrySchedule(p3, WhatsNew, p4)
	-- upvalues: ConstantsModule (copy), EnumsModule (copy), appendError (copy), isoDateToUnix (copy), isNonEmptyString (copy)
	local Text: string = `{p3.id} ({WhatsNew})`
	local v1 = nil
	local v2 = nil
	local PublishedTime = p3.publishedTime
	
	if isNonEmptyString(PublishedTime) then
		v1 = isoDateToUnix(p3.publishedTime)
		
		if v1 == nil then
			appendError(p4, ConstantsModule.ErrorCodes.INVALID_PUBLISHED_TIME, Text)
		end
	else
		appendError(p4, ConstantsModule.ErrorCodes.MISSING_PUBLISHED_TIME, Text)
	end
	if WhatsNew == EnumsModule.TourType.WhatsNew then
		local DisabledTime = p3.disabledTime
		
		if isNonEmptyString(DisabledTime) then
			v2 = isoDateToUnix(p3.disabledTime)
			
			if v2 == nil then
				appendError(p4, ConstantsModule.ErrorCodes.INVALID_DISABLED_TIME, Text)
			end
		else
			appendError(p4, ConstantsModule.ErrorCodes.MISSING_DISABLED_TIME, Text)
		end
	else
		local DisabledTime = p3.disabledTime
		
		if isNonEmptyString(DisabledTime) then
			v2 = isoDateToUnix(p3.disabledTime)
			
			if v2 == nil then
				appendError(p4, ConstantsModule.ErrorCodes.INVALID_DISABLED_TIME, Text)
			end
		end
	end
	if v1 ~= nil and v2 ~= nil and v2 <= v1 then
		appendError(p4, ConstantsModule.ErrorCodes.INVALID_SCHEDULE_WINDOW, Text)
	end
end

local function validateEntryScopes(p3, Errors)
	-- upvalues: ConstantsModule (copy), FFlagWhatsNewSkipTextLengthValidationModule (copy), validateEntrySchedule (copy), EnumsModule (copy), getRegistryEntries (copy), appendError (copy)
	local function validateEntries(List, p4)
		-- upvalues: p3 (copy), Errors (copy), ConstantsModule (upval), FFlagWhatsNewSkipTextLengthValidationModule (upval), validateEntrySchedule (upval), appendError (upval)
		for _, Value in List do
			if p3.scopeTours[Value.scopeId] == nil then
				appendError(Errors, ConstantsModule.ErrorCodes.UNKNOWN_SCOPE, `{Value.id} ({p4})`)
			end
			if not FFlagWhatsNewSkipTextLengthValidationModule then
				local TextMaxLength = p3.constants.textMaxLength
				
				if TextMaxLength ~= nil and TextMaxLength < #Value.text then
					appendError(Errors, ConstantsModule.ErrorCodes.TEXT_TOO_LONG, `{Value.id} ({p4})`)
				end
			end
			local Title = Value.title
			
			if Title == nil or Title == "" then
				local Text = Value.text
				
				if Text == nil or Text == "" then
					appendError(Errors, ConstantsModule.ErrorCodes.EMPTY_ENTRY_LABELS, `{Value.id} ({p4})`)
				end
			end
			validateEntrySchedule(Value, p4, Errors)
		end
	end
	
	for _, Value in EnumsModule.TourTypeList do
		validateEntries(getRegistryEntries(p3, Value), Value)
	end
end

local function validateUniqueEntryIds(p5, Errors)
	-- upvalues: EnumsModule (copy), ConstantsModule (copy), appendError (copy)
	for _, Value in EnumsModule.TourTypeList do
		local T = {}
		local WhatsNew = nil
		local v1 = nil
		local v2 = nil
		
		if Value == EnumsModule.TourType.WhatsNew then
			WhatsNew = p5.whatsNew
			v1 = nil
			v2 = nil
		else
			WhatsNew = p5.onboarding
			v1 = nil
			v2 = nil
		end
		for _, Value1 in WhatsNew, v1, v2 do
			if T[Value1.id] then
				appendError(Errors, ConstantsModule.ErrorCodes.DUPLICATE_ENTRY_ID, `{Value1.id} ({Value})`)
			else
				T[Value1.id] = true
			end
		end
	end
end

local function scopeHasEntries(ScopeId, p6): boolean
	-- upvalues: EnumsModule (copy)
	for _, Value in EnumsModule.TourTypeList do
		local WhatsNew = nil
		local v3 = nil
		local v4 = nil
		if Value == EnumsModule.TourType.WhatsNew then
			WhatsNew = p6.whatsNew
			v3 = nil
			v4 = nil
		else
			WhatsNew = p6.onboarding
			v3 = nil
			v4 = nil
		end
		for _, Value1 in WhatsNew, v3, v4 do
			if Value1.scopeId == ScopeId then
				return true
			end
		end
	end
	return false
end

local function validateNestedScopeActions(p7, Errors)
	-- upvalues: scopeHasEntries (copy), ConstantsModule (copy), appendError (copy), isNonEmptyString (copy)
	for i, ScopeTour in p7.scopeTours do
		if ScopeTour.parentScopeId ~= nil and scopeHasEntries(i, p7) then
			local OpenActionKey = ScopeTour.openActionKey
			
			if isNonEmptyString(OpenActionKey) then
				local CloseActionKey = ScopeTour.closeActionKey
				
				if isNonEmptyString(CloseActionKey) then
					continue
				end
			end
			appendError(Errors, ConstantsModule.ErrorCodes.NESTED_MISSING_ACTION, i)
		end
	end
end

local function validateKnownActionKeys(p8, ScopeActions, Errors)
	-- upvalues: ScopeActionsModule (copy), ConstantsModule (copy), appendError (copy)
	if ScopeActions == nil then return end
	for _, Value in ScopeActionsModule.collectRegistryActionKeys(p8) do
		if not ScopeActions:has(Value) then
			appendError(Errors, ConstantsModule.ErrorCodes.UNKNOWN_ACTION_KEY, Value)
		end
	end
end

return function(p9, p10)
	-- upvalues: validateConstants (copy), validateScopeKeys (copy), validateEntryScopes (copy), validateUniqueEntryIds (copy), validateNestedScopeActions (copy), validateKnownActionKeys (copy)
	local Errors = {}
	local Warnings = {}
	local p11 = p10 or {}
	validateConstants(p9, Errors)
	validateScopeKeys(p9, Errors)
	validateEntryScopes(p9, Errors)
	validateUniqueEntryIds(p9, Errors)
	validateNestedScopeActions(p9, Errors)
	validateKnownActionKeys(p9, p11.scopeActions, Errors)
	
	return { errors = Errors, warnings = Warnings }
end