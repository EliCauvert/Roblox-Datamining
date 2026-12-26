-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local PromiseModule = require(Parent.Promise)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local CustomFormEntryModule = require(CustomForms.Sdui.customFormEntry)
local GetSduiCustomFormVerticalRegistryModule = require(CustomForms.Sdui.getSduiCustomFormVerticalRegistry)

local function isId(CfVertical): boolean --[[ Line: 19 | Recovered 5 calls inlined by the compiler ]]
	return type(CfVertical) == "string" and CfVertical ~= ""
end

local function readAnswers(Response)
	-- upvalues: isId (copy)
	if type(Response) ~= "table" or type(Response.answers) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Answer in Response.answers do
		if type(Answer) == "table" then
			local FieldId = Answer.fieldId
			
			if isId(FieldId) and type(Answer.optionIds) == "table" then
				if Answer.fieldType ~= "Radio" and Answer.fieldType ~= "Checkbox" then
					return nil
				end
				local OptionIds = {}
				
				for _, OptionId in Answer.optionIds do
					if type(OptionId) ~= "string" or OptionId == "" then
						return nil
					end
					table.insert(OptionIds, OptionId)
				end
				table.insert(List, {
					fieldId = Answer.fieldId,
					fieldType = Answer.fieldType,
					optionIds = OptionIds
				})
				continue
			end
		end
		return nil
	end
	return List
end

local function reportInvalid(p1, Message)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), PromiseModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionType.SubmitCustomFormResponse,
		message = Message
	}, p1.appPage)
	
	return PromiseModule.reject(Message)
end

return function(p1, _, p2)
	-- upvalues: readAnswers (copy), reportInvalid (copy), GetSduiCustomFormVerticalRegistryModule (copy), CustomFormEntryModule (copy), PromiseModule (copy), SduiErrorType (copy), SduiActionType (copy), isId (copy)
	local ActionParams = if p1 and p1.actionParams then p1.actionParams else {}
	local Answers = readAnswers(ActionParams.response)
	local ConfigKey = p2.configKey
	local EntityId = ActionParams.entityId
	
	if isId(EntityId) then
		local FormId = ActionParams.formId
		
		if isId(FormId) then
			local CfVertical = ActionParams.cfVertical
			
			if isId(CfVertical) and Answers and isId(ConfigKey) then
				assert(Answers and ConfigKey, "checked above")
				local Vertical = GetSduiCustomFormVerticalRegistryModule().getVertical(ActionParams.cfVertical)
				
				if Vertical then
					local Data = {
						entityId = ActionParams.entityId,
						formId = ActionParams.formId,
						cfVertical = ActionParams.cfVertical,
						answers = Answers,
						current = CustomFormEntryModule.findForm(ConfigKey, ActionParams.formId)
					}
					local FetchResults = Vertical.fetchResults
					
					return PromiseModule.try(Vertical.submit, Data):catch(function(Err)
						-- upvalues: p2 (copy), SduiErrorType (upval), SduiActionType (upval), PromiseModule (upval)
						p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
							name = SduiActionType.SubmitCustomFormResponse,
							message = tostring(Err)
						}, p2.appPage)
						
						return PromiseModule.reject(Err)
					end):andThen(function()
						-- upvalues: FetchResults (copy), PromiseModule (upval), Data (copy), p2 (copy), SduiErrorType (upval), SduiActionType (upval)
						if FetchResults then
							return PromiseModule.try(FetchResults, Data):catch(function(Err)
								-- upvalues: p2 (upval), SduiErrorType (upval), SduiActionType (upval)
								p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
									name = SduiActionType.SubmitCustomFormResponse,
									message = `Results after submit failed: {tostring(Err)}`
								}, p2.appPage)
								
								return nil
							end)
						else
							return nil
						end
					end):andThen(function(Result)
						-- upvalues: CustomFormEntryModule (upval), Data (copy), p2 (copy), SduiErrorType (upval), SduiActionType (upval), ConfigKey (copy), Answers (copy)
						if Result ~= nil and not CustomFormEntryModule.isFormData(Result, Data.formId) then
							p2.dependencies.logger.reportError(SduiErrorType.FailedToUpdateDataStores, {
								name = SduiActionType.SubmitCustomFormResponse,
								message = `Fresh data for form {Data.formId} is for another form`
							}, p2.appPage)
							Result = nil
						end
						if not CustomFormEntryModule.updateForm(ConfigKey, Data.formId, function(Tbl)
							-- upvalues: Result (ref), Answers (upval)
							if Result ~= nil then
								return Result
							end
							local Answers1 = {}
							
							for _, Answer in Answers do
								table.insert(Answers1, { field_id = Answer.fieldId, option_ids = Answer.optionIds })
							end
							local Copy = table.clone(Tbl)
							Copy.viewer_response = { answers = Answers1 }
							Copy.results = nil
							
							return Copy
						end) then
							p2.dependencies.logger.reportError(SduiErrorType.FailedToUpdateDataStores, {
								name = SduiActionType.SubmitCustomFormResponse,
								message = `No form {Data.formId} under {ConfigKey} to show the response`
							}, p2.appPage)
						end
					end)
				else
					return reportInvalid(p2, `No CustomForm adapter for cfVertical: {ActionParams.cfVertical}`)
				end
			end
		end
	end
	return reportInvalid(p2, "Missing entityId, formId, cfVertical, response answers, or configKey")
end