local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TemplateSummariesModule = require(script.Parent.TemplateSummaries)
DescribeFunction("TemplateSummaries", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), TemplateSummariesModule (copy)
	ItFunction("SHOULD show the HTTP code and the server's message of a failed request", function()
		-- upvalues: ExpectFunction (upval), TemplateSummariesModule (upval)
		ExpectFunction(TemplateSummariesModule.formatHttpError({ responseCode = 403, errorMessage = "Forbidden" })).toBe("HTTP 403 — Forbidden")
		ExpectFunction(TemplateSummariesModule.formatHttpError({ responseCode = 500 })).toBe("HTTP 500")
		ExpectFunction(TemplateSummariesModule.formatHttpError({ errorMessage = "Unreachable" })).toBe("Unreachable")
		ExpectFunction(TemplateSummariesModule.formatHttpError({})).toBe("Request failed")
	end)
	ItFunction("SHOULD list templates that have an id, with ids as text", function()
		-- upvalues: ExpectFunction (upval), TemplateSummariesModule (upval)
		ExpectFunction(TemplateSummariesModule.summarizeTemplates({
			templates = {
				{
					template = { templateId = "a", status = 2, templateOwnerId = 7 },
					robloxComponents = { "Tile" }
				},
				{ template = { templateId = "b" } },
				{ template = {} },
				{}
			}
		})).toEqual({
			{
				templateId = "a",
				status = "2",
				ownerId = "7",
				robloxComponents = { "Tile" }
			},
			{
				templateId = "b",
				status = "",
				ownerId = "",
				robloxComponents = {}
			}
		})
	end)
	ItFunction("SHOULD list mock configs that have a page identifier, named by it when unnamed", function()
		-- upvalues: ExpectFunction (upval), TemplateSummariesModule (upval)
		ExpectFunction(TemplateSummariesModule.summarizeMockConfigs({
			mockApiConfigs = {
				{
					id = 12,
					name = "Home",
					pageIdentifier = "home",
					ownerId = 7,
					displayLocation = "Home"
				},
				{ pageIdentifier = "search" },
				{ pageIdentifier = "" },
				{ name = "No identifier" }
			}
		})).toEqual({
			{
				id = "12",
				name = "Home",
				pageIdentifier = "home",
				ownerId = "7",
				displayLocation = "Home"
			},
			{
				id = "",
				name = "search",
				pageIdentifier = "search",
				ownerId = "",
				displayLocation = ""
			}
		})
	end)
	ItFunction("SHOULD list draft configs that have a name", function()
		-- upvalues: ExpectFunction (upval), TemplateSummariesModule (upval)
		ExpectFunction(TemplateSummariesModule.summarizeDraftConfigs({
			draftConfigs = {
				{ name = "draft1", ownerId = 7, enabled = true },
				{ name = "draft2" },
				{ name = "" },
				{}
			}
		})).toEqual({
			{ name = "draft1", ownerId = "7", enabled = true },
			{ name = "draft2", ownerId = "", enabled = false }
		})
	end)
end)