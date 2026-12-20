local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local SduiProtobufResponseHelpersModule = require(script.Parent.SduiProtobufResponseHelpers)

local function parseEntry(Surfacing)
	-- upvalues: SduiProtobufResponseHelpersModule (copy)
	return SduiProtobufResponseHelpersModule.parsePageEntriesFromResponse({
		page_entries = {
			{
				page_entry = {
					roblox_component = "Root",
					identifier = "",
					title = "",
					surfacing = Surfacing
				}
			}
		}
	})[1]
end

DescribeFunction("parsePageEntriesFromResponse surfacing", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), ItFunction (copy), parseEntry (copy), ExpectFunction (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback({})
	end)
	ItFunction("SHOULD surface full_page.list_content with every key camelCased", function()
		-- upvalues: parseEntry (upval), ExpectFunction (upval)
		local ParseEntryResult = parseEntry({
			kind = {
				type = "full_page",
				value = {
					content_top_padding = 8,
					list_content = {
						items_prop = "feedItems",
						item_gap_prop = "gap",
						same_pool_item_gap_prop = "poolGap"
					}
				}
			}
		})
		ExpectFunction(ParseEntryResult.surfacing and ParseEntryResult.surfacing.fullPage).toEqual({
			contentTopPadding = 8,
			listContent = {
				itemsProp = "feedItems",
				itemGapProp = "gap",
				samePoolItemGapProp = "poolGap"
			}
		})
	end)
	ItFunction("SHOULD leave a full page without list_content with no listContent", function()
		-- upvalues: parseEntry (upval), ExpectFunction (upval)
		local ParseEntryResult = parseEntry({
			kind = { type = "full_page", value = { content_top_padding = 8 } }
		})
		ExpectFunction(ParseEntryResult.surfacing and (ParseEntryResult.surfacing.fullPage and ParseEntryResult.surfacing.fullPage.listContent)).toBeNil()
	end)
end)