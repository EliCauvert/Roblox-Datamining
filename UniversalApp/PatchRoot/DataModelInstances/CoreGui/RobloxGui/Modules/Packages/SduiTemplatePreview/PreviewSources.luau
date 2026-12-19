local SduiTemplatePreview = script:FindFirstAncestor("SduiTemplatePreview")
local Parent = SduiTemplatePreview.Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local PreviewEnvironmentsModule = require(script.Parent.PreviewEnvironments)
local PreviewKeysModule = require(script.Parent.PreviewKeys)
local SduiTemplatePreviewRequestsModule = require(SduiTemplatePreview.Generated.SduiTemplatePreviewRequests)
local TemplateSummariesModule = require(script.Parent.TemplateSummaries)

local function _(p1)
	-- upvalues: PreviewEnvironmentsModule (copy)
	return PreviewEnvironmentsModule.ORIGINS[p1] or PreviewEnvironmentsModule.ORIGINS.production
end

local function describeFailure(p1)
	-- upvalues: TemplateSummariesModule (copy)
	return if typeof(p1) == "table" then TemplateSummariesModule.formatHttpError(p1) else tostring(p1)
end

local function listAll(Callback, ListDraftConfigs, p1, Callback1)
	-- upvalues: BuildRequestModule (copy)
	local List = {}
	
	local function fetchPage(NextRequestResult, p2)
		-- upvalues: Callback (copy), Callback1 (copy), List (copy), BuildRequestModule (upval), ListDraftConfigs (copy), fetchPage (copy)
		return Callback(NextRequestResult):andThen(function(Result)
			-- upvalues: Callback1 (upval), List (upval), BuildRequestModule (upval), ListDraftConfigs (upval), NextRequestResult (copy), p2 (copy), fetchPage (upval)
			for _, value in Callback1(Result) do
				table.insert(List, value)
			end
			local NextRequestResult1 = BuildRequestModule.nextRequest(ListDraftConfigs, NextRequestResult, Result, nil)
			
			return if NextRequestResult1 == nil or p2 >= 40 then List else fetchPage(NextRequestResult1, p2 + 1)
		end)
	end
	
	return fetchPage(p1, 1)
end

