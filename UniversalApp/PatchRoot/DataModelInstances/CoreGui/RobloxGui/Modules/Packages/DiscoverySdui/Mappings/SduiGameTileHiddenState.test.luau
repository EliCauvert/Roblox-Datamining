local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GuiService = game:GetService("GuiService")
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
local Count = 0
Jest.mock(Parent.AppFocus.createFocusManager, function()
	-- upvalues: Jest (copy), Parent (copy), Tbl (copy), Count (ref)
	local Copy = table.clone((Jest.requireActual(Parent.AppFocus.createFocusManager)))
	
	function Copy.getFocusManager()
		-- upvalues: Tbl (upval), Count (upval)
		return {
			select = function(p1)
				-- upvalues: Tbl (upval)
				table.insert(Tbl, p1)
			end,
			clearSelection = function()
				-- upvalues: Count (upval)
				Count += 1
			end
		}
	end
	
	return Copy
end)
local SduiGameTileHiddenStateModule = require(DiscoverySdui.Mappings.SduiGameTileHiddenState)

local function baseOf(p1)
	return {
		inputs = function(_, p2)
			-- upvalues: p1 (copy)
			return table.clone((p1.props(p2)))
		end,
		configs = function(_, p2)
			-- upvalues: p1 (copy)
			return { undoButtonComponent = p1.props(p2).undoButtonComponent }
		end
	}
end

local Callback = FakeRuntimeHostsModule(AfterEach)

local function createUndo(OnUndoActivated)
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), CreateViewModelParentModule (copy), SduiGameTileHiddenStateModule (copy), baseOf (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ParentRef = { current = nil }
	local config = {
		props = function()
			-- upvalues: OnUndoActivated (copy), ParentRef (copy)
			return {
				onUndoActivated = OnUndoActivated,
				parentRef = ParentRef,
				undoButtonComponent = {
					componentType = "Probe",
					props = {},
					analyticsContext = {}
				}
			}
		end,
		sduiContext = function()
			return {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		end,
		nested = function()
			return nil
		end
	}
	local PropsResult = SduiGameTileHiddenStateModule.create(config, (baseOf(config))).slotNodes(ViewModelParentModule, config).undoButtonComponent(false).props(false)
	
	return PropsResult.onActivated, PropsResult.buttonRef, ParentRef, ViewModelParentModule2
end

DescribeFunction("GameTileHiddenState wrapper", function()
	-- upvalues: ItFunction (copy), Tbl (copy), Count (ref), createUndo (copy), ExpectFunction (copy), GuiService (copy)
	ItFunction("SHOULD leave the selection alone after the tile unmounts, still running the server's undo", function()
		-- upvalues: Tbl (upval), Count (upval), createUndo (upval), ExpectFunction (upval)
		table.clear(Tbl)
		Count = 0
		local Count1 = 0
		local Undo, Undo2, _, Undo4 = createUndo(function()
			-- upvalues: Count1 (ref)
			Count1 += 1
		end)
		Undo2.current = nil
		Undo()
		local Frame = Instance.new("Frame")
		Undo2.current = Frame
		Undo()
		Frame:Destroy()
		ExpectFunction(Count1).toBe(2)
		ExpectFunction(Tbl).toEqual({})
		ExpectFunction(Count).toBe(0)
		Undo4()
	end)
	ItFunction("SHOULD select the tile after the undo when the button in the game had the selection", function()
		-- upvalues: Tbl (upval), Count (upval), createUndo (upval), GuiService (upval), ExpectFunction (upval)
		table.clear(Tbl)
		Count = 0
		local Undo, Undo2, Undo3, Undo4 = createUndo(function() end)
		local Button = Instance.new("TextButton")
		Button.Parent = script:FindFirstAncestorWhichIsA("ScreenGui")
		local Frame = Instance.new("Frame")
		Undo2.current = Button
		Undo3.current = Frame
		GuiService.SelectedCoreObject = Button
		Undo()
		ExpectFunction(Tbl).toEqual({})
		task.wait()
		GuiService.SelectedCoreObject = nil
		Button:Destroy()
		ExpectFunction(Tbl).toEqual({ Frame })
		ExpectFunction(Count).toBe(0)
		Undo4()
	end)
end)