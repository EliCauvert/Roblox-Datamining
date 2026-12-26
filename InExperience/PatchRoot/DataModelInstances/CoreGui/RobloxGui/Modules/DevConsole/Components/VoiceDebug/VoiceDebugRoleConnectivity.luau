-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local CellLabelModule = require(script.Parent.Parent.Parent.Components.CellLabel)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleDerivedModule = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleHeaderCellModule = require(script.Parent.VoiceDebugRoleHeaderCell)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local ConnectionState = VoiceDebugRoleConstantsModule.ConnectionState
local Text = VoiceDebugRoleConstantsModule.Text
local _UDim = UDim.new(VoiceDebugRoleConstantsModule.LABEL_COL_SCALE, 0)
local _UDim1 = UDim.new(VoiceDebugRoleConstantsModule.LEG_COL_SCALE, 0)
local Map = {
	[ConnectionState.Connected] = ConstantsModule.Color.HoverGreen,
	[ConnectionState.Connecting] = ConstantsModule.Color.WarningYellow,
	[ConnectionState.Reconnecting] = ConstantsModule.Color.WarningYellow,
	[ConnectionState.Disconnected] = ConstantsModule.Color.ErrorRed
}

local function orUnknown(ConnectionStateFromIceResult) --[[ Line: 30 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Text (copy)
	return if ConnectionStateFromIceResult == nil or ConnectionStateFromIceResult == "" then Text.Unknown else ConnectionStateFromIceResult
end

local function StatusCell(p1)
	-- upvalues: VoiceDebugRoleConstantsModule (copy), RoactModule (copy), ConstantsModule (copy), CellLabelModule (copy)
	local NewStatusDotSize = VoiceDebugRoleConstantsModule.STATUS_DOT_SIZE + VoiceDebugRoleConstantsModule.STATUS_DOT_GAP
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = p1.size,
		Position = p1.pos
	}, {
		Dot = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, VoiceDebugRoleConstantsModule.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, VoiceDebugRoleConstantsModule.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, VoiceDebugRoleConstantsModule.STATUS_DOT_SIZE, 0, VoiceDebugRoleConstantsModule.STATUS_DOT_SIZE),
			BackgroundColor3 = p1.color or ConstantsModule.Color.UnselectedGray
		}, {
			Corner = RoactModule.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
		}),
		Value = RoactModule.createElement(CellLabelModule, {
			text = p1.text,
			size = UDim2.new(1, -NewStatusDotSize, 1, 0),
			pos = UDim2.new(0, NewStatusDotSize, 0, 0)
		})
	})
end

