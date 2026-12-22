local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local MappingResolverModule = require(script.Parent.MappingResolver)
DescribeFunction("MappingResolver", function()
	-- upvalues: ItFunction (copy), MappingResolverModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD layer the display location over Global and canonicalize camelCase RCTs", function()
		-- upvalues: MappingResolverModule (upval), ExpectFunction (upval)
		local Alpha, Alpha2 = MappingResolverModule.fromDraftConfig({
			draftConfig = {
				configuration = {
					Global = {
						defaults = {
							tile = { fallbackTemplateId = "global-tile" },
							Header = { fallbackTemplateId = "h" }
						}
					},
					DISPLAY_LOCATION_ALPHA = {
						defaults = { tile = { fallbackTemplateId = "alpha-tile" } }
					}
				}
			}
		}, "alpha")
		ExpectFunction(Alpha2).toBeNil()
		ExpectFunction(Alpha).toEqual({ Tile = "alpha-tile", Header = "h" })
		ExpectFunction(MappingResolverModule.resolveTemplateId(Alpha, "tile")).toBe("alpha-tile")
	end)
	ItFunction("SHOULD error when neither the display location nor Global maps anything", function()
		-- upvalues: MappingResolverModule (upval), ExpectFunction (upval)
		local Beta, Beta2 = MappingResolverModule.fromDraftConfig({
			draftConfig = { configuration = { Alpha = { defaults = {} } } }
		}, "Beta")
		ExpectFunction(Beta).toEqual({})
		ExpectFunction(Beta2).toBe("No mapping for display location 'Beta'")
		ExpectFunction(select(2, MappingResolverModule.fromDraftConfig({}, "Beta"))).toBe("Mapping source has no display locations")
	end)
	ItFunction("SHOULD read published template-id-mappings", function()
		-- upvalues: MappingResolverModule (upval), ExpectFunction (upval)
		ExpectFunction((MappingResolverModule.fromTemplateIdMappings({
			displayLocationMappings = {
				searchResults = { componentTypeToTemplateId = { gameItemRow = "row" } }
			}
		}, "SearchResults"))).toEqual({ GameItemRow = "row" })
	end)
	ItFunction("SHOULD map index entries first-wins and merge maps last-wins", function()
		-- upvalues: MappingResolverModule (upval), ExpectFunction (upval)
		local FromIndexEntriesResult = MappingResolverModule.fromIndexEntries({
			{
				templateId = "a",
				status = "",
				ownerId = "",
				robloxComponents = { "tile" }
			},
			{
				templateId = "b",
				status = "",
				ownerId = "",
				robloxComponents = { "Tile", "Row" }
			}
		})
		ExpectFunction(FromIndexEntriesResult).toEqual({ Tile = "a", Row = "b" })
		ExpectFunction(MappingResolverModule.merge({ FromIndexEntriesResult, { row = "override" } })).toEqual({ Tile = "a", Row = "override" })
	end)
end)