local GameTile = script:FindFirstAncestor("GameTile")
local JestGlobalsModule = require(GameTile.Parent.Dev.JestGlobals)
local ActiveFriendsTextModule = require(GameTile.activeFriendsText)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("activeFriendsText", function()
	-- upvalues: ItFunction (copy), ActiveFriendsTextModule (copy), ExpectFunction (copy)
	local config = {
		textFormatOne = "{name} is playing",
		textFormatTwo = "{name} and {count} other",
		textFormatMany = "{name} and {count} others"
	}
	ItFunction("sorts by name ignoring case and leaves out a user without a name", function()
		-- upvalues: ActiveFriendsTextModule (upval), ExpectFunction (upval)
		local SortFriendsResult = ActiveFriendsTextModule.sortFriends({ "1", "2", "3", "4" }, { ["1"] = "bob", ["2"] = "Alice", ["3"] = "carl" })
		ExpectFunction(SortFriendsResult).toEqual({
			{ userId = "2", displayName = "Alice" },
			{ userId = "1", displayName = "bob" },
			{ userId = "3", displayName = "carl" }
		})
		ExpectFunction(ActiveFriendsTextModule.getDisplayText(SortFriendsResult, ", ", 2)).toBe("Alice, bob")
	end)
	ItFunction("picks the format by count and fills the name and the others", function()
		-- upvalues: ActiveFriendsTextModule (upval), ExpectFunction (upval), config (copy)
		local SortFriendsResult = ActiveFriendsTextModule.sortFriends({ "1", "2", "3" }, { ["1"] = "Ann", ["2"] = "Ben", ["3"] = "Cy" })
		ExpectFunction(ActiveFriendsTextModule.getFormattedText({ SortFriendsResult[1] }, 1, config)).toBe("Ann is playing")
		ExpectFunction(ActiveFriendsTextModule.getFormattedText(SortFriendsResult, 2, config)).toBe("Ann and 1 other")
		ExpectFunction(ActiveFriendsTextModule.getFormattedText(SortFriendsResult, 3, config)).toBe("Ann and 2 others")
	end)
	ItFunction("has no text without friends, a format, or a name to fill", function()
		-- upvalues: ExpectFunction (upval), ActiveFriendsTextModule (upval), config (copy)
		ExpectFunction(ActiveFriendsTextModule.getFormattedText({}, 0, config)).toBeNil()
		ExpectFunction(ActiveFriendsTextModule.getFormattedText({ { userId = "1", displayName = "Ann" } }, 1, {})).toBeNil()
		ExpectFunction(ActiveFriendsTextModule.getFormattedText({}, 1, config)).toBeNil()
	end)
end)