local JestGlobalsModule = require(script:FindFirstAncestor("SduiPage").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AddSduiProtocolFieldsModule = require(script.Parent.addSduiProtocolFields)
DescribeFunction("addSduiProtocolFields", function()
	-- upvalues: ItFunction (copy), AddSduiProtocolFieldsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD add the page entry's token, template map and capabilities to the page's fields", function()
		-- upvalues: AddSduiProtocolFieldsModule (upval), ExpectFunction (upval)
		local Pagination = {
			requestField = "feed_page_token",
			token = { pageEntry = "feed", field = "next_page_token" }
		}
		local t = {}
		local AddSduiProtocolFieldsResult = AddSduiProtocolFieldsModule.addSduiProtocolFields({
			enableTemplateCache = true,
			clientCapabilities = true,
			pagination = Pagination
		}, {
			systemInfo = function()
				return {}
			end,
			cachedTemplateIds = function()
				return { Tile = "t1" }
			end,
			clientCapabilities = function()
				-- upvalues: t (copy)
				return t
			end
		}, { session_id = "s" }, (AddSduiProtocolFieldsModule.readNextPageToken({
			page_entries = {
				{
					page_entry = { identifier = "other" },
					input_data = { kind = { value = { next_page_token = "no" } } }
				},
				{
					page_entry = { identifier = "feed" },
					input_data = { kind = { value = { next_page_token = "p2" } } }
				}
			}
		}, Pagination.token)))
		ExpectFunction(AddSduiProtocolFieldsResult.feed_page_token).toBe("p2")
		ExpectFunction(AddSduiProtocolFieldsResult.session_id).toBe("s")
		ExpectFunction(AddSduiProtocolFieldsResult.cached_roblox_component_to_template_id.Tile).toBe("t1")
		ExpectFunction(AddSduiProtocolFieldsResult.client_capabilities).toBe(t)
		ExpectFunction(AddSduiProtocolFieldsModule.readNextPageToken({ page_entries = {} }, Pagination.token)).toBeNil()
	end)
end)