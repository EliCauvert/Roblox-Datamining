local SduiTemplatePreview = script:FindFirstAncestor("SduiTemplatePreview")
local Parent = SduiTemplatePreview.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PreviewEnvironmentsModule = require(script.Parent.PreviewEnvironments)
local SduiTemplatePreviewRequestsModule = require(SduiTemplatePreview.Generated.SduiTemplatePreviewRequests)
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local list = {
	{
		name = "ListTemplates",
		tail = "/templates?pageSize=100&pageToken=t2",
		fields = { pageToken = "t2" }
	},
	{
		name = "ListTemplates",
		tail = "/templates?pageSize=100",
		fields = {}
	},
	{
		name = "ListTemplates",
		tail = "/templates?filter.templateOwnerId=7&pageSize=100",
		fields = { ownerId = "7" }
	},
	{
		name = "ListMockApiConfigs",
		tail = "/mock-api-configs/list?ownerId=7&pageSize=100",
		fields = { ownerId = "7" }
	},
	{
		name = "ListDraftConfigs",
		tail = "/draft-configs?ownerId=7&pageSize=100",
		fields = { ownerId = "7" }
	},
	{
		name = "GetTemplateDetails",
		tail = "/templates/abc/details",
		fields = { templateId = "abc" }
	},
	{
		name = "GetMockApiConfig",
		tail = "/mock-api-configs/get?id=12",
		fields = { id = "12" }
	},
	{
		name = "GetDraftConfig",
		tail = "/draft-configs/draft1",
		fields = { name = "draft1" }
	},
	{
		name = "GetTemplateIdMappings",
		tail = "/template-id-mappings",
		fields = {}
	}
}
DescribeFunction("Template Management requests", function()
	-- upvalues: ItFunction (copy), Callback (copy), list (copy), PreviewEnvironmentsModule (copy), BuildRequestModule (copy), SduiTemplatePreviewRequestsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD build each request's URL on each environment's origin", function()
		-- upvalues: Callback (upval), list (upval), PreviewEnvironmentsModule (upval), BuildRequestModule (upval), SduiTemplatePreviewRequestsModule (upval), ExpectFunction (upval)
		Callback()
		
		for _, value in list do
			for _, value1 in PreviewEnvironmentsModule.ORDER do
				local ORIGIN = PreviewEnvironmentsModule.ORIGINS[value1]
				local Copy = table.clone(value.fields)
				Copy.origin = ORIGIN
				local FetchOptions = BuildRequestModule.buildFetchOptions(SduiTemplatePreviewRequestsModule.definitions[value.name], Copy)
				ExpectFunction(FetchOptions.url).toBe(`{ORIGIN}/template-management-service-api/v1beta1/template-management-service{value.tail}`)
				ExpectFunction(FetchOptions.method).toBe("GET")
			end
		end
	end)
	ItFunction("SHOULD declare no request telemetry on any request", function()
		-- upvalues: SduiTemplatePreviewRequestsModule (upval), ExpectFunction (upval), list (upval)
		local Count = 0
		
		for _, definition in SduiTemplatePreviewRequestsModule.definitions do
			Count += 1
			ExpectFunction(definition.shouldSendAnalytics).toBe(false)
		end
		ExpectFunction(Count).toBe(#list - 2)
	end)
end)