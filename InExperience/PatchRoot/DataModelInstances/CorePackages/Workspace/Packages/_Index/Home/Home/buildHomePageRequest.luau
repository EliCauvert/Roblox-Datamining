-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Home = script:FindFirstAncestor("Home")
local HttpService = game:GetService("HttpService")
local BuildHomePromptClientAttributesModule = require(Home.buildHomePromptClientAttributes)
local BuildHomeSystemContextFeaturesModule = require(Home.buildHomeSystemContextFeatures)
local FFlagLuaAppSduiHomePromptClientAttributesModule = require(Home.Flags.FFlagLuaAppSduiHomePromptClientAttributes)
local PromptClientAttributes = if FFlagLuaAppSduiHomePromptClientAttributesModule then "prompt_client_attributes" else nil

local function buildContextualFeatures(p1)
	-- upvalues: BuildHomeSystemContextFeaturesModule (copy), FFlagLuaAppSduiHomePromptClientAttributesModule (copy), BuildHomePromptClientAttributesModule (copy), HttpService (copy), PromptClientAttributes (copy)
	local HomeSystemContextFeaturesModule = BuildHomeSystemContextFeaturesModule()
	
	if FFlagLuaAppSduiHomePromptClientAttributesModule then
		local HomePromptClientAttributesModule = BuildHomePromptClientAttributesModule()
		
		if next(HomePromptClientAttributesModule) ~= nil then
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, HomePromptClientAttributesModule)
			
			if Success and typeof(Result) == "string" then
				HomeSystemContextFeaturesModule[PromptClientAttributes] = Result
			end
		end
	end
	if typeof(p1.contextualFeatures) == "table" then
		for i, ContextualFeature in p1.contextualFeatures do
			if typeof(i) == "string" and ContextualFeature ~= nil then
				HomeSystemContextFeaturesModule[i] = tostring(ContextualFeature)
			end
		end
	end
	if p1.requestIntent and p1.requestIntent ~= "" then
		HomeSystemContextFeaturesModule.request_intent = p1.requestIntent
	end
	return if next(HomeSystemContextFeaturesModule) == nil then nil else HomeSystemContextFeaturesModule
end

return function(p2, p3)
	-- upvalues: buildContextualFeatures (copy)
	local T = {}
	
	if p3 then
		if p3.sessionId and p3.sessionId ~= "" then
			T.session_id = p3.sessionId
		end
		T.topic_ids = p3.topicIds
		T.contextual_features = buildContextualFeatures(p3)
		
		if p3.cachedRobloxComponentToTemplateId then
			T.cached_roblox_component_to_template_id = p3.cachedRobloxComponentToTemplateId
		end
		if p3.clientCapabilities then
			T.client_capabilities = p3.clientCapabilities
		end
		if p3.collectionLayout then
			T.collection_layout = p2.HomeCollectionLayoutInfo.new({
				items_per_row = p3.collectionLayout.items_per_row,
				rows_above_fold = p3.collectionLayout.rows_above_fold
			})
		end
	end
	return p2.HomePageRequest.new(T)
end