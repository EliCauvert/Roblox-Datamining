local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent

local function _(p1): string
	return if p1 == nil then "" else tostring(p1)
end

return table.freeze({
	formatHttpError = function(p1): string
		local List = {}
		
		if p1.responseCode ~= nil then
			table.insert(List, `HTTP {p1.responseCode}`)
		end
		if p1.errorMessage ~= nil and p1.errorMessage ~= "" then
			table.insert(List, p1.errorMessage)
		end
		return if #List > 0 then table.concat(List, " — ") else "Request failed"
	end,
	summarizeTemplates = function(p1)
		local List = {}
		local Templates = p1.templates or {}
		for _, template in Templates do
			local Template = template.template
			
			if Template ~= nil and typeof(Template.templateId) == "string" then
				local Status = Template.status
				local TemplateOwnerId = Template.templateOwnerId
				table.insert(List, {
					templateId = Template.templateId,
					robloxComponents = template.robloxComponents or {},
					status = if Status == nil then "" else tostring(Status),
					ownerId = if TemplateOwnerId == nil then "" else tostring(TemplateOwnerId)
				})
			end
		end
		return List
	end,
	summarizeMockConfigs = function(p2)
		local List = {}
		local MockApiConfigs = p2.mockApiConfigs or {}
		for _, mockApiConfig in MockApiConfigs do
			local PageIdentifier = mockApiConfig.pageIdentifier
			
			if typeof(PageIdentifier) == "string" and PageIdentifier ~= "" then
				local Id = mockApiConfig.id
				local Text: string = if Id == nil then "" else tostring(Id)
				local OwnerId = mockApiConfig.ownerId
				table.insert(List, {
					id = Text,
					name = mockApiConfig.name or PageIdentifier,
					pageIdentifier = PageIdentifier,
					ownerId = if OwnerId == nil then "" else tostring(OwnerId),
					displayLocation = mockApiConfig.displayLocation or ""
				})
			end
		end
		return List
	end,
	summarizeDraftConfigs = function(p3)
		local List = {}
		local DraftConfigs = p3.draftConfigs or {}
		for _, draftConfig in DraftConfigs do
			local Name = draftConfig.name
			
			if typeof(Name) == "string" and Name ~= "" then
				local OwnerId = draftConfig.ownerId
				table.insert(List, {
					name = Name,
					ownerId = if OwnerId == nil then "" else tostring(OwnerId),
					enabled = draftConfig.enabled == true
				})
			end
		end
		return List
	end
})