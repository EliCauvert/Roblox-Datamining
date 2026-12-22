local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ParsePymkItemsModule = require(script.Parent.parsePymkItems)
DescribeFunction("parsePymkItems", function()
	-- upvalues: ItFunction (copy), ParsePymkItemsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD normalize ranked decoded recommendation inputs", function()
		-- upvalues: ParsePymkItemsModule (upval), ExpectFunction (upval)
		ExpectFunction((ParsePymkItemsModule({
			{ item_id = "123", has_pending_friend_request = true },
			{
				item_id = "contact-1",
				has_pending_friend_request = false
			}
		}))).toEqual({
			{ id = "123", rank = 1, hasPendingFriendRequest = true },
			{
				id = "contact-1",
				rank = 2,
				hasPendingFriendRequest = false
			}
		})
	end)
	ItFunction("SHOULD unwrap typed literal items", function()
		-- upvalues: ParsePymkItemsModule (upval), ExpectFunction (upval)
		ExpectFunction((ParsePymkItemsModule({ items = { { item_id = "456" } } }))).toEqual({
			{ id = "456", rank = 1, hasPendingFriendRequest = false }
		})
	end)
	ItFunction("SHOULD skip malformed entries without changing later source ranks", function()
		-- upvalues: ParsePymkItemsModule (upval), ExpectFunction (upval)
		ExpectFunction((ParsePymkItemsModule({ {}, { item_id = "" }, { item_id = "contact-3" } }))).toEqual({
			{
				id = "contact-3",
				rank = 3,
				hasPendingFriendRequest = false
			}
		})
	end)
	ItFunction("SHOULD return nil for a non-table value", function()
		-- upvalues: ExpectFunction (upval), ParsePymkItemsModule (upval)
		ExpectFunction(ParsePymkItemsModule("invalid")).toBeNil()
	end)
end)