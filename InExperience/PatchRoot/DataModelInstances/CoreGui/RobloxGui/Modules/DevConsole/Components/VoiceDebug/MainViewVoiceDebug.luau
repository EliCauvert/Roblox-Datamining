-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 29.0ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local _ = script.Parent.Parent.Parent.Actions
local Components = script.Parent.Parent.Parent.Components
local DataConsumerModule = require(Components.DataConsumer)
local LineGraphModule = require(Components.LineGraph)
local SparklineModule = require(Components.Sparkline)
local MainViewConnectivityPanelModule = require(script.Parent.MainViewConnectivityPanel)
local MainViewSubscriptionsPanelModule = require(script.Parent.MainViewSubscriptionsPanel)
local MainViewRemoteOperationsPanelModule = require(script.Parent.MainViewRemoteOperationsPanel)
local MainViewClientOperationQueuePanelModule = require(script.Parent.MainViewClientOperationQueuePanel)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = ConstantsModule.GeneralFormatting.MainRowPadding
local LineGraphHeight = ConstantsModule.GeneralFormatting.LineGraphHeight
local UtilAndTabModule = require(Components.UtilAndTab)
local Set = {
	rttMs = true,
	incomingBitrateKbps = true,
	outgoingBitrateKbps = true,
	incomingJitterMs = true,
	outgoingJitterMs = true,
	jitterBufferDelayMs = true,
	incomingLossPercent = true,
	outgoingLossPercent = true
}
local List = { "Connection", "Incoming", "Outgoing" }
local ConvertTimeStampModule = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local VoiceDebugFieldMetaModule = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugFieldDisplayOrderModule = require(script.Parent.VoiceDebugFieldDisplayOrder)
local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.GetFFlagVoiceDebugConsoleV2)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcherModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local InfoBannerModule = require(Components.InfoBanner)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccessModule = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerivedModule = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleConnectivityModule = require(script.Parent.VoiceDebugRoleConnectivity)
local VoiceDebugRoleSubscriptionsModule = require(script.Parent.VoiceDebugRoleSubscriptions)
local VoiceDebugRoleMessageLogModule = require(script.Parent.VoiceDebugRoleMessageLog)
local VoiceDebugRoleClientActivityModule = require(script.Parent.VoiceDebugRoleClientActivity)
local VoiceDebugRoleSwitcherModule = require(script.Parent.VoiceDebugRoleSwitcher)
local FreezeToggleModule = require(script.Parent.FreezeToggle)
local VoiceSourceToggleModule = require(script.Parent.VoiceSourceToggle)
local Set1 = {
	totalConcealmentEvents = true,
	lastPublisherAudioLevelDbov = true,
	lastSubscriberAudioLevelDbov = true
}
local Copy = table.clone(VoiceDebugFieldDisplayOrderModule)

for _, Value in {
	"incomingBitrateKbps", "outgoingBitrateKbps", "outgoingCodec",
	"incomingLossPercent", "totalConcealmentEvents", "lastPublisherAudioLevelDbov",
	"lastSubscriberAudioLevelDbov"
} do
	table.insert(Copy, Value)
end
table.insert(Copy, table.find(Copy, "incomingLossPercent") + 1, "outgoingLossPercent")

local function getX(p1)
	return p1.time
end

local function getY(p1)
	return p1.value
end

local function makeStringFormatY(p1)
	-- upvalues: VoiceDebugFieldMetaModule (copy)
	local Unit = VoiceDebugFieldMetaModule[p1] and VoiceDebugFieldMetaModule[p1].unit
	
	return function(p2): string
		-- upvalues: Unit (copy)
		if Unit then
			return string.format("%.1f %s", p2, Unit)
		else
			return string.format("%.1f", p2)
		end
	end
end

local function getFieldSeverity(p1, p2)
	-- upvalues: VoiceDebugFieldMetaModule (copy)
	return VoiceDebugFieldMetaModule.getFieldSeverity(p1, p2)
end

