local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local JestGlobalsModule = require(DiscoverySdui.Parent.Dev.JestGlobals)
local SduiGameTileActiveFriendsFooterModule = require(DiscoverySdui.Mappings.SduiGameTileActiveFriendsFooter)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function nodeOf(p1)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		sduiContext = function()
			return nil
		end
	}
end

DescribeFunction("SduiGameTileActiveFriendsFooter inputs", function()
	-- upvalues: ItFunction (copy), SduiGameTileActiveFriendsFooterModule (copy), nodeOf (copy), ExpectFunction (copy)
	ItFunction("SHOULD pass the builder's automaticSize enum through", function()
		-- upvalues: SduiGameTileActiveFriendsFooterModule (upval), nodeOf (upval), ExpectFunction (upval)
		ExpectFunction(SduiGameTileActiveFriendsFooterModule.inputs(nodeOf({ automaticSize = Enum.AutomaticSize.XY }), function()
			return nil
		end).automaticSize).toBe(Enum.AutomaticSize.XY)
	end)
	ItFunction("SHOULD leave automaticSize unset when the server sends none", function()
		-- upvalues: SduiGameTileActiveFriendsFooterModule (upval), nodeOf (upval), ExpectFunction (upval)
		ExpectFunction(SduiGameTileActiveFriendsFooterModule.inputs(nodeOf({}), function()
			return nil
		end).automaticSize).toBeNil()
	end)
end)