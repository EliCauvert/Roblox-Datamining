-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CorePackages = game:GetService("CorePackages")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local InputDebugTableModule = require(script.Parent.InputDebugTable)
local InputDebugUtilsModule = require(script.Parent.InputDebugUtils)
local InputDebugConstantsModule = require(script.Parent.InputDebugConstants)
local Root = FoundationModule.Accordion.Root
local Item = FoundationModule.Accordion.Item
local Text = FoundationModule.Text
local View = FoundationModule.View

local function section(Id, LayoutOrder, p1)
	-- upvalues: ReactModule (copy), Item (copy)
	return ReactModule.createElement(Item, {
		isExpanded = true,
		id = Id,
		text = Id,
		LayoutOrder = LayoutOrder
	}, p1)
end

return function(p1)
	-- upvalues: InputDebugUtilsModule (copy), ReactModule (copy), Root (copy), View (copy), Text (copy), InputDebugTableModule (copy), InputDebugConstantsModule (copy), Item (copy)
	local InspectionDisplay = InputDebugUtilsModule.buildInspectionDisplay(p1.keys, p1.mice, p1.gamepads)
	
	return ReactModule.createElement(Root, nil, {
		Keyboard = ReactModule.createElement(Item, {
			id = "Keyboard State",
			text = "Keyboard State",
			isExpanded = true,
			LayoutOrder = 1
		}, {
			Body = ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, {
				KeysPressed = ReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-label-medium text-align-x-left content-emphasis",
					LayoutOrder = 1,
					Text = InspectionDisplay.keysPressed
				}),
				KeyTable = ReactModule.createElement(InputDebugTableModule, {
					layoutOrder = 2,
					headers = InspectionDisplay.keyHeaders,
					cellWidths = InputDebugConstantsModule.KeyCellWidths,
					rows = InspectionDisplay.keyRows,
					emptyText = InspectionDisplay.keyEmptyText
				})
			})
		}),
		Mouse = ReactModule.createElement(Item, {
			id = "Mouse State",
			text = "Mouse State",
			isExpanded = true,
			LayoutOrder = 2
		}, {
			MouseTable = ReactModule.createElement(InputDebugTableModule, {
				headers = InspectionDisplay.mouseHeaders,
				cellWidths = InputDebugConstantsModule.MouseCellWidths,
				rows = InspectionDisplay.mouseRows,
				emptyText = InspectionDisplay.miceEmptyText
			})
		}),
		Gamepad = ReactModule.createElement(Item, {
			id = "Gamepad State",
			text = "Gamepad State",
			isExpanded = true,
			LayoutOrder = 3
		}, {
			GamepadTable = ReactModule.createElement(InputDebugTableModule, {
				headers = InspectionDisplay.gamepadHeaders,
				cellWidths = InputDebugConstantsModule.GamepadCellWidths,
				rows = InspectionDisplay.gamepadRows,
				emptyText = InspectionDisplay.gamepadsEmptyText
			})
		})
	})
end