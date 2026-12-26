-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local CryoModule = require(VirtualEvents.Parent.Cryo)
local ReactModule = require(VirtualEvents.Parent.React)
local UIBloxModule = require(VirtualEvents.Parent.UIBlox)
local UseLocalizationFunction = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local EventHostNameModule = require(VirtualEvents.Components.EventHostName)
local _ = require(VirtualEvents.Parent.VirtualEventsState)
local FoundationModule = require(VirtualEvents.Parent.Foundation)
local UseCursorFunction = FoundationModule.Hooks.useCursor
local Cell = UIBloxModule.App.Table.Cell
local CellHeadDetail = UIBloxModule.App.Table.CellHeadDetail
local CellTailDescription = UIBloxModule.App.Table.CellTailDescription
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local Config = { size = UDim2.new(1, 0, 0, 52) }

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseStyleFunction (copy), UseLocalizationFunction (copy), UseCursorFunction (copy), FoundationModule (copy), ReactModule (copy), Cell (copy), CellHeadDetail (copy), CellTailDescription (copy), EventHostNameModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local UseStyleResult = UseStyleFunction()
	local UseLocalizationResult = UseLocalizationFunction({ hostedBy = "Feature.VirtualEvents.HostedByLabel" })
	
	return ReactModule.createElement(Cell, {
		userInteractionEnabled = true,
		horizontalPadding = 0,
		layoutWraps = true,
		selectionCursor = UseCursorFunction(FoundationModule.Enums.CursorType.RoundedRect),
		size = JoinResult.size,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: JoinResult (ref)
			if JoinResult.onActivated then
				JoinResult.onActivated(JoinResult.host)
			end
		end, { JoinResult }),
		head = ReactModule.createElement(CellHeadDetail, {
			labelText = UseLocalizationResult.hostedBy,
			labelTextColor = UseStyleResult.Theme.TextDefault,
			labelTextFont = UseStyleResult.Font.Body
		}),
		tail = ReactModule.createElement(CellTailDescription, {
			text = "",
			showArrow = true,
			renderTextOverride = function()
				-- upvalues: ReactModule (upval), EventHostNameModule (upval), JoinResult (ref)
				return ReactModule.createElement(EventHostNameModule, { host = JoinResult.host })
			end
		})
	})
end