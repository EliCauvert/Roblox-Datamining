local Parent = script:FindFirstAncestor("SearchAutocompleteDev").Parent.Parent
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local SearchAutocompleteRequestsModule = require(Parent.SearchAutocomplete.Generated.SearchAutocompleteRequests)
local Template = {
	kind = {
		type = "Synthetic",
		value = {
			shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} }
		}
	}
}
local t = {}

local function respond(p1)
	-- upvalues: SearchAutocompleteRequestsModule (copy)
	return {
		ok = true,
		status = 200,
		body = if string.find(p1.url, SearchAutocompleteRequestsModule.definitions.GetSduiTemplates.path, 1, true) then "templates" else string.match(p1.url, "/([^/]*)$") or "",
		headers = {}
	}
end

local function answer(Prefix, Suggestions)
	-- upvalues: t (copy), Template (copy)
	t.templates = {
		templates = {
			t1 = {
				roblox_component = "SearchAutocompleteList",
				template = Template
			}
		},
		component_mappings = {
			{
				display_location = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
				roblox_component_to_template_id = {
					SearchAutocompleteList = "t1",
					SearchAutocompleteSuggestion = "t1"
				}
			}
		}
	}
	t[Prefix] = {
		page_entries = {
			{
				page_entry = {
					roblox_component = "SearchAutocompleteList",
					identifier = "suggestions"
				},
				input_data = {
					kind = {
						type = "Synthetic",
						value = {
							algorithm_name = "ranking-v1",
							prefix = Prefix,
							suggestions = Suggestions
						}
					}
				}
			}
		}
	}
end

return {
	answer = answer,
	decode = function(p1)
		-- upvalues: t (copy)
		return t[buffer.tostring(p1.body)]
	end,
	install = function(p1)
		-- upvalues: respond (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy)
		p1.respond(respond)
		InstallTestEnvironmentModule({
			getDependencies = function()
				-- upvalues: GetSduiLoggerFunction (upval)
				return { logger = GetSduiLoggerFunction() }
			end
		})
	end,
	hold = function(Prefix, Suggestions)
		-- upvalues: answer (copy), Parent (copy)
		answer(Prefix, Suggestions)
		require(Parent.SearchAutocomplete.Generated.SearchAutocompleteSduiFeatures).SearchAutocomplete.fetch({ prefix = Prefix })
	end
}