local function severityColor(FieldSeverity, WarningYellow) --[[ Line: 149 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return if FieldSeverity == "error" then ConstantsModule.Color.ErrorRed elseif FieldSeverity == "warn" then ConstantsModule.Color.WarningYellow elseif FieldSeverity == "ok" then ConstantsModule.Color.HoverGreen else WarningYellow
end

local function formatNumber(p1, p2): string
	-- upvalues: Set (copy)
	if Set[p1] then
		return string.format("%.2f", p2)
	else
		return (tostring(p2))
	end
end

local function formatValue(p1, p2): string
	-- upvalues: VoiceDebugFieldMetaModule (copy), Set (copy)
	if p2 == nil then
		return "—"
	end
	local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[p1]
	local Unit = VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.unit
	local Formatted: string = if Set[p1] then string.format("%.2f", p2) else tostring(p2)
	
	if Unit then
		return string.format("%s %s", Formatted, Unit)
	else
		return Formatted
	end
end

local function formatCardSubCaption(p1, p2): string
	local Formatted: string = p1 and string.format("%.1f", p1.max) or "—"
	
	if p2 then
		return string.format("%s · peak %s%s", p2, Formatted, p2)
	else
		return string.format("peak %s", Formatted)
	end
end

local function formatCardValue(p1, p2): string
	if type(p1) == "number" then
		return string.format("%." .. tostring(p2 or 0) .. "f", p1)
	else
		return "—"
	end
end

local function HealthCard(p1)
	-- upvalues: ConstantsModule (copy), RoactModule (copy), severityColor (copy)
	local Severity = p1.severity
	local Text = ConstantsModule.Color.Text
	
	return RoactModule.createElement("Frame", {
		BorderSizePixel = 0,
		LayoutOrder = p1.layoutOrder,
		Size = UDim2.new(0, 110, 0, 56),
		BackgroundColor3 = ConstantsModule.Color.TextBoxGray
	}, {
		Stroke = RoactModule.createElement("UIStroke", {
			Thickness = 1,
			Transparency = 0.5,
			Color = ConstantsModule.Color.BorderGray,
			BorderStrokePosition = Enum.BorderStrokePosition.Inner
		}),
		Padding = RoactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6)
		}),
		Layout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Caption = RoactModule.createElement("TextLabel", {
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
			Text = p1.caption,
			Font = ConstantsModule.Font.MainWindowHeader,
			TextSize = ConstantsModule.DefaultFontSize.MainWindowHeader,
			TextColor3 = ConstantsModule.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Value = RoactModule.createElement("TextLabel", {
			LayoutOrder = 2,
			TextSize = 18,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20),
			Text = p1.value,
			Font = ConstantsModule.Font.MainWindowBold,
			TextColor3 = severityColor(Severity, Text),
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		SubCaption = RoactModule.createElement("TextLabel", {
			LayoutOrder = 3,
			TextSize = 11,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 12),
			Text = p1.subCaption or "",
			Font = ConstantsModule.Font.MainWindow,
			TextColor3 = ConstantsModule.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Left
		})
	})
end

local MainViewVoiceDebug = RoactModule.PureComponent:extend("MainViewVoiceDebug")

function MainViewVoiceDebug.init(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), RoactModule (copy)
	function p1.onUtilTabHeightChanged(UtilTabHeight)
		-- upvalues: p1 (copy)
		p1:setState({ utilTabHeight = UtilTabHeight })
	end
	
	function p1.onStatsUpdated(Stats)
		-- upvalues: p1 (copy)
		if not p1.state.frozen then
			p1:setState({
				stats = Stats,
				series = p1.props.VoiceDebugData:getSeries(),
				connectivity = p1.props.VoiceDebugData:getConnectivity(),
				subscriptions = p1.props.VoiceDebugData:getSubscriptions(),
				remoteOperations = p1.props.VoiceDebugData:getRemoteOperations(),
				source = p1.props.VoiceDebugData:getSource()
			})
		end
	end
	
	function p1.onSourceChanged(Source)
		-- upvalues: p1 (copy)
		p1.props.VoiceDebugData:setSource(Source)
		p1:setState({
			source = Source,
			stats = p1.props.VoiceDebugData:getCurrentData(),
			series = p1.state.frozen and p1.props.VoiceDebugData:getSeriesSnapshot() or p1.props.VoiceDebugData:getSeries(),
			connectivity = p1.props.VoiceDebugData:getConnectivity(),
			subscriptions = p1.props.VoiceDebugData:getSubscriptions(),
			remoteOperations = p1.props.VoiceDebugData:getRemoteOperations()
		})
	end
	
	function p1.onFreezeToggled()
		-- upvalues: p1 (copy)
		if p1.state.frozen then
			p1:setState({
				frozen = false,
				stats = p1.props.VoiceDebugData:getCurrentData(),
				series = p1.props.VoiceDebugData:getSeries(),
				connectivity = p1.props.VoiceDebugData:getConnectivity(),
				subscriptions = p1.props.VoiceDebugData:getSubscriptions(),
				remoteOperations = p1.props.VoiceDebugData:getRemoteOperations()
			})
		else
			p1:setState({
				frozen = true,
				series = p1.props.VoiceDebugData:getSeriesSnapshot()
			})
		end
	end
	
	function p1.onViewerRoleSelected(ViewerRoleOverride)
		-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (upval), p1 (copy)
		if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then
			p1:setState({ viewerRoleOverride = ViewerRoleOverride })
		end
	end
	
	p1._statsUpdatedConnection = p1.props.VoiceDebugData:Signal():Connect(p1.onStatsUpdated)
	p1.utilRef = RoactModule.createRef()
	p1.state = {
		utilTabHeight = 0,
		frozen = false,
		stats = {},
		series = {},
		connectivity = {},
		subscriptions = {},
		remoteOperations = {},
		source = p1.props.VoiceDebugData:getSource(),
		selectedGraphKeyByGroup = {}
	}
end

function MainViewVoiceDebug.didMount(p1)
	p1:setState({ utilTabHeight = p1.utilRef.current.Size.Y.Offset })
end

function MainViewVoiceDebug.didUpdate(p1)
	local Size = p1.utilRef.current.Size
	
	if Size.Y.Offset ~= p1.state.utilTabHeight then
		p1:setState({ utilTabHeight = Size.Y.Offset })
	end
end

function MainViewVoiceDebug.willUnmount(p1)
	if p1._statsUpdatedConnection then
		p1._statsUpdatedConnection:Disconnect()
		p1._statsUpdatedConnection = nil
	end
end

function MainViewVoiceDebug.onGraphRowClicked(p1, p2)
	-- upvalues: VoiceDebugFieldMetaModule (copy)
	local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[p2]
	local Group = VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.group or p2
	local Copy = table.clone(p1.state.selectedGraphKeyByGroup)
	
	if Copy[Group] == p2 then
		Copy[Group] = nil
	else
		Copy[Group] = p2
	end
	p1:setState({ selectedGraphKeyByGroup = Copy })
end

function MainViewVoiceDebug.renderHealthStrip(p1)
	-- upvalues: RoactModule (copy), MainRowPadding (copy), HealthCard (copy), VoiceDebugFieldMetaModule (copy)
	local Stats = p1.state.stats
	local Series = p1.state.series
	local CreateElementFunction1 = RoactModule.createElement
	local CreateElementFunction2 = RoactModule.createElement
	local RttMs = Stats.rttMs
	local RttMs1 = Series.rttMs
	local Data = {
		layoutOrder = 1,
		caption = "Round-trip",
		value = if type(RttMs) == "number" then string.format("%." .. tostring(2) .. "f", RttMs) else "—",
		severity = VoiceDebugFieldMetaModule.getFieldSeverity("rttMs", Stats.rttMs),
		subCaption = string.format("%s · peak %s%s", "ms", RttMs1 and string.format("%.1f", RttMs1.max) or "—", "ms")
	}
	local CreateElementFunction = RoactModule.createElement
	local IncomingLossPercent = Stats.incomingLossPercent
	local IncomingLossPercent1 = Series.incomingLossPercent
	local Data1 = {
		layoutOrder = 2,
		caption = "Loss in",
		value = if type(IncomingLossPercent) == "number" then string.format("%." .. tostring(1) .. "f", IncomingLossPercent) else "—",
		severity = VoiceDebugFieldMetaModule.getFieldSeverity("incomingLossPercent", Stats.incomingLossPercent),
		subCaption = string.format("%s · peak %s%s", "%", IncomingLossPercent1 and string.format("%.1f", IncomingLossPercent1.max) or "—", "%")
	}
	local IncomingJitterMs = Stats.incomingJitterMs
	local IncomingJitterMs1 = Series.incomingJitterMs
	
	return CreateElementFunction1("Frame", {
		LayoutOrder = 0,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 56)
	}, {
		Layout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, MainRowPadding)
		}),
		RoundTrip = CreateElementFunction2(HealthCard, Data),
		LossIn = CreateElementFunction(HealthCard, Data1),
		JitterIn = RoactModule.createElement(HealthCard, {
			layoutOrder = 3,
			caption = "Jitter in",
			value = if type(IncomingJitterMs) == "number" then string.format("%." .. tostring(2) .. "f", IncomingJitterMs) else "—",
			severity = VoiceDebugFieldMetaModule.getFieldSeverity("incomingJitterMs", Stats.incomingJitterMs),
			subCaption = string.format("%s · peak %s%s", "ms", IncomingJitterMs1 and string.format("%.1f", IncomingJitterMs1.max) or "—", "ms")
		}),
		Streams = RoactModule.createElement(HealthCard, {
			layoutOrder = 4,
			caption = "Streams",
			severity = nil,
			subCaption = "in / out",
			value = string.format("%s / %s", tostring(Stats.incomingStreams or "—"), (tostring(Stats.outgoingStreams or "—")))
		})
	})