local function LegRow(p1)
	-- upvalues: RoactModule (copy), VoiceDebugRoleConstantsModule (copy), CellLabelModule (copy), _UDim (copy), Text (copy), _UDim1 (copy), orUnknown (copy)
	local CreateElementFunction1 = RoactModule.createElement
	local Properties = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT),
		LayoutOrder = p1.layoutOrder
	}
	local CreateElementFunction = RoactModule.createElement
	local Publish = p1.publish
	local Data = {
		text = orUnknown(Publish),
		size = UDim2.new(_UDim1, UDim.new(1, 0)),
		pos = UDim2.new(_UDim, UDim.new(0, 0))
	}
	local Subscribe = p1.subscribe
	
	return CreateElementFunction1("Frame", Properties, {
		Label = RoactModule.createElement(CellLabelModule, {
			text = p1.label,
			size = UDim2.new(_UDim, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd
		}),
		Publish = CreateElementFunction(CellLabelModule, Data),
		Subscribe = RoactModule.createElement(CellLabelModule, {
			text = orUnknown(Subscribe),
			size = UDim2.new(_UDim1, UDim.new(1, 0)),
			pos = UDim2.new(_UDim + _UDim1, UDim.new(0, 0))
		})
	})
end

local function TransportTable(p1)
	-- upvalues: Text (copy), RoactModule (copy), CellLabelModule (copy), VoiceDebugRoleConstantsModule (copy), VoiceDebugRoleHeaderCellModule (copy), _UDim1 (copy), _UDim (copy), LegRow (copy), VoiceDebugRoleDerivedModule (copy)
	local Connectivity = p1.connectivity
	local Text1 = if Connectivity.rebootCount == nil then nil else tostring(Connectivity.rebootCount)
	local Formatted = if Connectivity.timeToConnectedMs and Connectivity.timeToConnectedMs > 0 then string.format(Text.TimeToConnectedFormat, Connectivity.timeToConnectedMs) else nil
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = p1.layoutOrder
	}, {
		UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Title = RoactModule.createElement(CellLabelModule, {
			bold = true,
			layoutOrder = 1,
			text = Text.TransportTitle,
			size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT),
			pos = UDim2.new()
		}),
		Header = RoactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT)
		}, {
			Publish = RoactModule.createElement(VoiceDebugRoleHeaderCellModule, {
				text = Text.PublishHeader,
				size = UDim2.new(_UDim1, UDim.new(1, 0)),
				pos = UDim2.new(_UDim, UDim.new(0, 0))
			}),
			Subscribe = RoactModule.createElement(VoiceDebugRoleHeaderCellModule, {
				text = Text.SubscribeHeader,
				size = UDim2.new(_UDim1, UDim.new(1, 0)),
				pos = UDim2.new(_UDim + _UDim1, UDim.new(0, 0))
			})
		}),
		Restarts = RoactModule.createElement(LegRow, {
			layoutOrder = 3,
			label = Text.IceRestartsLabel,
			publish = Text1,
			subscribe = Text1
		}),
		TimeToConnected = RoactModule.createElement(LegRow, {
			layoutOrder = 4,
			label = Text.TimeToConnectedLabel,
			publish = Formatted,
			subscribe = Formatted
		}),
		ConnectionPath = RoactModule.createElement(LegRow, {
			layoutOrder = 5,
			label = Text.ConnectionPathLabel,
			publish = VoiceDebugRoleDerivedModule.candidatePathFromPair(Connectivity.selectedCandidatePairLocalTypePublish, Connectivity.selectedCandidatePairRemoteTypePublish),
			subscribe = VoiceDebugRoleDerivedModule.candidatePathFromPair(Connectivity.selectedCandidatePairLocalTypeSubscribe, Connectivity.selectedCandidatePairRemoteTypeSubscribe)
		})
	})
end

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleDerivedModule (copy), RoactModule (copy), CollapsibleSectionModule (copy), Text (copy), VoiceDebugRoleConstantsModule (copy), CellLabelModule (copy), _UDim (copy), StatusCell (copy), Map (copy), VoiceDebugViewerRoleModule (copy), TransportTable (copy), orUnknown (copy)
	if ShouldShowVoiceDebugRoleViewsModule() then
		local Connectivity = p1.connectivity or {}
		local ViewerRole = p1.viewerRole
		local ConnectionStateFromIceResult = VoiceDebugRoleDerivedModule.connectionStateFromIce(Connectivity.iceConnectionStatePublish, Connectivity.iceConnectionStateSubscribe)
		
		return RoactModule.createElement(CollapsibleSectionModule, {
			title = Text.ConnectivityTitle,
			layoutOrder = p1.layoutOrder
		}, {
			VoiceConnection = RoactModule.createElement("Frame", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT)
			}, {
				Label = RoactModule.createElement(CellLabelModule, {
					text = Text.VoiceConnectionLabel,
					size = UDim2.new(_UDim, UDim.new(1, 0)),
					pos = UDim2.new(0, 0, 0, 0)
				}),
				State = RoactModule.createElement(StatusCell, {
					text = orUnknown(ConnectionStateFromIceResult),
					color = ConnectionStateFromIceResult and Map[ConnectionStateFromIceResult],
					size = UDim2.new(UDim.new(1, 0) - _UDim, UDim.new(1, 0)),
					pos = UDim2.new(_UDim, UDim.new(0, 0))
				})
			}),
			Transport = if ViewerRole == VoiceDebugViewerRoleModule.Creator then RoactModule.createElement(TransportTable, { layoutOrder = 2, connectivity = Connectivity }) else nil
		})
	else
		return nil
	end
end