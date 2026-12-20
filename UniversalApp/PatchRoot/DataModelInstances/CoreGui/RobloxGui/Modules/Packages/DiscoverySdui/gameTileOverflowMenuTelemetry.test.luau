local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GameTileOverflowMenuTelemetryModule = require(Parent.GameTile.Generated.GameTileOverflowMenuTelemetry)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local GameTileOverflowMenuTelemetryModule1 = require(DiscoverySdui.gameTileOverflowMenuTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function run(ActionParams)
	-- upvalues: Callback (copy), TelemetrySinkCheckModule (copy), GameTileOverflowMenuTelemetryModule1 (copy), GameTileOverflowMenuTelemetryModule (copy)
	local CallbackResult = Callback()
	local config = { appPage = "Home", dependencies = {} }
	local config1 = { actionParams = ActionParams }
	TelemetrySinkCheckModule.markInput()
	GameTileOverflowMenuTelemetryModule1(config1, nil, config)
	local List = {}
	
	for _, value in CallbackResult.recorded.telemetry do
		local Data = value.data
		
		if value.config.eventName == GameTileOverflowMenuTelemetryModule.gameTileOverflowMenuActionConfig().eventName and Data ~= nil and Data.customFields ~= nil then
			table.insert(List, { fields = Data.customFields, context = Data.eventContext })
		end
	end
	return List
end

DescribeFunction("GameTileOverflowMenu telemetry handler", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy)
	ItFunction("SHOULD send the activated item with the game, the collection and the available items", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult = run({
			menuItemId = "hide",
			universeId = "7",
			collectionId = "c1"
		})
		ExpectFunction(#RunResult).toBe(1)
		local Fields = RunResult[1].fields
		ExpectFunction(Fields.actionType).toBe("GameTileOverflowMenuItemActivated")
		ExpectFunction(Fields.menuItem).toBe("hide")
		ExpectFunction(Fields.availableMenuItems).toBe("hide")
		ExpectFunction(Fields.universeId).toBe("7")
		ExpectFunction(Fields.sortId).toBe("c1")
		ExpectFunction(RunResult[1].context).toBe("Home")
	end)
	ItFunction("SHOULD send an empty universe id when none is given", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult = run({ menuItemId = "hide", contentType = "AdLink" })
		ExpectFunction(#RunResult).toBe(1)
		local Fields = RunResult[1].fields
		ExpectFunction(Fields.universeId).toBe("")
		ExpectFunction(Fields.contentType).toBe("AdLink")
	end)
	ItFunction("SHOULD send no universe id for an item that is not an AdLink and names none, as lua-apps does", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		for _, value in {
			{ menuItemId = "hide" },
			{ menuItemId = "hide", contentType = "Game" }
		} do
			local RunResult = run(value)
			ExpectFunction(#RunResult).toBe(1)
			ExpectFunction(RunResult[1].fields.universeId).toBeNil()
		end
	end)
	ItFunction("SHOULD send nothing without a menu item id", function()
		-- upvalues: ExpectFunction (upval), run (upval)
		ExpectFunction(#run({ universeId = "7" })).toBe(0)
		ExpectFunction(#run({ menuItemId = "" })).toBe(0)
	end)
end)