end

function MainViewVoiceDebug.getViewerRole(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), VoiceDebugViewerRoleModule (copy)
	if GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then
		return VoiceDebugViewerRoleModule.resolveViewerRole(p1.props.viewerRole, p1.state.viewerRoleOverride)
	else
		return p1.props.viewerRole
	end
end

function MainViewVoiceDebug.isRoleSwitcherVisible(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleConstantsModule (copy)
	local FFlagDevConsoleVoiceDebugRoleSwitcherModule = GetFFlagDevConsoleVoiceDebugRoleSwitcherModule()
	
	if FFlagDevConsoleVoiceDebugRoleSwitcherModule then
		local Count = #VoiceDebugViewerRoleModule.permittedRoles(p1.props.viewerRole)
		FFlagDevConsoleVoiceDebugRoleSwitcherModule = VoiceDebugRoleConstantsModule.MIN_SWITCHABLE_ROLES <= Count
	end
	return FFlagDevConsoleVoiceDebugRoleSwitcherModule
end

function MainViewVoiceDebug.renderRoleSwitcher(p1, LayoutOrder)
	-- upvalues: RoactModule (copy), VoiceDebugRoleSwitcherModule (copy), VoiceDebugViewerRoleModule (copy)
	if p1:isRoleSwitcherVisible() then
		return RoactModule.createElement(VoiceDebugRoleSwitcherModule, {
			tabRole = p1.props.viewerRole,
			selectedRole = VoiceDebugViewerRoleModule.resolveTabRole(p1:getViewerRole()),
			onRoleSelected = p1.onViewerRoleSelected,
			layoutOrder = LayoutOrder
		})
	else
		return nil
	end
end

function MainViewVoiceDebug.isRoleView(ViewerRole)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy)
	return ShouldShowVoiceDebugRoleViewsModule() and VoiceDebugViewerRoleModule.isRoleView(ViewerRole:getViewerRole())
