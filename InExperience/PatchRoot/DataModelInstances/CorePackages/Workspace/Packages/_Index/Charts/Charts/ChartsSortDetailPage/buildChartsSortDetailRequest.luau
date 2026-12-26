-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Charts = script:FindFirstAncestor("Charts")
local AddSystemInfoToArgsFunction = require(Charts.Parent.DiscoveryUtils).AddSystemInfoToArgs
local FFlagSduiChartsAudienceFilterModule = require(Charts.Flags.FFlagSduiChartsAudienceFilter)

return function(p1, p2)
	-- upvalues: AddSystemInfoToArgsFunction (copy), FFlagSduiChartsAudienceFilterModule (copy)
	local Data = { sort_id = p2.sortId }
	local T = {}
	AddSystemInfoToArgsFunction(T, { "maxMemory" })
	
	if T.maxMemory and T.maxMemory ~= "" then
		Data.max_memory = T.maxMemory
	end
	if p2.contentPageToken and p2.contentPageToken ~= "" then
		Data.content_page_token = p2.contentPageToken
	end
	if p2.sessionId and p2.sessionId ~= "" then
		Data.session_id = p2.sessionId
	end
	local FilterSelections = p2.filterSelections
	
	if FilterSelections then
		if FilterSelections.device and FilterSelections.device ~= "" then
			Data.device = FilterSelections.device
		end
		if FilterSelections.country and FilterSelections.country ~= "" then
			Data.country = FilterSelections.country
		end
		if FilterSelections.ageGroup and FilterSelections.ageGroup ~= "" then
			Data.age_group = FilterSelections.ageGroup
		end
		if FilterSelections.selectedGenre and FilterSelections.selectedGenre ~= "" then
			Data.selected_genre = FilterSelections.selectedGenre
		end
		if FFlagSduiChartsAudienceFilterModule and FilterSelections.audience and FilterSelections.audience ~= "" then
			Data.audience = FilterSelections.audience
		end
	end
	if p2.cachedRobloxComponentToTemplateId then
		Data.cached_roblox_component_to_template_id = p2.cachedRobloxComponentToTemplateId
	end
	if p2.clientCapabilities then
		Data.client_capabilities = p2.clientCapabilities
	end
	return p1.GetChartsSortDetailRequest.new(Data)
end