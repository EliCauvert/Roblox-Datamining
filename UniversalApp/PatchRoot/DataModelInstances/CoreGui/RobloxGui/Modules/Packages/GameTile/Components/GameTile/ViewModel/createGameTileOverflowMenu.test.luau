local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local SignalsModule = require(Parent.Signals)
local GameTileOverflowMenuTelemetryModule = require(script.Parent.Parent.Parent.Parent.Generated.GameTileOverflowMenuTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallHostWithDisplayFunction = v1.installHostWithDisplay
local Disposers = v1.disposers
local TileInputsFunction = v1.tileInputs
local CreateFunction = v1.create
local UNIVERSEID = v1.UNIVERSE_ID
DescribeFunction("GameTile overflow menu", function()
	-- upvalues: ItFunction (copy), InstallHostWithDisplayFunction (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), Disposers (copy), GameTileOverflowMenuTelemetryModule (copy), ExpectFunction (copy), UNIVERSEID (copy), SignalsModule (copy), CreateFunction (copy), TileInputsFunction (copy), TelemetrySinkCheckModule (copy), Parent (copy)
	ItFunction("SHOULD report the overflow menu's opens and closes, and close it silently on a hide and a detach", function()
		-- upvalues: InstallHostWithDisplayFunction (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), Disposers (upval), GameTileOverflowMenuTelemetryModule (upval), ExpectFunction (upval), UNIVERSEID (upval), SignalsModule (upval), CreateFunction (upval), TileInputsFunction (upval), TelemetrySinkCheckModule (upval), Parent (upval)
		local InstallHostWithDisplayResult, InstallHostWithDisplayResult2 = InstallHostWithDisplayFunction(nil)
		local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = InstallHostWithDisplayResult2
		})
		table.insert(Disposers, function()
			-- upvalues: AppShellModule (copy), InstallHostWithDisplayResult2 (copy)
			AppShellModule.destroy()
			InstallHostWithDisplayResult2.destroy()
		end)
		
		local function menuActions()
			-- upvalues: InstallHostWithDisplayResult (copy), GameTileOverflowMenuTelemetryModule (upval), ExpectFunction (upval), UNIVERSEID (upval)
			local ActionTypes = {}
			
			for _, value in InstallHostWithDisplayResult.recorded.telemetry do
				if value.config.eventName == GameTileOverflowMenuTelemetryModule.eventNames.gameTileOverflowMenuAction then
					local CustomFields = value.data.customFields
					ExpectFunction(CustomFields.universeId).toBe(UNIVERSEID)
					ExpectFunction(CustomFields.sortId).toBe("collection-1")
					ExpectFunction(value.data.eventContext).toBe("Charts")
					table.insert(ActionTypes, CustomFields.actionType)
				end
			end
			return ActionTypes
		end
		
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local CreateResult = CreateFunction(TileInputsFunction({ collectionId = "collection-1", isFeedbackEnabled = true }), { tethered = AppShellModule.tethered, attached = Signal })
		TelemetrySinkCheckModule.markInput()
		CreateResult.onTouchLongPress()
		TelemetrySinkCheckModule.markInput()
		ExpectFunction(AppShellModule.commands.handleBackButton()).toBe(true)
		ExpectFunction((menuActions())).toEqual({
			"GameTileOverflowMenuOpened",
			"GameTileOverflowMenuClosed"
		})
		TelemetrySinkCheckModule.markInput()
		CreateResult.onTouchLongPress()
		local Collection1 = require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("collection-1")
		Collection1.setGameHidden(UNIVERSEID, true)
		ExpectFunction(CreateResult.isHidden(false)).toBe(true)
		task.wait()
		TelemetrySinkCheckModule.markInput()
		ExpectFunction(AppShellModule.commands.handleBackButton()).toBe(false)
		Collection1.setGameHidden(UNIVERSEID, false)
		ExpectFunction(CreateResult.isHidden(false)).toBe(false)
		TelemetrySinkCheckModule.markInput()
		CreateResult.onTouchLongPress()
		Signal2(false)
		TelemetrySinkCheckModule.markInput()
		ExpectFunction(AppShellModule.commands.handleBackButton()).toBe(false)
		ExpectFunction((menuActions())).toEqual({
			"GameTileOverflowMenuOpened",
			"GameTileOverflowMenuClosed",
			"GameTileOverflowMenuOpened",
			"GameTileOverflowMenuOpened"
		})
	end)
	ItFunction("SHOULD close silently through the menu controller it hands the overflow node (an unmount sends no Closed)", function()
		-- upvalues: InstallHostWithDisplayFunction (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), Disposers (upval), CreateFunction (upval), TileInputsFunction (upval), SignalsModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), GameTileOverflowMenuTelemetryModule (upval)
		local InstallHostWithDisplayResult, InstallHostWithDisplayResult2 = InstallHostWithDisplayFunction(nil)
		local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = InstallHostWithDisplayResult2
		})
		table.insert(Disposers, function()
			-- upvalues: AppShellModule (copy), InstallHostWithDisplayResult2 (copy)
			AppShellModule.destroy()
			InstallHostWithDisplayResult2.destroy()
		end)
		local CreateResult = CreateFunction(TileInputsFunction({ collectionId = "collection-1", isFeedbackEnabled = true }), {
			tethered = AppShellModule.tethered,
			attached = SignalsModule.createSignal(true)
		})
		TelemetrySinkCheckModule.markInput()
		CreateResult.onTouchLongPress()
		local OverflowMenuResult = CreateResult.overflowMenu(false)
		ExpectFunction(OverflowMenuResult).never.toBeNil()
		ExpectFunction(OverflowMenuResult.menu.isOpen(false)).toBe(true)
		OverflowMenuResult.menu.closeSilently()
		ExpectFunction(OverflowMenuResult.menu.isOpen(false)).toBe(false)
		local ActionTypes = {}
		
		for _, value in InstallHostWithDisplayResult.recorded.telemetry do
			if value.config.eventName == GameTileOverflowMenuTelemetryModule.eventNames.gameTileOverflowMenuAction then
				table.insert(ActionTypes, value.data.customFields.actionType)
			end
		end
		ExpectFunction(ActionTypes).toEqual({ "GameTileOverflowMenuOpened" })
	end)
end)