-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GroupPeekSdui").Parent
local HttpService = game:GetService("HttpService")
local HttpModule = require(Parent.Http)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.CustomForms)
local GetGroupCustomFormUrlModule = require(script.Parent.getGroupCustomFormUrl)
local GroupsFetchModule = require(script.Parent.groupsFetch)

return function(p1)
	-- upvalues: GroupsFetchModule (copy), GetGroupCustomFormUrlModule (copy), HttpService (copy), HttpModule (copy), PromiseModule (copy)
	local Values = {}
	
	for _, Answer in p1.answers do
		Values[Answer.fieldId] = if Answer.fieldType == "Radio" then { choiceOptionId = Answer.optionIds[1] } else { multiChoiceOptionIds = Answer.optionIds }
	end
	return GroupsFetchModule(GetGroupCustomFormUrlModule.responses(p1.entityId, p1.formId), "POST", {
		postBody = HttpService:JSONEncode({
			responseSpecs = { values = Values },
			cfVertical = p1.cfVertical
		})
	}):andThen(function()
		return nil
	end, function(p2)
		-- upvalues: HttpModule (upval), PromiseModule (upval)
		if type(p2) == "table" and p2.StatusCode == HttpModule.StatusCodes.CONFLICT then
			return nil
		else
			return PromiseModule.reject(p2)
		end
	end)
end