end

function MainViewVoiceDebug.renderRoleHealthStrip(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleDerivedModule (copy), VoiceDebugRoleConstantsModule (copy), RoactModule (copy), MainRowPadding (copy), HealthCard (copy), VoiceDebugFieldMetaModule (copy)
	if not ShouldShowVoiceDebugRoleViewsModule() then
		return nil
	end
	local Stats = p1.state.stats
	local Series = p1.state.series
	local IsViewerRoleMatch = p1:getViewerRole() == VoiceDebugViewerRoleModule.Player
	local RateConnectionQualityResult = VoiceDebugRoleDerivedModule.rateConnectionQuality(Stats)
	local Text = VoiceDebugRoleConstantsModule.Text
	local Data = {
		Layout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, MainRowPadding)
		}),
		Quality = RoactModule.createElement(HealthCard, {
			layoutOrder = 1,
			caption = Text.ConnectionCaption,
			value = RateConnectionQualityResult or Text.Unknown,
			severity = RateConnectionQualityResult and VoiceDebugRoleConstantsModule.QUALITY_SEVERITY[RateConnectionQualityResult],
			subCaption = if IsViewerRoleMatch then Text.ConnectionSubCaptionPlayer else Text.ConnectionSubCaptionCreator
		})
	}
	
	if IsViewerRoleMatch then
		local IncomingStreams = Stats.incomingStreams
		local OutgoingStreams = Stats.outgoingStreams
		local IsMinActiveStreamsBelow: boolean = type(OutgoingStreams) == "number" and VoiceDebugRoleConstantsModule.MIN_ACTIVE_STREAMS <= OutgoingStreams
		Data.Hearing = RoactModule.createElement(HealthCard, {
			layoutOrder = 2,
			severity = nil,
			caption = Text.HearingCaption,
			value = if type(IncomingStreams) == "number" then string.format(if IncomingStreams == VoiceDebugRoleConstantsModule.SINGULAR_COUNT then Text.HearingValueSingularFormat else Text.HearingValueFormat, IncomingStreams) else Text.Unknown,
			subCaption = if type(OutgoingStreams) == "number" then if IsMinActiveStreamsBelow then Text.MicConnected else Text.NoMicConnected else Text.Unknown
		})
	else
		local CreateElementFunction = RoactModule.createElement
		local RttMs = Stats.rttMs
		local RttDecimals = VoiceDebugRoleConstantsModule.RTT_DECIMALS
		local Data1 = {
			layoutOrder = 2,
			caption = Text.RoundTripCaption,
			value = if type(RttMs) == "number" then string.format("%." .. tostring(RttDecimals or 0) .. "f", RttMs) else "—",
			severity = VoiceDebugFieldMetaModule.getFieldSeverity("rttMs", Stats.rttMs),
			subCaption = if MillisecondsUnit then string.format("%s · peak %s%s", MillisecondsUnit, Formatted, MillisecondsUnit) else string.format("peak %s", Formatted)
		}
		local RttMs1 = Series.rttMs
		local MillisecondsUnit = Text.MillisecondsUnit
		local Formatted: string = RttMs1 and string.format("%.1f", RttMs1.max) or "—"
		Data.RoundTrip = CreateElementFunction(HealthCard, Data1)
		local CreateElementFunction1 = RoactModule.createElement
		local IncomingLossPercent = Stats.incomingLossPercent
		local LossDecimals = VoiceDebugRoleConstantsModule.LOSS_DECIMALS
		local Data2 = {
			layoutOrder = 3,
			caption = Text.LossInCaption,
			value = if type(IncomingLossPercent) == "number" then string.format("%." .. tostring(LossDecimals or 0) .. "f", IncomingLossPercent) else "—",
			severity = VoiceDebugFieldMetaModule.getFieldSeverity("incomingLossPercent", Stats.incomingLossPercent),
			subCaption = if PercentUnit then string.format("%s · peak %s%s", PercentUnit, Formatted1, PercentUnit) else string.format("peak %s", Formatted1)
		}
		local IncomingLossPercent1 = Series.incomingLossPercent
		local PercentUnit = Text.PercentUnit
		local Formatted1: string = IncomingLossPercent1 and string.format("%.1f", IncomingLossPercent1.max) or "—"
		Data.LossIn = CreateElementFunction1(HealthCard, Data2)
		local CreateElementFunction2 = RoactModule.createElement
		local IncomingJitterMs = Stats.incomingJitterMs
		local JitterDecimals = VoiceDebugRoleConstantsModule.JITTER_DECIMALS
		local Data3 = {
			layoutOrder = 4,
			caption = Text.JitterInCaption,
			value = if type(IncomingJitterMs) == "number" then string.format("%." .. tostring(JitterDecimals or 0) .. "f", IncomingJitterMs) else "—",
			severity = VoiceDebugFieldMetaModule.getFieldSeverity("incomingJitterMs", Stats.incomingJitterMs),
			subCaption = if MillisecondsUnit1 then string.format("%s · peak %s%s", MillisecondsUnit1, Formatted2, MillisecondsUnit1) else string.format("peak %s", Formatted2)
		}
		local IncomingJitterMs1 = Series.incomingJitterMs
		local MillisecondsUnit1 = Text.MillisecondsUnit
		local Formatted2: string = IncomingJitterMs1 and string.format("%.1f", IncomingJitterMs1.max) or "—"
		Data.JitterIn = CreateElementFunction2(HealthCard, Data3)
		Data.Streams = RoactModule.createElement(HealthCard, {
			layoutOrder = 5,
			severity = nil,
			caption = Text.StreamsCaption,
			value = string.format(Text.StreamsValueFormat, tostring(Stats.incomingStreams or Text.Unknown), (tostring(Stats.outgoingStreams or Text.Unknown))),
			subCaption = Text.StreamsSubCaption
		})
	end
	return RoactModule.createElement("Frame", {
		LayoutOrder = 0,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 56)
	}, Data)
