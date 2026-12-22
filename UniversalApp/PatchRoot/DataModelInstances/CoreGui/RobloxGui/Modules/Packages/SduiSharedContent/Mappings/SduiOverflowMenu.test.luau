local JestGlobalsModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.Dev.JestGlobals)
local SduiOverflowMenuModule = require(script.Parent.SduiOverflowMenu)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it

local function UNTRACKED(_)
	return function() end
end

local function _(p1)
	return {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end
	}
end

local Items = { { text = "Share" } }
ItFunction("SHOULD hand the menu the width's X as its UDim", function()
	-- upvalues: SduiOverflowMenuModule (copy), Items (copy), UNTRACKED (copy), ExpectFunction (copy)
	local config = { items = Items, menuWidth = UDim2.new(0.5, 40, 1, 7) }
	local InputsResult = SduiOverflowMenuModule.inputs({
		props = function()
			-- upvalues: config (copy)
			return config
		end
	}, UNTRACKED)
	ExpectFunction(InputsResult).never.toBeNil()
	ExpectFunction(InputsResult.menuWidth).toEqual(UDim.new(0.5, 40))
end)
ItFunction("SHOULD leave the width unset when the server sends none", function()
	-- upvalues: SduiOverflowMenuModule (copy), Items (copy), UNTRACKED (copy), ExpectFunction (copy)
	local config = { items = Items }
	ExpectFunction(SduiOverflowMenuModule.inputs({
		props = function()
			-- upvalues: config (copy)
			return config
		end
	}, UNTRACKED).menuWidth).toBeNil()
end)