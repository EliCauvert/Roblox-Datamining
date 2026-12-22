local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PreviewPayloadModule = require(script.Parent.PreviewPayload)

local function listSchema(Roblox_component)
	return {
		props = {
			nestedItems = {
				kind = {
					type = "item_list",
					value = { items = { { roblox_component = Roblox_component } } }
				}
			}
		}
	}
end

local function _(RobloxComponent, InputData)
	return {
		pageEntry = { identifier = "p", robloxComponent = RobloxComponent },
		inputData = InputData
	}
end

local _ = function(p1)
	return p1
end

local _ = function(p1)
	return p1
end

local Feed = {}
local Grid = { kind = { type = "text" } }

local _ = function(p1)
	-- upvalues: ExpectFunction (copy)
	ExpectFunction(p1.error).toBeNil()
	
	return p1.payload
end

DescribeFunction("PreviewPayload", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), PreviewPayloadModule (copy), listSchema (copy), ExpectFunction (copy), Feed (copy), Grid (copy)
	DescribeFunction("nextFetchTargets", function()
		-- upvalues: ItFunction (upval), PreviewPayloadModule (upval), listSchema (upval), ExpectFunction (upval), Feed (upval)
		ItFunction("SHOULD queue page entry and nested RCTs through the map once each", function()
			-- upvalues: PreviewPayloadModule (upval), listSchema (upval), ExpectFunction (upval)
			ExpectFunction((PreviewPayloadModule.nextFetchTargets({
				schemas = { page = listSchema("Grid") },
				failedIds = {},
				rctMap = { Page = "page", Grid = "grid", Row = "row" },
				pageEntries = {
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Page", identifier = "p" }
					},
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Row", identifier = "p" }
					},
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Row", identifier = "p" }
					}
				}
			}))).toEqual({ "row", "grid" })
		end)
		ItFunction("SHOULD skip loaded, failed, and unmapped templates", function()
			-- upvalues: PreviewPayloadModule (upval), Feed (upval), ExpectFunction (upval)
			ExpectFunction((PreviewPayloadModule.nextFetchTargets({
				schemas = { loaded = Feed },
				failedIds = { failed = true },
				rctMap = { A = "loaded", B = "failed" },
				pageEntries = {
					{
						inputData = nil,
						pageEntry = { robloxComponent = "A", identifier = "p" }
					},
					{
						inputData = nil,
						pageEntry = { robloxComponent = "B", identifier = "p" }
					},
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Unmapped", identifier = "p" }
					}
				}
			}))).toEqual({})
		end)
		ItFunction("SHOULD queue RCTs named inside input data, at any depth, once each", function()
			-- upvalues: PreviewPayloadModule (upval), Feed (upval), ExpectFunction (upval)
			ExpectFunction((PreviewPayloadModule.nextFetchTargets({
				schemas = { feed = Feed },
				failedIds = {},
				rctMap = { Feed = "feed", Tile = "tile", Header = "header" },
				pageEntries = {
					{
						pageEntry = { robloxComponent = "Feed", identifier = "p" },
						inputData = {
							feed = {
								entries = {
									{ robloxComponent = "Tile" },
									{ robloxComponent = "Tile" },
									{ nested = { robloxComponent = "Header" } },
									{ robloxComponent = "" },
									{ robloxComponent = "Unmapped" }
								}
							}
						}
					}
				}
			}))).toEqual({ "tile", "header" })
		end)
	end)
	DescribeFunction("pageEntriesError", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), PreviewPayloadModule (upval), Feed (upval)
		ItFunction("SHOULD accept an array of objects, including an empty one", function()
			-- upvalues: ExpectFunction (upval), PreviewPayloadModule (upval), Feed (upval)
			ExpectFunction(PreviewPayloadModule.pageEntriesError({
				{
					inputData = nil,
					pageEntry = { robloxComponent = "A", identifier = "p" }
				},
				Feed
			})).toBeNil()
			ExpectFunction(PreviewPayloadModule.pageEntriesError({})).toBeNil()
		end)
		ItFunction("SHOULD reject non-arrays and non-object entries", function()
			-- upvalues: ExpectFunction (upval), PreviewPayloadModule (upval)
			ExpectFunction(PreviewPayloadModule.pageEntriesError(3)).toBe("Page entries must be a JSON array of { pageEntry, inputData }")
			ExpectFunction(PreviewPayloadModule.pageEntriesError({
				a = {
					inputData = nil,
					pageEntry = { robloxComponent = "A", identifier = "p" }
				}
			})).toBe("Page entries must be a JSON array of { pageEntry, inputData }")
			ExpectFunction(PreviewPayloadModule.pageEntriesError({
				{
					inputData = nil,
					pageEntry = { robloxComponent = "A", identifier = "p" }
				},
				true
			})).toBe("Page entry 2 must be an object with pageEntry and inputData")
		end)
	end)
	DescribeFunction("assemble", function()
		-- upvalues: ItFunction (upval), Grid (upval), PreviewPayloadModule (upval), listSchema (upval), ExpectFunction (upval)
		ItFunction("SHOULD decode entries, mirror kind, and alias templates under referencing RCTs", function()
			-- upvalues: Grid (upval), PreviewPayloadModule (upval), listSchema (upval), ExpectFunction (upval)
			local AssembleResult = PreviewPayloadModule.assemble({
				schemas = { page = listSchema("Grid"), grid = Grid },
				rctMap = { Page = "page", Grid = "grid" },
				pageEntries = {
					{
						pageEntry = { robloxComponent = "Page", identifier = "p" },
						inputData = { badgeDetails = { badgeId = "7" } }
					}
				},
				hydrationData = {}
			})
			ExpectFunction(AssembleResult.error).toBeNil()
			local Payload = AssembleResult.payload
			local PageEntry = Payload.page_entries[1]
			ExpectFunction(PageEntry.page_entry.roblox_component).toBe("Page")
			ExpectFunction(PageEntry.kind.type).toBe("badge_details")
			ExpectFunction(PageEntry.input_data.kind).toBe(PageEntry.kind)
			ExpectFunction(Payload.templates.grid.roblox_component).toBe("grid")
			local Count = 0
			
			for _, template in Payload.templates do
				if template.template == Grid then
					Count += 1
				end
			end
			ExpectFunction(Count).toBe(2)
		end)
		ItFunction("SHOULD report unresolved RCTs", function()
			-- upvalues: PreviewPayloadModule (upval), listSchema (upval), ExpectFunction (upval)
			ExpectFunction(PreviewPayloadModule.assemble({
				schemas = { page = listSchema("Missing") },
				rctMap = { Page = "page" },
				pageEntries = {
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Page", identifier = "p" }
					}
				}
			}).unresolvedRcts).toEqual({ "Missing" })
		end)
		ItFunction("SHOULD leave out templates loaded for another selection", function()
			-- upvalues: PreviewPayloadModule (upval), listSchema (upval), Grid (upval), ExpectFunction (upval)
			local AssembleResult = PreviewPayloadModule.assemble({
				schemas = { first = listSchema("OnlyInFirst"), second = Grid },
				rctMap = { First = "first", Second = "second" },
				pageEntries = {
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Second", identifier = "p" }
					}
				}
			})
			ExpectFunction(AssembleResult.unresolvedRcts).toEqual({})
			local List = {}
			ExpectFunction(AssembleResult.error).toBeNil()
			
			for template in AssembleResult.payload.templates do
				table.insert(List, template)
			end
			table.sort(List)
			ExpectFunction(List).toEqual({ "preview-rct:Second", "second" })
		end)
		ItFunction("SHOULD put localized literals on the seed payload", function()
			-- upvalues: PreviewPayloadModule (upval), Grid (upval), ExpectFunction (upval)
			local AssembleResult = PreviewPayloadModule.assemble({
				schemas = { page = Grid },
				rctMap = { Page = "page" },
				pageEntries = {
					{
						inputData = nil,
						pageEntry = { robloxComponent = "Page", identifier = "p" }
					}
				},
				localizedLiterals = { a9dc8506 = "Join" }
			})
			ExpectFunction(AssembleResult.error).toBeNil()
			ExpectFunction(AssembleResult.payload.localized_literals).toEqual({ a9dc8506 = "Join" })
		end)
		ItFunction("SHOULD return an error instead of throwing on bad entries", function()
			-- upvalues: ExpectFunction (upval), PreviewPayloadModule (upval)
			ExpectFunction(PreviewPayloadModule.assemble({ schemas = {}, rctMap = {}, pageEntries = {} }).error).toBe("No page entries to seed")
			ExpectFunction(PreviewPayloadModule.assemble({
				schemas = {},
				rctMap = {},
				pageEntries = { { pageEntry = {} } }
			}).error).toMatch("Page entry 1 has no robloxComponent")
		end)
	end)
end)