end

function MainViewVoiceDebug.renderRoleTipBanner(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleDerivedModule (copy), VoiceDebugRoleConstantsModule (copy), RoactModule (copy), InfoBannerModule (copy)
	if not ShouldShowVoiceDebugRoleViewsModule() then
		return nil
	elseif p1:getViewerRole() ~= VoiceDebugViewerRoleModule.Player then
		return nil
	else
		local RateConnectionQualityResult = VoiceDebugRoleDerivedModule.rateConnectionQuality(p1.state.stats)
		
		if RateConnectionQualityResult == nil or RateConnectionQualityResult == VoiceDebugRoleConstantsModule.QualityRating.Good then
			return nil
		else
			return RoactModule.createElement(InfoBannerModule, {
				layoutOrder = 1,
				autoHeight = true,
				text = VoiceDebugRoleConstantsModule.Text.PlayerTip
			})
		end
	end
end

local function buildStatRow(p1, Key, Stat, LayoutOrder)
	-- upvalues: VoiceDebugFieldMetaModule (copy), GetFFlagVoiceDebugConsoleV2Module (copy), ConstantsModule (copy), RoactModule (copy), Set (copy), SparklineModule (copy), getY (copy), formatValue (copy), severityColor (copy)
	local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[Key]
	local Label = VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.label or Key
	
	if not GetFFlagVoiceDebugConsoleV2Module() then
		return RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			LayoutOrder = LayoutOrder,
			Size = UDim2.new(1, 0, 0, 20),
			Text = string.format("%s: %s", Label, formatValue(Key, Stat)),
			TextColor3 = ConstantsModule.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Left
		})
	end
	local Unit = VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.unit or ""
	local Sery = p1.state.series[Key]
	local HasSery: boolean = VoiceDebugFieldMetaModuleEntry ~= nil and (VoiceDebugFieldMetaModuleEntry.plottable == true and Sery ~= nil)
	local FieldSeverity = VoiceDebugFieldMetaModule.getFieldSeverity(Key, Stat)
	local Text = ConstantsModule.Color.Text
	local SeverityColorResult = severityColor(FieldSeverity, Text)
	local IsWarn: boolean = FieldSeverity == "warn" or FieldSeverity == "error"
	local WarningYellow = ConstantsModule.Color.WarningYellow
	local Data = {
		Accent = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(0, 3, 1, 0),
			BackgroundColor3 = severityColor(FieldSeverity, WarningYellow),
			BackgroundTransparency = if IsWarn then 0 else 1
		}),
		Label = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 11, 0, 0),
			Size = UDim2.new(1, -251, 1, 0),
			Text = Label,
			Font = ConstantsModule.Font.MainWindow,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd
		}),
		Value = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -180, 0, 0),
			Size = UDim2.new(0, 56, 1, 0),
			Text = if Stat == nil then "—" else (if Set[Key] then string.format("%.2f", Stat) else tostring(Stat)) or "—",
			Font = ConstantsModule.Font.MainWindowBold,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = SeverityColorResult,
			TextXAlignment = Enum.TextXAlignment.Right
		}),
		Unit = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -116, 0, 0),
			Size = UDim2.new(0, 36, 1, 0),
			Text = Unit,
			Font = ConstantsModule.Font.MainWindow,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Delta = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -72, 0, 0),
			Size = UDim2.new(0, 72, 1, 0),
			Text = HasSery and string.format("peak %.1f", Sery.max) or "—",
			Font = ConstantsModule.Font.MainWindow,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Right
		})
	}
	
	if HasSery then
		Data.SparklineButton = RoactModule.createElement("TextButton", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(1, -240, 0.5, 0),
			Size = UDim2.new(0, 52, 0, 13),
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			[RoactModule.Event.Activated] = function()
				-- upvalues: p1 (copy), Key (copy)
				p1:onGraphRowClicked(Key)
			end
		}, {
			Sparkline = RoactModule.createElement(SparklineModule, {
				dataSet = Sery.dataSet,
				getY = getY,
				minY = Sery.min,
				maxY = Sery.max,
				color = IsWarn and ConstantsModule.Color.WarningYellow or ConstantsModule.Color.HighlightBlue,
				size = UDim2.new(1, 0, 1, 0)
			})
		})
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		LayoutOrder = LayoutOrder,
		Size = UDim2.new(1, 0, 0, 20)
	}, Data)
