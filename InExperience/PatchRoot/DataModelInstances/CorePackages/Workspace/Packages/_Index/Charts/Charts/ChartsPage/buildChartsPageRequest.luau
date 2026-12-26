-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AddSystemInfoToArgsFunction = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local BuildSduiCollectionInfoFunction = require(Parent.SduiSharedUtilities).buildSduiCollectionInfo
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiChartsRequestPlaceholders = SharedFlagsModule.FFlagSduiChartsRequestPlaceholders
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlagsModule.FFlagSduiPreferredTextSizeLineBudgets
local FFlagSduiChartsAudienceFilterModule = require(Charts.Flags.FFlagSduiChartsAudienceFilter)
local _UDim = UDim.new(1, 72)

return function(p1, p2)
	-- upvalues: AddSystemInfoToArgsFunction (copy), FFlagSduiChartsAudienceFilterModule (copy), FFlagSduiChartsRequestPlaceholders (copy), BuildSduiCollectionInfoFunction (copy), _UDim (copy), FFlagSduiPreferredTextSizeLineBudgets (copy)
	local T = {}
	local T1 = {}
	AddSystemInfoToArgsFunction(T1, { "maxMemory" })
	
	if T1.maxMemory and T1.maxMemory ~= "" then
		T.max_memory = T1.maxMemory
	end
	if p2 then
		if p2.feedPageToken and p2.feedPageToken ~= "" then
			T.feed_page_token = p2.feedPageToken
		end
		if p2.sessionId and p2.sessionId ~= "" then
			T.session_id = p2.sessionId
		end
		if p2.entryPaginationKey and p2.entryPaginationKey ~= "" then
			T.entry_pagination_key = p2.entryPaginationKey
		end
		if p2.entryPageToken and p2.entryPageToken ~= "" then
			T.entry_page_token = p2.entryPageToken
		end
		if p2.pageType and p2.pageType ~= "" then
			T.page_type = p2.pageType
		end
		local FilterSelections = p2.filterSelections
		
		if FilterSelections then
			if FilterSelections.device and FilterSelections.device ~= "" then
				T.device = FilterSelections.device
			end
			if FilterSelections.country and FilterSelections.country ~= "" then
				T.country = FilterSelections.country
			end
			if FilterSelections.ageGroup and FilterSelections.ageGroup ~= "" then
				T.age_group = FilterSelections.ageGroup
			end
			if FFlagSduiChartsAudienceFilterModule and FilterSelections.audience and FilterSelections.audience ~= "" then
				T.audience = FilterSelections.audience
			end
		end
		if FFlagSduiChartsRequestPlaceholders and p2.includePlaceholders then
			T.include_placeholders = true
		end
		if p2.hydrationStreamEnabled ~= nil then
			T.hydration_stream_enabled = p2.hydrationStreamEnabled
		end
		if p2.cachedRobloxComponentToTemplateId then
			T.cached_roblox_component_to_template_id = p2.cachedRobloxComponentToTemplateId
		end
		if p2.clientCapabilities then
			T.client_capabilities = p2.clientCapabilities
		end
		if p2.hydrationStreamEnabled then
			local Small = BuildSduiCollectionInfoFunction("Small", _UDim, if FFlagSduiPreferredTextSizeLineBudgets then 3 else nil)
			T.collection_layout = p1.CollectionLayoutInfo.new({
				items_per_row = Small.items_per_row,
				rows_above_fold = Small.rows_above_fold
			})
		end
	end
	return p1.GetChartsPageRequest.new(T)
end