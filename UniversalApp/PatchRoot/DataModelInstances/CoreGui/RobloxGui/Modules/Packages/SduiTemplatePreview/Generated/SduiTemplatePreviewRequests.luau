local SendRequestFunction = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetDraftConfig = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:290-300",
		method = "GET",
		name = "GetDraftConfig",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/draft-configs/{name}",
		shouldSendAnalytics = false
	},
	GetMockApiConfig = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:279-289",
		method = "GET",
		name = "GetMockApiConfig",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/mock-api-configs/get",
		shouldSendAnalytics = false,
		query = { id = { field = "id", kind = "field" } }
	},
	GetTemplateDetails = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:262-278",
		method = "GET",
		name = "GetTemplateDetails",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/templates/{templateId}/details",
		shouldSendAnalytics = false
	},
	GetTemplateIdMappings = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:301-303",
		method = "GET",
		name = "GetTemplateIdMappings",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/template-id-mappings",
		shouldSendAnalytics = false
	},
	ListDraftConfigs = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:257-261",
		method = "GET",
		name = "ListDraftConfigs",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/draft-configs",
		shouldSendAnalytics = false,
		pagination = {
			requestField = "pageToken",
			token = { path = "nextPageToken" }
		},
		query = {
			ownerId = { field = "ownerId", kind = "field" },
			pageSize = { kind = "literal", value = 100 },
			pageToken = { field = "pageToken", kind = "field" }
		}
	},
	ListMockApiConfigs = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:252-256",
		method = "GET",
		name = "ListMockApiConfigs",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/mock-api-configs/list",
		shouldSendAnalytics = false,
		pagination = {
			requestField = "pageToken",
			token = { path = "nextPageToken" }
		},
		query = {
			ownerId = { field = "ownerId", kind = "field" },
			pageSize = { kind = "literal", value = 100 },
			pageToken = { field = "pageToken", kind = "field" }
		}
	},
	ListTemplates = {
		from = "modules/not-for-production-use/sdui-template-preview/src/DevOnly/TemplateManagementClient.lua:247-251",
		method = "GET",
		name = "ListTemplates",
		origin = "origin",
		path = "/template-management-service-api/v1beta1/template-management-service/templates",
		shouldSendAnalytics = false,
		pagination = {
			requestField = "pageToken",
			token = { path = "nextPageToken" }
		},
		query = {
			["filter.templateOwnerId"] = { field = "ownerId", kind = "field" },
			pageSize = { kind = "literal", value = 100 },
			pageToken = { field = "pageToken", kind = "field" }
		}
	}
}

local function decodeGetDraftConfig(p1)
	return p1
end

local function decodeGetMockApiConfig(p1)
	return p1
end

local function decodeGetTemplateDetails(p1)
	return p1
end

local function decodeGetTemplateIdMappings(p1)
	return p1
end

local function decodeListDraftConfigs(p1)
	return p1
end

local function decodeListMockApiConfigs(p1)
	return p1
end

local function decodeListTemplates(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetDraftConfig = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetDraftConfig (copy)
		return SendRequestFunction(config.GetDraftConfig, p1, { decode = p2 or decodeGetDraftConfig })
	end,
	GetMockApiConfig = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockApiConfig (copy)
		return SendRequestFunction(config.GetMockApiConfig, p1, { decode = p2 or decodeGetMockApiConfig })
	end,
	GetTemplateDetails = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetTemplateDetails (copy)
		return SendRequestFunction(config.GetTemplateDetails, p1, { decode = p2 or decodeGetTemplateDetails })
	end,
	GetTemplateIdMappings = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetTemplateIdMappings (copy)
		return SendRequestFunction(config.GetTemplateIdMappings, p1, { decode = p2 or decodeGetTemplateIdMappings })
	end,
	ListDraftConfigs = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeListDraftConfigs (copy)
		return SendRequestFunction(config.ListDraftConfigs, p1, { decode = p2 or decodeListDraftConfigs })
	end,
	ListMockApiConfigs = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeListMockApiConfigs (copy)
		return SendRequestFunction(config.ListMockApiConfigs, p1, { decode = p2 or decodeListMockApiConfigs })
	end,
	ListTemplates = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeListTemplates (copy)
		return SendRequestFunction(config.ListTemplates, p1, { decode = p2 or decodeListTemplates })
	end
}