end

local function buildGraphElement(Sery, p1, p2, LayoutOrder)
	-- upvalues: RoactModule (copy), LineGraphModule (copy), MainRowPadding (copy), LineGraphHeight (copy), getX (copy), getY (copy), ConvertTimeStampModule (copy), VoiceDebugFieldMetaModule (copy)
	local Unit = VoiceDebugFieldMetaModule[p2] and VoiceDebugFieldMetaModule[p2].unit
	
	return RoactModule.createElement(LineGraphModule, {
		axisLabelX = "Time",
		pos = UDim2.new(0, 0, 0, MainRowPadding),
		size = UDim2.new(1, -32, 0, LineGraphHeight),
		layoutOrder = LayoutOrder,
		graphData = Sery.dataSet,
		minY = Sery.min,
		maxY = Sery.max,
		getX = getX,
		getY = getY,
		axisLabelY = p1.label,
		stringFormatX = ConvertTimeStampModule,
		stringFormatY = function(p3): string
			-- upvalues: Unit (copy)
			if Unit then
				return string.format("%.1f %s", p3, Unit)
			else
				return string.format("%.1f", p3)
			end
		end
	})
end

function MainViewVoiceDebug.renderStatLabels(p1, List1)
	-- upvalues: buildStatRow (copy), LineGraphHeight (copy), MainRowPadding (copy), buildGraphElement (copy), GetFFlagVoiceDebugConsoleV2Module (copy), List (copy), VoiceDebugFieldMetaModule (copy), RoactModule (copy), ConstantsModule (copy), VoiceDebugRoleAccessModule (copy), Set1 (copy)
	local TextLabels = {}
	local LayoutOrder = 0
	local Total = 0
	
	local function addRow(Key)
		-- upvalues: LayoutOrder (ref), Total (ref), TextLabels (copy), buildStatRow (upval), p1 (copy)
		LayoutOrder += 1
		Total += 20
		TextLabels[Key] = buildStatRow(p1, Key, p1.state.stats[Key], LayoutOrder)
	end
	
	local function insertGraph(SelectedGraphKeyByGroupEntry, p2) --[[ Line: 709 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p1 (copy), LayoutOrder (ref), Total (ref), LineGraphHeight (upval), MainRowPadding (upval), TextLabels (copy), buildGraphElement (upval)
		local Sery = p1.state.series[SelectedGraphKeyByGroupEntry]
		
		if Sery then
			LayoutOrder += 1
			Total += LineGraphHeight + MainRowPadding
			TextLabels["__graph_" .. SelectedGraphKeyByGroupEntry] = buildGraphElement(Sery, p2, SelectedGraphKeyByGroupEntry, LayoutOrder)
		end
	end
	
	if GetFFlagVoiceDebugConsoleV2Module() then
		local T = {}
		
		for _, Value in List do
			T[Value] = {}
		end
		local List2 = {}
		
		for _, Value1 in List1 do
			local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[Value1]
			local Group = VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.group
			
			if Group and T[Group] then
				table.insert(T[Group], Value1)
			else
				table.insert(List2, Value1)
			end
		end
		for _, Text in List do
			local Entry = T[Text]
			
			if #Entry > 0 then
				LayoutOrder += 1
				Total += 18
				TextLabels["__group_header_" .. Text] = RoactModule.createElement("TextLabel", {
					BackgroundTransparency = 1,
					LayoutOrder = LayoutOrder,
					Size = UDim2.new(1, 0, 0, 18),
					Text = Text,
					Font = ConstantsModule.Font.MainWindowHeader,
					TextSize = ConstantsModule.DefaultFontSize.MainWindowHeader,
					TextColor3 = ConstantsModule.Color.BorderGray,
					TextXAlignment = Enum.TextXAlignment.Left
				})
				
				for _, Value2 in Entry do
					LayoutOrder += 1
					Total += 20
					TextLabels[Value2] = buildStatRow(p1, Value2, p1.state.stats[Value2], LayoutOrder)
				end
				local SelectedGraphKeyByGroupEntry = p1.state.selectedGraphKeyByGroup[Text]
				local VoiceDebugFieldMetaModuleEntry = SelectedGraphKeyByGroupEntry and VoiceDebugFieldMetaModule[SelectedGraphKeyByGroupEntry]
				
				if VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.plottable then
					insertGraph(SelectedGraphKeyByGroupEntry, VoiceDebugFieldMetaModuleEntry)
				end
			end
		end
		for _, Value3 in List2 do
			LayoutOrder += 1
			Total += 20
			TextLabels[Value3] = buildStatRow(p1, Value3, p1.state.stats[Value3], LayoutOrder)
			local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[Value3]
			
			if VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.plottable and p1.state.selectedGraphKeyByGroup[Value3] == Value3 then
				insertGraph(Value3, VoiceDebugFieldMetaModuleEntry)
			end
		end
	else
		for _, Value4 in List1 do
			LayoutOrder += 1
			Total += 20
			TextLabels[Value4] = buildStatRow(p1, Value4, p1.state.stats[Value4], LayoutOrder)
		end
	end
	if p1:isRoleView() then
		for Stat in p1.state.stats do
			if not TextLabels[Stat] and VoiceDebugRoleAccessModule.canSeeStat(p1:getViewerRole(), Stat) then
				LayoutOrder += 1
				Total += 20
				TextLabels[Stat] = buildStatRow(p1, Stat, p1.state.stats[Stat], LayoutOrder)
			end
		end
	else
		local FFlagVoiceDebugConsoleV2Module = GetFFlagVoiceDebugConsoleV2Module()
		
		for Stat in p1.state.stats do
			if not TextLabels[Stat] and (FFlagVoiceDebugConsoleV2Module or not Set1[Stat]) then
				LayoutOrder += 1
				Total += 20
				TextLabels[Stat] = buildStatRow(p1, Stat, p1.state.stats[Stat], LayoutOrder)
			end
		end
	end
	return TextLabels, Total
end

function MainViewVoiceDebug.renderGraphs(p2, FilterStatKeysResult)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), VoiceDebugFieldMetaModule (copy), RoactModule (copy), LineGraphModule (copy), LineGraphHeight (copy), getX (copy), getY (copy), ConvertTimeStampModule (copy)
	local Elements = {}
	local LayoutOrder = 0
	
	if GetFFlagVoiceDebugConsoleV2Module() then
		return Elements, LayoutOrder
	end
	for _, Value in FilterStatKeysResult do
		local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[Value]
		local Sery = p2.state.series[Value]
		
		if VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.plottable and Sery then
			LayoutOrder += 1
			local Unit = VoiceDebugFieldMetaModule[Value] and VoiceDebugFieldMetaModule[Value].unit
			Elements[Value] = RoactModule.createElement(LineGraphModule, {
				axisLabelX = "Time",
				pos = UDim2.new(),
				size = UDim2.new(1, -32, 0, LineGraphHeight),
				layoutOrder = LayoutOrder,
				graphData = Sery.dataSet,
				minY = Sery.min,
				maxY = Sery.max,
				getX = getX,
				getY = getY,
				axisLabelY = VoiceDebugFieldMetaModuleEntry.label,
				stringFormatX = ConvertTimeStampModule,
				stringFormatY = function(p3): string
					-- upvalues: Unit (copy)
					if Unit then
						return string.format("%.1f %s", p3, Unit)
					else
						return string.format("%.1f", p3)
					end
				end
			})
		end
	end
	return Elements, LayoutOrder
end

function MainViewVoiceDebug.render(p3)
	-- upvalues: VoiceDebugRoleConstantsModule (copy), VoiceDebugRoleAccessModule (copy), Copy (copy), GetFFlagVoiceDebugConsoleV2Module (copy), VoiceDebugFieldDisplayOrderModule (copy), LineGraphHeight (copy), MainRowPadding (copy), RoactModule (copy), UtilAndTabModule (copy), ConstantsModule (copy), VoiceSourceToggleModule (copy), FreezeToggleModule (copy), CollapsibleSectionModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleConnectivityModule (copy), MainViewConnectivityPanelModule (copy), VoiceDebugRoleSubscriptionsModule (copy), MainViewSubscriptionsPanelModule (copy), VoiceDebugRoleMessageLogModule (copy), MainViewRemoteOperationsPanelModule (copy), VoiceDebugRoleClientActivityModule (copy), MainViewClientOperationQueuePanelModule (copy)
	local Size = p3.props.size
	local FormFactor = p3.props.formFactor
	local TabList = p3.props.tabList
	local IsRoleView = p3:isRoleView()
	local ViewerRole = if IsRoleView then p3:getViewerRole() else nil
	local IsOffsetAbove = Size.X.Offset >= VoiceDebugRoleConstantsModule.ROLE_SWITCHER_INLINE_MIN_WINDOW_WIDTH
	local FilterStatKeysResult = if IsRoleView then VoiceDebugRoleAccessModule.filterStatKeys(ViewerRole, Copy) else GetFFlagVoiceDebugConsoleV2Module() and Copy or VoiceDebugFieldDisplayOrderModule
	local RenderStatLabelsResult, RenderStatLabelsResult2 = p3:renderStatLabels(FilterStatKeysResult)
	local RenderGraphsResult, RenderGraphsResult2 = p3:renderGraphs(FilterStatKeysResult)
	local NewRenderGraphsResult = RenderGraphsResult2 * LineGraphHeight + math.max(0, RenderGraphsResult2 - 1) * MainRowPadding
	
	return RoactModule.createElement("Frame", { BackgroundTransparency = 1, LayoutOrder = 3, Size = Size }, {
		UIListLayout = RoactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			Padding = UDim.new(0, MainRowPadding)
		}),
		FramePadding = RoactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, 16) }),
		UtilAndTab = RoactModule.createElement(UtilAndTabModule, {
			layoutOrder = 1,
			hideSearch = true,
			windowWidth = Size.X.Offset,
			formFactor = FormFactor,
			tabList = TabList,
			refForParent = p3.utilRef,
			onHeightChanged = p3.onUtilTabHeightChanged,
			extraContent = GetFFlagVoiceDebugConsoleV2Module() and RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, if FormFactor == ConstantsModule.FormFactor.Small then -24 else -20, 0.5, 0)
			}, {
				Layout = RoactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 8)
				}),
				RoleSwitcher = if IsOffsetAbove then p3:renderRoleSwitcher(VoiceDebugRoleConstantsModule.ROLE_SWITCHER_LAYOUT_ORDER) else nil,
				VoiceSourceToggle = GetFFlagVoiceDebugConsoleV2Module() and RoactModule.createElement(VoiceSourceToggleModule, {
					layoutOrder = 1,
					source = p3.state.source,
					onSourceChanged = p3.onSourceChanged
				}) or nil,
				FreezeToggle = RoactModule.createElement(FreezeToggleModule, {
					layoutOrder = 2,
					frozen = p3.state.frozen,
					onToggle = p3.onFreezeToggled
				})
			}) or nil
		}),
		Content = RoactModule.createElement("ScrollingFrame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 5,
			Size = UDim2.new(1, 0, 1, -p3.state.utilTabHeight),
			AutomaticCanvasSize = Enum.AutomaticSize.Y
		}, GetFFlagVoiceDebugConsoleV2Module() and {
			UIListLayout = RoactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, MainRowPadding)
			}),
			ContentPadding = RoactModule.createElement("UIPadding", { PaddingRight = UDim.new(0, 24) }),
			RoleSwitcherRow = if IsOffsetAbove then nil else p3:renderRoleSwitcher(0),
			MetricsSection = RoactModule.createElement(CollapsibleSectionModule, {
				title = "Metrics",
				layoutOrder = 1,
				headerNote = string.format("Data may lag up to %ds", p3.props.VoiceDebugData.PARTY_STATS_POLL_INTERVAL_SECONDS)
			}, {
				HealthStrip = if IsRoleView then p3:renderRoleHealthStrip() else p3:renderHealthStrip(),
				TipBanner = if IsRoleView then p3:renderRoleTipBanner() else nil,
				StatsContainer = if IsRoleView and ViewerRole == VoiceDebugViewerRoleModule.Player then nil else RoactModule.createElement("Frame", {
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, RenderStatLabelsResult2)
				}, {
					UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
					Labels = RoactModule.createFragment(RenderStatLabelsResult)
				})
			}),
			ConnectivityContainer = if IsRoleView then RoactModule.createElement(VoiceDebugRoleConnectivityModule, {
				layoutOrder = 2,
				connectivity = p3.state.connectivity,
				viewerRole = ViewerRole
			}) else RoactModule.createElement(MainViewConnectivityPanelModule, { layoutOrder = 2, connectivity = p3.state.connectivity }),
			SubscriptionsContainer = if IsRoleView then RoactModule.createElement(VoiceDebugRoleSubscriptionsModule, {
				layoutOrder = 3,
				subscriptions = p3.state.subscriptions,
				viewerRole = ViewerRole
			}) else RoactModule.createElement(MainViewSubscriptionsPanelModule, { layoutOrder = 3, subscriptions = p3.state.subscriptions }),
			RemoteOperationsContainer = if IsRoleView then RoactModule.createElement(VoiceDebugRoleMessageLogModule, {
				layoutOrder = 4,
				remoteOperations = p3.state.remoteOperations,
				viewerRole = ViewerRole
			}) else RoactModule.createElement(MainViewRemoteOperationsPanelModule, {
				layoutOrder = 4,
				remoteOperations = p3.state.remoteOperations
			}),
			ClientOperationQueueContainer = if IsRoleView then RoactModule.createElement(VoiceDebugRoleClientActivityModule, {
				layoutOrder = 5,
				remoteOperations = p3.state.remoteOperations,
				viewerRole = ViewerRole
			}) else RoactModule.createElement(MainViewClientOperationQueuePanelModule, {
				layoutOrder = 5,
				remoteOperations = p3.state.remoteOperations
			}),
			BottomSpacer = RoactModule.createElement("Frame", {
				LayoutOrder = 6,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 16)
			})
		} or {
			UIListLayout = RoactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, MainRowPadding)
			}),
			ContentPadding = RoactModule.createElement("UIPadding", { PaddingRight = UDim.new(0, 24) }),
			StatsContainer = RoactModule.createElement("Frame", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, RenderStatLabelsResult2)
			}, {
				UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
				Labels = RoactModule.createFragment(RenderStatLabelsResult)
			}),
			GraphsContainer = RoactModule.createElement("Frame", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, NewRenderGraphsResult)
			}, {
				UIListLayout = RoactModule.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, MainRowPadding)
				}),
				Graphs = RoactModule.createFragment(RenderGraphsResult)
			}),
			ConnectivityContainer = RoactModule.createElement(MainViewConnectivityPanelModule, { layoutOrder = 3, connectivity = p3.state.connectivity })
		})
	})
end

return DataConsumerModule(MainViewVoiceDebug, "VoiceDebugData")