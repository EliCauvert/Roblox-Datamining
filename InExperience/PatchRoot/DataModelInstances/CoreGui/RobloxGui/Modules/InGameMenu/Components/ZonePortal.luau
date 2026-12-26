-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependenciesModule = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependenciesModule.Roact
local RoactRodux = InGameMenuDependenciesModule.RoactRodux
local T = InGameMenuDependenciesModule.t
local UIBlox = InGameMenuDependenciesModule.UIBlox
local FoundationModule = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local WithCursorMigration = if FFlagCoreUiMigrateUIBloxToFoundation then FoundationModule.UNSTABLE.withCursorMigration else UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorType = if FFlagCoreUiMigrateUIBloxToFoundation then FoundationModule.Enums.CursorType else UIBlox.App.SelectionImage.CursorKind
local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Resources.Constants)
local DirectionModule = require(Parent.Enums.Direction)
local SetCurrentZoneModule = require(Parent.Actions.SetCurrentZone)
local PortalSize = ConstantsModule.Zone.PortalSize
local Map = {
	[DirectionModule.Up] = {
		size = UDim2.new(1, 0, 0, PortalSize),
		position = UDim2.new(0, 0, 0, 0)
	},
	[DirectionModule.Down] = {
		size = UDim2.new(1, 0, 0, PortalSize),
		position = UDim2.new(0, 0, 1, -PortalSize)
	},
	[DirectionModule.Left] = {
		size = UDim2.new(0, PortalSize, 1, 0),
		position = UDim2.new(0, 0, 0, 0)
	},
	[DirectionModule.Right] = {
		size = UDim2.new(0, PortalSize, 1, 0),
		position = UDim2.new(1, -PortalSize, 0, 0)
	}
}
local ZonePortal = Roact.PureComponent:extend("ZonePortal")
ZonePortal.validateProps = T.strictInterface({
	targetZone = T.number,
	direction = DirectionModule.isEnumValue,
	setCurrentZone = T.optional(T.callback)
})

function ZonePortal.render(p1)
	-- upvalues: Map (copy), WithCursorMigration (copy), Roact (copy), CursorType (copy)
	local Entry = Map[p1.props.direction]
	
	return WithCursorMigration(function(Callback)
		-- upvalues: Roact (upval), Entry (copy), CursorType (upval), p1 (copy)
		return Roact.createElement("Frame", {
			Size = Entry.size,
			Position = Entry.position,
			BackgroundTransparency = 1,
			Selectable = true,
			ZIndex = 2147483647,
			SelectionImageObject = Callback(CursorType.Invisible),
			[Roact.Event.SelectionGained] = function()
				-- upvalues: p1 (upval)
				p1.props.setCurrentZone(p1.props.targetZone)
			end
		})
	end)
end

return (RoactRodux.UNSTABLE_connect2(nil, function(Callback)
	-- upvalues: SetCurrentZoneModule (copy)
	return {
		setCurrentZone = function(p1)
			-- upvalues: Callback (copy), SetCurrentZoneModule (upval)
			return Callback(SetCurrentZoneModule(p1))
		end
	}
end)(ZonePortal))