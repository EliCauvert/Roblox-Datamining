local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
local AddSduiErrorContextFieldsModule = require(script.Parent.addSduiErrorContextFields)
DescribeFunction("addSduiErrorContextFields", function()
	-- upvalues: ItFunction (copy), AddSduiErrorContextFieldsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD copy only node fields into the existing dimensions", function()
		-- upvalues: AddSduiErrorContextFieldsModule (upval), ExpectFunction (upval)
		local config = { name = "Tile", message = "invalid data" }
		local config1 = {
			fullName = "Home.Feed.Tile",
			rctPath = "Feed.Tile",
			templateId = "tile-template",
			name = "OtherName"
		}
		table.freeze(config1)
		AddSduiErrorContextFieldsModule(config, config1)
		ExpectFunction(config).toEqual({
			name = "Tile",
			message = "invalid data",
			fullName = "Home.Feed.Tile",
			rctPath = "Feed.Tile",
			templateId = "tile-template"
		})
	end)
	ItFunction("SHOULD leave dimensions unchanged without node context", function()
		-- upvalues: AddSduiErrorContextFieldsModule (upval), ExpectFunction (upval)
		local config = { name = "Tile", message = "invalid data" }
		AddSduiErrorContextFieldsModule(config, nil)
		ExpectFunction(config).toEqual({ name = "Tile", message = "invalid data" })
	end)
end)