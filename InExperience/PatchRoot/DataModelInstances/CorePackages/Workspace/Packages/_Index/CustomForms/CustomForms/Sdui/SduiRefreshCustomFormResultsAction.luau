-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.SduiCoreSystem)
local CustomFormEntryModule = require(CustomForms.Sdui.customFormEntry)
local GetSduiCustomFormVerticalRegistryModule = require(CustomForms.Sdui.getSduiCustomFormVerticalRegistry)

local function isId(p1): boolean
	return type(p1) == "string" and p1 ~= ""
end

return function(p1, _, p2)
	-- upvalues: PromiseModule (copy), GetSduiCustomFormVerticalRegistryModule (copy), CustomFormEntryModule (copy)
	local ActionParams = if p1 then p1.actionParams else nil
	local EntityId = if ActionParams then ActionParams.entityId else nil
	local FormId = if ActionParams then ActionParams.formId else nil
	local CfVertical = if ActionParams then ActionParams.cfVertical else nil
	local ConfigKey = p2.configKey
	
	if type(EntityId) ~= "string" or EntityId == "" or (type(FormId) ~= "string" or FormId == "") or (type(CfVertical) ~= "string" or CfVertical == "") or (type(ConfigKey) ~= "string" or ConfigKey == "") then
		return PromiseModule.resolve(nil)
	end
	assert(ConfigKey, "checked above")
	local Vertical = GetSduiCustomFormVerticalRegistryModule().getVertical(CfVertical)
	local FetchResults = if Vertical then Vertical.fetchResults else nil
	
	if not FetchResults then
		return PromiseModule.resolve(nil)
	end
	local Form = CustomFormEntryModule.findForm(ConfigKey, FormId)
	
	if Form == nil then
		return PromiseModule.resolve(nil)
	else
		return PromiseModule.try(FetchResults, {
			entityId = EntityId,
			formId = FormId,
			cfVertical = CfVertical,
			current = Form
		}):andThen(function(Result)
			-- upvalues: CustomFormEntryModule (upval), ConfigKey (copy), FormId (copy), PromiseModule (upval)
			if Result == nil then
				return nil
			elseif CustomFormEntryModule.updateForm(ConfigKey, FormId, function()
				-- upvalues: Result (copy)
				return Result
			end) then
				return nil
			else
				return PromiseModule.reject(`Fresh data for form {FormId} doesn't match its entry under {ConfigKey}`)
			end
		end)
	end
end