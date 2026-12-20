local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)

local function _()
	-- upvalues: Parent (copy)
	return (require(Parent.ServiceContractsProto))
end

local _ = function(p1)
	-- upvalues: Parent (copy)
	if type(p1) == "string" then
		return p1
	elseif type(p1) == "number" then
		local Success, Result = pcall(require(Parent.ServiceContractsProto).apppageplatform.shared.display_location.DisplayLocation.fromNumber, p1)
		
		return if Success and type(Result) == "string" then Result else ""
	else
		return ""
	end
end

local function buildGroupFields(List)
	-- upvalues: Parent (copy), GetSduiTemplateStoreModule (copy), GetSduiCapabilitiesModule (copy), TemplateLocaleModule (copy)
	local DisplayLocationTemplateMapping = require(Parent.ServiceContractsProto).apppageplatform.templates.template_api_messages.DisplayLocationTemplateMapping
	local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
	local Display_locations = {}
	local t = {}
	
	for _, value in List do
		local DisplayLocation = value.displayLocation
		local Entry = t[DisplayLocation]
		
		if Entry == nil then
			Entry = {}
			t[DisplayLocation] = Entry
			table.insert(Display_locations, DisplayLocation)
		end
		for i, value1 in SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId(value.surfaceKey) do
			Entry[i] = value1
		end
	end
	local Cached_component_mappings = {}
	
	for _, displayLocation in Display_locations do
		local Entry = t[displayLocation]
		
		if next(Entry) ~= nil then
			table.insert(Cached_component_mappings, DisplayLocationTemplateMapping.new({
				display_location = displayLocation,
				roblox_component_to_template_id = Entry
			}))
		end
	end
	return {
		display_locations = Display_locations,
		client_capabilities = GetSduiCapabilitiesModule().buildClientCapabilities(),
		cached_component_mappings = Cached_component_mappings,
		locale = TemplateLocaleModule.current()
	}
end

return table.freeze({
	buildFields = function(SurfaceKey, DisplayLocation)
		-- upvalues: buildGroupFields (copy)
		return (buildGroupFields({
			{
				surfaceKey = SurfaceKey,
				displayLocation = DisplayLocation
			}
		}))
	end,
	buildGroupFields = buildGroupFields,
	parseForDisplayLocation = function(p1, DisplayLocation)
		-- upvalues: Parent (copy), GetSduiTemplateStoreModule (copy)
		local Templates = {}
		local Templates1 = p1.templates or {}
		for i, value in Templates1 do
			if value.template then
				Templates[i] = value.template
			end
		end
		local RobloxComponentToTemplateId = {}
		local ComponentMappings = p1.component_mappings or {}
		for _, componentMapping in ComponentMappings do
			local DisplayLocation1 = componentMapping.display_location
			local DisplayLocation2 = nil
			
			if type(DisplayLocation1) == "string" then
				DisplayLocation2 = DisplayLocation1
			elseif type(DisplayLocation1) == "number" then
				local Success, Result = pcall(require(Parent.ServiceContractsProto).apppageplatform.shared.display_location.DisplayLocation.fromNumber, DisplayLocation1)
				DisplayLocation2 = if Success and type(Result) == "string" then Result else ""
			else
				DisplayLocation2 = ""
			end
			if DisplayLocation2 == DisplayLocation then
				RobloxComponentToTemplateId = componentMapping.roblox_component_to_template_id or {}
				break
			end
		end
		local t = {}
		local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
		
		for i1, value1 in RobloxComponentToTemplateId do
			local Template = Templates[value1] or SduiTemplateStoreModule.getTemplate(value1)
			
			if Template then
				t[i1] = Template
			end
		end
		return Templates, t, RobloxComponentToTemplateId
	end
})