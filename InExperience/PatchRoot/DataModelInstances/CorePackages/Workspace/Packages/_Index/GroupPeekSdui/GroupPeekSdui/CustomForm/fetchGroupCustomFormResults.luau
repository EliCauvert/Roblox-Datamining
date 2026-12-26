-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("GroupPeekSdui").Parent.CustomForms)
local GetGroupCustomFormUrlModule = require(script.Parent.getGroupCustomFormUrl)
local GroupsFetchModule = require(script.Parent.groupsFetch)
local ToCustomFormDataModule = require(script.Parent.toCustomFormData)

return function(p1)
	-- upvalues: GetGroupCustomFormUrlModule (copy), GroupsFetchModule (copy), ToCustomFormDataModule (copy)
	return GroupsFetchModule(GetGroupCustomFormUrlModule.results(p1.entityId, p1.formId, p1.cfVertical), "GET"):andThen(function(Result)
		-- upvalues: ToCustomFormDataModule (upval), p1 (copy)
		return ToCustomFormDataModule(p1.formId, Result.responseBody, p1.current)
	end)
end