return table.freeze({
	create = function()
		-- upvalues: CreateQueryStoreModule (copy), RuntimeHostModule (copy), CreateSignalMapModule (copy), describeFailure (copy), PreviewKeysModule (copy), PreviewEnvironmentsModule (copy), listAll (copy), SduiTemplatePreviewRequestsModule (copy), TemplateSummariesModule (copy)
		local QueryStoreModule = CreateQueryStoreModule(RuntimeHostModule.getRuntimeHost())
		local SignalMapModule = CreateSignalMapModule({})
		
		local function source(Callback, Callback2, Callback1)
			-- upvalues: QueryStoreModule (copy), SignalMapModule (copy), describeFailure (upval)
			return {
				load = function(p2)
					-- upvalues: Callback (copy), QueryStoreModule (upval), Callback2 (copy), Callback1 (copy), SignalMapModule (upval), describeFailure (upval)
					local CallbackResult = Callback(p2)
					
					return QueryStoreModule.fetchIfNeeded(CallbackResult, {
						send = function()
							-- upvalues: Callback2 (upval), p2 (copy)
							return Callback2(p2)
						end,
						apply = function(p3, _)
							-- upvalues: Callback1 (upval)
							return Callback1(p3)
						end
					}):andThen(function(Result)
						-- upvalues: QueryStoreModule (upval), CallbackResult (copy), SignalMapModule (upval)
						if QueryStoreModule.status(CallbackResult)(false) ~= "Failed" then
							SignalMapModule.set(CallbackResult, nil)
						end
						return Result
					end, function(p3)
						-- upvalues: SignalMapModule (upval), CallbackResult (copy), describeFailure (upval)
						SignalMapModule.set(CallbackResult, describeFailure(p3))
						error(p3, 0)
					end)
				end,
				data = function(p2, p3)
					-- upvalues: QueryStoreModule (upval), Callback (copy)
					return QueryStoreModule.entry(Callback(p3)).data(p2 or false)
				end,
				status = function(p2, p3)
					-- upvalues: QueryStoreModule (upval), Callback (copy)
					return QueryStoreModule.status(Callback(p3))(p2 or false)
				end,
				failure = function(p2, p3)
					-- upvalues: SignalMapModule (upval), Callback (copy)
					return SignalMapModule.get(p2 or false)[Callback(p3)]
				end
			}
		end
		
		local function _(p2)
			-- upvalues: PreviewKeysModule (upval)
			return function(p3)
				-- upvalues: PreviewKeysModule (upval), p2 (copy)
				return PreviewKeysModule.request(p3.environment, p2)
			end
		end
		
		local _ = function(p2)
			-- upvalues: PreviewKeysModule (upval)
			return function(p3)
				-- upvalues: PreviewKeysModule (upval), p2 (copy)
				return PreviewKeysModule.request(p3.environment, p2, p3.ownerId)
			end
		end
		
		local _ = function(p2)
			-- upvalues: PreviewKeysModule (upval)
			return function(p3)
				-- upvalues: PreviewKeysModule (upval), p2 (copy)
				return PreviewKeysModule.request(p3.environment, p2, p3.id)
			end
		end
		
		local v1 = "templates"
		local SourceResult = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v1 (copy)
			return PreviewKeysModule.request(p2.environment, v1, p2.ownerId)
		end, function(p2)
			-- upvalues: PreviewEnvironmentsModule (upval), listAll (upval), SduiTemplatePreviewRequestsModule (upval), TemplateSummariesModule (upval)
			return listAll(function(p3)
				-- upvalues: SduiTemplatePreviewRequestsModule (upval)
				return (SduiTemplatePreviewRequestsModule.ListTemplates(p3))
			end, SduiTemplatePreviewRequestsModule.definitions.ListTemplates, {
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
				ownerId = if p2.ownerId == "" then nil else p2.ownerId
			}, TemplateSummariesModule.summarizeTemplates)
		end, function(p2)
			return p2
		end)
		local v2 = "mockConfigs"
		local SourceResult1 = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v2 (copy)
			return PreviewKeysModule.request(p2.environment, v2, p2.ownerId)
		end, function(p2)
			-- upvalues: PreviewEnvironmentsModule (upval), listAll (upval), SduiTemplatePreviewRequestsModule (upval), TemplateSummariesModule (upval)
			return listAll(function(p3)
				-- upvalues: SduiTemplatePreviewRequestsModule (upval)
				return (SduiTemplatePreviewRequestsModule.ListMockApiConfigs(p3))
			end, SduiTemplatePreviewRequestsModule.definitions.ListMockApiConfigs, {
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
				ownerId = if p2.ownerId == "" then nil else p2.ownerId
			}, TemplateSummariesModule.summarizeMockConfigs)
		end, function(p2)
			return p2
		end)
		local v3 = "mockConfig"
		local SourceResult2 = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v3 (copy)
			return PreviewKeysModule.request(p2.environment, v3, p2.id)
		end, function(p2)
			-- upvalues: SduiTemplatePreviewRequestsModule (upval), PreviewEnvironmentsModule (upval)
			return (SduiTemplatePreviewRequestsModule.GetMockApiConfig({
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
				id = p2.id
			}))
		end, function(p2)
			return p2
		end)
		local v4 = "mappings"
		local SourceResult3 = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v4 (copy)
			return PreviewKeysModule.request(p2.environment, v4)
		end, function(p2)
			-- upvalues: SduiTemplatePreviewRequestsModule (upval), PreviewEnvironmentsModule (upval)
			return (SduiTemplatePreviewRequestsModule.GetTemplateIdMappings({
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production
			}))
		end, function(p2)
			return p2
		end)
		local v5 = "draftConfigs"
		local SourceResult4 = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v5 (copy)
			return PreviewKeysModule.request(p2.environment, v5, p2.ownerId)
		end, function(p2)
			-- upvalues: PreviewEnvironmentsModule (upval), listAll (upval), SduiTemplatePreviewRequestsModule (upval), TemplateSummariesModule (upval)
			return listAll(function(p3)
				-- upvalues: SduiTemplatePreviewRequestsModule (upval)
				return (SduiTemplatePreviewRequestsModule.ListDraftConfigs(p3))
			end, SduiTemplatePreviewRequestsModule.definitions.ListDraftConfigs, {
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
				ownerId = if p2.ownerId == "" then nil else p2.ownerId
			}, TemplateSummariesModule.summarizeDraftConfigs)
		end, function(p2)
			return p2
		end)
		local v6 = "draftConfig"
		local SourceResult5 = source(function(p2)
			-- upvalues: PreviewKeysModule (upval), v6 (copy)
			return PreviewKeysModule.request(p2.environment, v6, p2.id)
		end, function(p2)
			-- upvalues: SduiTemplatePreviewRequestsModule (upval), PreviewEnvironmentsModule (upval)
			return (SduiTemplatePreviewRequestsModule.GetDraftConfig({
				origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
				name = p2.id
			}))
		end, function(p2)
			return p2
		end)
		local v7 = "template"
		
		return {
			templates = SourceResult,
			mockConfigs = SourceResult1,
			mockConfig = SourceResult2,
			mappings = SourceResult3,
			draftConfigs = SourceResult4,
			draftConfig = SourceResult5,
			template = source(function(p2)
				-- upvalues: PreviewKeysModule (upval), v7 (copy)
				return PreviewKeysModule.request(p2.environment, v7, p2.id)
			end, function(p2)
				-- upvalues: SduiTemplatePreviewRequestsModule (upval), PreviewEnvironmentsModule (upval)
				return (SduiTemplatePreviewRequestsModule.GetTemplateDetails({
					origin = PreviewEnvironmentsModule.ORIGINS[p2.environment] or PreviewEnvironmentsModule.ORIGINS.production,
					templateId = p2.id
				}))
			end, function(p2)
				local Template = p2.template
				local UiComponentSchema = if Template == nil then nil else Template.uiComponentSchema
				
				if Template == nil or UiComponentSchema == nil then
					error("Template has no uiComponentSchema", 0)
				end
				return {
					templateId = Template.templateId or "",
					hubJson = UiComponentSchema
				}
			end),
			dispose = function()
				-- upvalues: QueryStoreModule (copy)
				QueryStoreModule.dispose()
			end
		}
	end
})