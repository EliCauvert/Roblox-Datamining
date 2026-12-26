-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 28.4ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabelModule = require(Components.CellLabel)
local BannerButtonModule = require(Components.BannerButton)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local IceCandidateParserModule = require(script.Parent.IceCandidateParser)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local _ = require(script.Parent.VoiceDebugData)
local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.GetFFlagVoiceDebugConsoleV2)
local MainRowPadding = ConstantsModule.GeneralFormatting.MainRowPadding
local _UDim = UDim.new(0.55, 0)
local _UDim1 = UDim.new(0.25, 0)
local _UDim2 = UDim.new(0.2, 0)
local _UDim3 = UDim.new(0.4, 0)
local _UDim4 = UDim.new(0.3, 0)
local HoverGreen = ConstantsModule.Color.HoverGreen
local WarningYellow = ConstantsModule.Color.WarningYellow
local ErrorRed = ConstantsModule.Color.ErrorRed
local UnselectedGray = ConstantsModule.Color.UnselectedGray
local Set = {
	complete = true,
	completed = true,
	connected = true,
	stable = true
}
local Set1 = { checking = true, connecting = true, new = true }
local Set2 = { failed = true, disconnected = true, closed = true }
local Config = {
	host = {
		background = Color3.fromRGB(13, 39, 64),
		text = Color3.fromRGB(95, 184, 255)
	},
	srflx = {
		background = Color3.fromRGB(42, 26, 48),
		text = Color3.fromRGB(176, 122, 240)
	},
	relay = {
		background = Color3.fromRGB(42, 32, 16),
		text = Color3.fromRGB(224, 176, 64)
	},
	prflx = {
		background = Color3.fromRGB(16, 42, 32),
		text = Color3.fromRGB(96, 200, 160)
	}
}
local Config1 = {
	background = Color3.fromRGB(28, 28, 28),
	text = Color3.fromRGB(107, 111, 117)
}
local _UDim5 = UDim.new(0.17, 0)
local _UDim6 = UDim.new(0.14, 0)
local _UDim7 = UDim.new(0.25, 0)
local _UDim8 = UDim.new(0.14, 0)
local _UDim9 = UDim.new(0.17, 0)
local _UDim10 = UDim.new(0.13, 0)

local function richTextEscape(Text: string): string --[[ Line: 65 | Recovered 4 calls inlined by the compiler ]]
	return (string.gsub(Text, "[<>&\"']", {
		["<"] = "&lt;",
		[">"] = "&gt;",
		["&"] = "&amp;",
		["\""] = "&quot;",
		["'"] = "&apos;"
	}))
end

local function GroupHeader(p1)
	-- upvalues: RoactModule (copy), CellLabelModule (copy), richTextEscape (copy)
	local Subtitle: string = p1.subtitle
	local Formatted = string.format("<b>%s</b>", richTextEscape(p1.title))
	
	if Subtitle then
		Formatted ..= string.format("  <font color=\"#%s\">%s</font>", "B8B8B8", richTextEscape(Subtitle))
	end
	return RoactModule.createElement(CellLabelModule, {
		richText = true,
		text = Formatted,
		layoutOrder = p1.layoutOrder,
		size = UDim2.new(1, 0, 0, 20),
		pos = UDim2.new()
	})
end

local function HeaderCell(p1)
	-- upvalues: RoactModule (copy), ConstantsModule (copy)
	return RoactModule.createElement("TextLabel", {
		BackgroundTransparency = 1,
		Text = string.upper(p1.text),
		Size = p1.size,
		Position = p1.pos,
		Font = ConstantsModule.Font.MainWindowHeader,
		TextSize = ConstantsModule.DefaultFontSize.MainWindowHeader,
		TextColor3 = ConstantsModule.Color.BorderGray,
		TextXAlignment = Enum.TextXAlignment.Left
	})
end

local function formatLegState(Formatted) --[[ Line: 108 | Recovered 8 calls inlined by the compiler ]]
	return if Formatted == nil or Formatted == "" then "—" else Formatted
end

local function statusDotColor(p1)
	-- upvalues: Set (copy), HoverGreen (copy), Set1 (copy), WarningYellow (copy), Set2 (copy), ErrorRed (copy), UnselectedGray (copy)
	if p1 ~= nil then
		if Set[p1] then
			return HoverGreen
		elseif Set1[p1] then
			return WarningYellow
		elseif Set2[p1] then
			return ErrorRed
		end
	end
	return UnselectedGray
end

local function isAlertColor(Color): boolean --[[ Line: 128 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: WarningYellow (copy), ErrorRed (copy)
	return Color == WarningYellow or Color == ErrorRed
end

local function LegCell(p1)
	-- upvalues: RoactModule (copy), CellLabelModule (copy)
	local Color = p1.color
	local XOffset: number = if Color then 12 else 0
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = p1.size,
		Position = p1.pos
	}, {
		Dot = Color and RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(0, 7, 0, 7),
			BackgroundColor3 = Color
		}, {
			Corner = RoactModule.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
		}) or nil,
		Value = RoactModule.createElement(CellLabelModule, {
			text = p1.text,
			size = UDim2.new(1, -XOffset, 1, 0),
			pos = UDim2.new(0, XOffset, 0, 0)
		})
	})
end

local function formatSelectedCandidatePair(SelectedCandidatePairLocalTypePublish, SelectedCandidatePairRemoteTypePublish, SelectedCandidatePairLocalProtocolPublish): string?
	if SelectedCandidatePairLocalTypePublish == nil or SelectedCandidatePairLocalTypePublish == "" or SelectedCandidatePairRemoteTypePublish == nil or SelectedCandidatePairRemoteTypePublish == "" then
		return nil
	elseif SelectedCandidatePairLocalProtocolPublish and SelectedCandidatePairLocalProtocolPublish ~= "" then
		return string.format("%s ↔ %s (%s)", SelectedCandidatePairLocalTypePublish, SelectedCandidatePairRemoteTypePublish, SelectedCandidatePairLocalProtocolPublish)
	else
		return string.format("%s ↔ %s", SelectedCandidatePairLocalTypePublish, SelectedCandidatePairRemoteTypePublish)
	end
end

local function TransportStateTable(p1)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), Set (copy), HoverGreen (copy), Set1 (copy), WarningYellow (copy), Set2 (copy), ErrorRed (copy), UnselectedGray (copy), RoactModule (copy), ConstantsModule (copy), CellLabelModule (copy), _UDim3 (copy), LegCell (copy), _UDim4 (copy), formatSelectedCandidatePair (copy), GroupHeader (copy), HeaderCell (copy), isAlertColor (copy), formatLegState (copy)
	local Connectivity = p1.connectivity or {}
	local LayoutOrder = p1.layoutOrder
	local FFlagVoiceDebugConsoleV2Module = GetFFlagVoiceDebugConsoleV2Module()
	local List = {
		{
			label = "ICE gathering",
			publish = Connectivity.iceGatheringStatePublish,
			subscribe = Connectivity.iceGatheringStateSubscribe
		},
		{
			label = "ICE connection",
			publish = Connectivity.iceConnectionStatePublish,
			subscribe = Connectivity.iceConnectionStateSubscribe
		},
		{
			label = "Signaling",
			publish = Connectivity.signalingStatePublish,
			subscribe = Connectivity.signalingStateSubscribe
		}
	}
	local Frames = {}
	
	for LayoutOrder1, Value in List do
		local Flag = false
		local Color = nil
		
		if FFlagVoiceDebugConsoleV2Module then
			local Publish = Value.publish
			local Flag1 = false
			
			if Publish == nil then
				Flag1 = true
			elseif Set[Publish] then
				Color = HoverGreen
			elseif Set1[Publish] then
				Color = WarningYellow
			elseif Set2[Publish] then
				Color = ErrorRed
			else
				Flag1 = true
			end
			if Flag1 then
				Color = UnselectedGray
			end
			if not Color then
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			Color = nil
		end
		local Color1 = nil
		if FFlagVoiceDebugConsoleV2Module then
			local Subscribe = Value.subscribe
			local Flag2 = false
			
			if Subscribe == nil then
				Flag2 = true
			elseif Set[Subscribe] then
				Color1 = HoverGreen
			elseif Set1[Subscribe] then
				Color1 = WarningYellow
			elseif Set2[Subscribe] then
				Color1 = ErrorRed
			else
				Flag2 = true
			end
			if Flag2 then
				Color1 = UnselectedGray
			end
			if Color1 then
				local IsAlertColor: boolean = FFlagVoiceDebugConsoleV2Module and (isAlertColor(Color) or isAlertColor(Color1))
				local CreateElementFunction = RoactModule.createElement
				local Frame = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement("Frame", {
					BorderSizePixel = 0,
					Position = UDim2.new(0, 0, 0, 0),
					Size = UDim2.new(0, 2, 1, 0),
					BackgroundColor3 = ConstantsModule.Color.WarningYellow,
					BackgroundTransparency = if IsAlertColor then 0 else 1
				}) or nil
				local CreateElementFunction1 = RoactModule.createElement
				local Publish = Value.publish
				local Data = {
					text = formatLegState(Publish),
					color = Color,
					size = UDim2.new(_UDim4, UDim.new(1, 0)),
					pos = UDim2.new(_UDim3, UDim.new(0, 0))
				}
				local Subscribe1 = Value.subscribe
				Frames["row" .. LayoutOrder1] = CreateElementFunction("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 20),
					LayoutOrder = LayoutOrder1
				}, {
					Accent = Frame,
					Label = RoactModule.createElement(CellLabelModule, {
						text = Value.label,
						size = UDim2.new(_UDim3, UDim.new(1, 0)),
						pos = UDim2.new(0, 0, 0, 0),
						textTruncate = Enum.TextTruncate.AtEnd
					}),
					Publish = CreateElementFunction1(LegCell, Data),
					Subscribe = RoactModule.createElement(LegCell, {
						text = formatLegState(Subscribe1),
						color = Color1,
						size = UDim2.new(_UDim4, UDim.new(1, 0)),
						pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
					})
				})
				continue
			end
		end
		Color1 = nil
		local IsAlertColor: boolean = FFlagVoiceDebugConsoleV2Module and (isAlertColor(Color) or isAlertColor(Color1))
		local CreateElementFunction = RoactModule.createElement
		local Frame = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(0, 2, 1, 0),
			BackgroundColor3 = ConstantsModule.Color.WarningYellow,
			BackgroundTransparency = if IsAlertColor then 0 else 1
		}) or nil
		local CreateElementFunction1 = RoactModule.createElement
		local Publish = Value.publish
		local Data = {
			text = formatLegState(Publish),
			color = Color,
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3, UDim.new(0, 0))
		}
		local Subscribe1 = Value.subscribe
		Frames["row" .. LayoutOrder1] = CreateElementFunction("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20),
			LayoutOrder = LayoutOrder1
		}, {
			Accent = Frame,
			Label = RoactModule.createElement(CellLabelModule, {
				text = Value.label,
				size = UDim2.new(_UDim3, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0),
				textTruncate = Enum.TextTruncate.AtEnd
			}),
			Publish = CreateElementFunction1(LegCell, Data),
			Subscribe = RoactModule.createElement(LegCell, {
				text = formatLegState(Subscribe1),
				color = Color1,
				size = UDim2.new(_UDim4, UDim.new(1, 0)),
				pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
			})
		})
	end
	local Text = Connectivity.rebootCount and tostring(Connectivity.rebootCount) or nil
	Frames.restartRow = RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 20),
		LayoutOrder = #List + 1
	}, {
		Label = RoactModule.createElement(CellLabelModule, {
			text = "ICE restarts (this session)",
			size = UDim2.new(_UDim3, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd
		}),
		Publish = RoactModule.createElement(LegCell, {
			text = formatLegState(Text),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3, UDim.new(0, 0))
		}),
		Subscribe = RoactModule.createElement(LegCell, {
			text = formatLegState(Text),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
		})
	})
	local Formatted = if Connectivity.timeToConnectedMs and Connectivity.timeToConnectedMs > 0 then string.format("%.0f ms", Connectivity.timeToConnectedMs) else nil
	Frames.timeToConnectedRow = RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 20),
		LayoutOrder = #List + 2
	}, {
		Label = RoactModule.createElement(CellLabelModule, {
			text = "Time to connected",
			size = UDim2.new(_UDim3, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd
		}),
		Publish = RoactModule.createElement(LegCell, {
			text = formatLegState(Formatted),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3, UDim.new(0, 0))
		}),
		Subscribe = RoactModule.createElement(LegCell, {
			text = formatLegState(Formatted),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
		})
	})
	local FormatSelectedCandidatePairResult = formatSelectedCandidatePair(Connectivity.selectedCandidatePairLocalTypePublish, Connectivity.selectedCandidatePairRemoteTypePublish, Connectivity.selectedCandidatePairLocalProtocolPublish)
	local FormatSelectedCandidatePairResult1 = formatSelectedCandidatePair(Connectivity.selectedCandidatePairLocalTypeSubscribe, Connectivity.selectedCandidatePairRemoteTypeSubscribe, Connectivity.selectedCandidatePairLocalProtocolSubscribe)
	Frames.selectedCandidatePairRow = RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 20),
		LayoutOrder = #List + 3
	}, {
		Label = RoactModule.createElement(CellLabelModule, {
			text = "Selected candidate pair",
			size = UDim2.new(_UDim3, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0),
			textTruncate = Enum.TextTruncate.AtEnd
		}),
		Publish = RoactModule.createElement(LegCell, {
			text = formatLegState(FormatSelectedCandidatePairResult),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3, UDim.new(0, 0))
		}),
		Subscribe = RoactModule.createElement(LegCell, {
			text = formatLegState(FormatSelectedCandidatePairResult1),
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
		})
	})
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder
	}, {
		UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Title = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement(GroupHeader, {
			title = "Transport state",
			subtitle = "publish / subscribe compared",
			layoutOrder = 1
		}) or RoactModule.createElement(CellLabelModule, {
			text = "Transport state",
			bold = true,
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 20),
			pos = UDim2.new()
		}),
		Header = RoactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20)
		}, if FFlagVoiceDebugConsoleV2Module then {
			Label = RoactModule.createElement(CellLabelModule, {
				text = "",
				size = UDim2.new(_UDim3, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0)
			}),
			Publish = RoactModule.createElement(HeaderCell, {
				text = "Publish",
				size = UDim2.new(_UDim4, UDim.new(1, 0)),
				pos = UDim2.new(_UDim3, UDim.new(0, 0))
			}),
			Subscribe = RoactModule.createElement(HeaderCell, {
				text = "Subscribe",
				size = UDim2.new(_UDim4, UDim.new(1, 0)),
				pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
			})
		} else {
			Label = RoactModule.createElement(CellLabelModule, {
				text = "",
				size = UDim2.new(_UDim3, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0)
			}),
			Publish = RoactModule.createElement(CellLabelModule, {
				text = "PUBLISH",
				bold = true,
				size = UDim2.new(_UDim4, UDim.new(1, 0)),
				pos = UDim2.new(_UDim3, UDim.new(0, 0))
			}),
			Subscribe = RoactModule.createElement(CellLabelModule, {
				text = "SUBSCRIBE",
				bold = true,
				size = UDim2.new(_UDim4, UDim.new(1, 0)),
				pos = UDim2.new(_UDim3 + _UDim4, UDim.new(0, 0))
			})
		}),
		Rows = RoactModule.createElement("Frame", {
			LayoutOrder = 3,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			Rows = RoactModule.createFragment(Frames)
		})
	})
end

local function formatMLineIndex(p2): string --[[ Line: 401 | Recovered 2 calls inlined by the compiler ]]
	local SdpMLineIndex = p2.sdpMLineIndex
	
	return if SdpMLineIndex == nil then "—" else tostring(SdpMLineIndex)
end

local function formatOrDash(CandidateType) --[[ Line: 409 | Recovered 5 calls inlined by the compiler ]]
	return if CandidateType == nil or CandidateType == "" then "—" else CandidateType
end

local function TypePill(p2)
	-- upvalues: Config (copy), Config1 (copy), RoactModule (copy), ConstantsModule (copy), formatOrDash (copy)
	local CandidateType = p2.candidateType
	local Setting = CandidateType and Config[CandidateType] or Config1
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = p2.size,
		Position = p2.pos
	}, {
		Pill = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(0, 0, 0, 16),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Setting.background
		}, {
			Corner = RoactModule.createElement("UICorner", { CornerRadius = UDim.new(0, 8) }),
			Padding = RoactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, 7),
				PaddingRight = UDim.new(0, 7)
			}),
			Label = RoactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				Text = formatOrDash(CandidateType),
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Font = ConstantsModule.Font.MainWindow,
				TextSize = ConstantsModule.DefaultFontSize.MainWindow - 2,
				TextColor3 = Setting.text,
				TextXAlignment = Enum.TextXAlignment.Center
			})
		})
	})
end

local T = {}

local function parseIceCandidateCached(Key)
	-- upvalues: IceCandidateParserModule (copy), T (copy)
	if not Key then
		return IceCandidateParserModule(Key)
	end
	local Entry = T[Key]
	
	if Entry == nil then
		Entry = IceCandidateParserModule(Key)
		T[Key] = Entry
	end
	return Entry
end

local function CandidateTable(p2)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), IceCandidateParserModule (copy), T (copy), RoactModule (copy), TypePill (copy), _UDim5 (copy), CellLabelModule (copy), _UDim6 (copy), _UDim7 (copy), _UDim8 (copy), _UDim9 (copy), _UDim10 (copy), _UDim (copy), _UDim1 (copy), _UDim2 (copy), HeaderCell (copy), GroupHeader (copy), formatMLineIndex (copy), formatOrDash (copy)
	local Title = p2.title
	local Candidates = p2.candidates or {}
	local LayoutOrder = p2.layoutOrder
	local FFlagVoiceDebugConsoleV2Module = GetFFlagVoiceDebugConsoleV2Module()
	local Frames = {}
	
	for LayoutOrder1, Candidate in Candidates do
		if not FFlagVoiceDebugConsoleV2Module then
			Frames["candidate" .. LayoutOrder1] = RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 20),
				LayoutOrder = LayoutOrder1
			}, {
				Candidate = RoactModule.createElement(CellLabelModule, {
					text = Candidate.candidate,
					size = UDim2.new(_UDim, UDim.new(1, 0)),
					pos = UDim2.new(0, 0, 0, 0),
					textTruncate = Enum.TextTruncate.AtEnd
				}),
				SdpMid = RoactModule.createElement(CellLabelModule, {
					text = Candidate.sdpMid,
					size = UDim2.new(_UDim1, UDim.new(1, 0)),
					pos = UDim2.new(_UDim, UDim.new(0, 0)),
					textTruncate = Enum.TextTruncate.AtEnd
				}),
				SdpMLineIndex = RoactModule.createElement(CellLabelModule, {
					text = formatMLineIndex(Candidate),
					size = UDim2.new(_UDim2, UDim.new(1, 0)),
					pos = UDim2.new(_UDim + _UDim1, UDim.new(0, 0))
				})
			})
			continue
		end
		local Candidate1 = Candidate.candidate
		local IceCandidateParserModuleResult = nil
		
		if Candidate1 then
			local Entry = T[Candidate1]
			
			if Entry == nil then
				Entry = IceCandidateParserModule(Candidate1)
				T[Candidate1] = Entry
			end
			IceCandidateParserModuleResult = Entry
		else
			IceCandidateParserModuleResult = IceCandidateParserModule(Candidate1)
		end
		local CreateElementFunction = RoactModule.createElement
		local CreateElementFunction1 = RoactModule.createElement
		local Protocol = IceCandidateParserModuleResult.protocol
		local Data = {
			text = formatOrDash(Protocol),
			size = UDim2.new(_UDim6, UDim.new(1, 0)),
			pos = UDim2.new(_UDim5, UDim.new(0, 0))
		}
		local CreateElementFunction2 = RoactModule.createElement
		local Priority = IceCandidateParserModuleResult.priority
		local Data1 = {
			text = formatOrDash(Priority),
			size = UDim2.new(_UDim7, UDim.new(1, 0)),
			pos = UDim2.new(_UDim5 + _UDim6, UDim.new(0, 0))
		}
		local CreateElementFunction3 = RoactModule.createElement
		local Component = IceCandidateParserModuleResult.component
		local Data2 = {
			text = formatOrDash(Component),
			size = UDim2.new(_UDim8, UDim.new(1, 0)),
			pos = UDim2.new(_UDim5 + _UDim6 + _UDim7, UDim.new(0, 0))
		}
		local CreateElementFunction4 = RoactModule.createElement
		local SdpMid = Candidate.sdpMid
		local Data3 = {
			text = formatOrDash(SdpMid),
			size = UDim2.new(_UDim9, UDim.new(1, 0)),
			pos = UDim2.new(_UDim5 + _UDim6 + _UDim7 + _UDim8, UDim.new(0, 0)),
			textTruncate = Enum.TextTruncate.AtEnd
		}
		Frames["candidate" .. LayoutOrder1] = CreateElementFunction("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20),
			LayoutOrder = LayoutOrder1
		}, {
			Type = RoactModule.createElement(TypePill, {
				candidateType = IceCandidateParserModuleResult.candidateType,
				size = UDim2.new(_UDim5, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0)
			}),
			Proto = CreateElementFunction1(CellLabelModule, Data),
			Priority = CreateElementFunction2(CellLabelModule, Data1),
			Comp = CreateElementFunction3(CellLabelModule, Data2),
			Mid = CreateElementFunction4(CellLabelModule, Data3),
			Idx = RoactModule.createElement(CellLabelModule, {
				text = formatMLineIndex(Candidate),
				size = UDim2.new(_UDim10, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5 + _UDim6 + _UDim7 + _UDim8 + _UDim9, UDim.new(0, 0))
			})
		})
	end
	if next(Frames) == nil then
		Frames.placeholder = RoactModule.createElement(CellLabelModule, {
			text = "—",
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 20),
			pos = UDim2.new()
		})
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder
	}, {
		UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Title = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement(GroupHeader, {
			layoutOrder = 1,
			title = Title,
			subtitle = string.format("%d local", #Candidates)
		}) or RoactModule.createElement(CellLabelModule, {
			bold = true,
			layoutOrder = 1,
			text = Title,
			size = UDim2.new(1, 0, 0, 20),
			pos = UDim2.new()
		}),
		Header = if FFlagVoiceDebugConsoleV2Module then RoactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20)
		}, {
			Type = RoactModule.createElement(HeaderCell, {
				text = "Type",
				size = UDim2.new(_UDim5, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0)
			}),
			Proto = RoactModule.createElement(HeaderCell, {
				text = "Proto",
				size = UDim2.new(_UDim6, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5, UDim.new(0, 0))
			}),
			Priority = RoactModule.createElement(HeaderCell, {
				text = "Priority",
				size = UDim2.new(_UDim7, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5 + _UDim6, UDim.new(0, 0))
			}),
			Comp = RoactModule.createElement(HeaderCell, {
				text = "Comp",
				size = UDim2.new(_UDim8, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5 + _UDim6 + _UDim7, UDim.new(0, 0))
			}),
			Mid = RoactModule.createElement(HeaderCell, {
				text = "Mid",
				size = UDim2.new(_UDim9, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5 + _UDim6 + _UDim7 + _UDim8, UDim.new(0, 0))
			}),
			Idx = RoactModule.createElement(HeaderCell, {
				text = "Idx",
				size = UDim2.new(_UDim10, UDim.new(1, 0)),
				pos = UDim2.new(_UDim5 + _UDim6 + _UDim7 + _UDim8 + _UDim9, UDim.new(0, 0))
			})
		}) else RoactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20)
		}, {
			Candidate = RoactModule.createElement(CellLabelModule, {
				text = "CANDIDATE",
				bold = true,
				size = UDim2.new(_UDim, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0)
			}),
			SdpMid = RoactModule.createElement(CellLabelModule, {
				text = "SDP MID",
				bold = true,
				size = UDim2.new(_UDim1, UDim.new(1, 0)),
				pos = UDim2.new(_UDim, UDim.new(0, 0))
			}),
			SdpMLineIndex = RoactModule.createElement(CellLabelModule, {
				text = "SDP MLINE INDEX",
				bold = true,
				size = UDim2.new(_UDim2, UDim.new(1, 0)),
				pos = UDim2.new(_UDim + _UDim1, UDim.new(0, 0))
			})
		}),
		Rows = RoactModule.createElement("Frame", {
			LayoutOrder = 3,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			Rows = RoactModule.createFragment(Frames)
		})
	})
end

local function toRichTextSdp(Sdp: string) --[[ Line: 674 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: richTextEscape (copy)
	return if Sdp == nil then nil else string.gsub(richTextEscape(Sdp), "redacted", string.format("<font color=\"#%s\">redacted</font>", "6B6F75"))
end

local SdpSection = RoactModule.PureComponent:extend("SdpSection")

function SdpSection.init(p3)
	p3.state = { expanded = false }
	
	function p3.onButtonPress()
		-- upvalues: p3 (copy)
		p3:setState(function(p4)
			return { expanded = not p4.expanded }
		end)
	end
end

function SdpSection.render(p3)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), RoactModule (copy), BannerButtonModule (copy), CellLabelModule (copy), ConstantsModule (copy), richTextEscape (copy), toRichTextSdp (copy)
	local Label = p3.props.label
	local Sdp: string = p3.props.sdp
	local LayoutOrder = p3.props.layoutOrder
	local FFlagVoiceDebugConsoleV2Module = GetFFlagVoiceDebugConsoleV2Module()
	local IsNotSdpMatch: boolean = Sdp ~= nil and Sdp ~= ""
	local RichTextSdp = FFlagVoiceDebugConsoleV2Module and IsNotSdpMatch and toRichTextSdp(Sdp) or Sdp
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder
	}, {
		UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Button = RoactModule.createElement(BannerButtonModule, {
			hideLines = true,
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 20),
			isExpanded = p3.state.expanded,
			isExpandable = IsNotSdpMatch,
			onButtonPress = IsNotSdpMatch and p3.onButtonPress or nil
		}, {
			Label = RoactModule.createElement(CellLabelModule, {
				text = IsNotSdpMatch and Label or string.format("%s: —", Label),
				size = UDim2.new(1, -20, 1, 0),
				pos = UDim2.new(0, 20, 0, 0)
			})
		}),
		Content = IsNotSdpMatch and p3.state.expanded and RoactModule.createElement("TextLabel", {
			TextWrapped = true,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Text = RichTextSdp,
			RichText = FFlagVoiceDebugConsoleV2Module,
			TextSize = FFlagVoiceDebugConsoleV2Module and ConstantsModule.DefaultFontSize.MainWindow - 3 or ConstantsModule.DefaultFontSize.MainWindow,
			TextColor3 = ConstantsModule.Color.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			Font = ConstantsModule.Font.MainWindow,
			Size = UDim2.new(1, -20, 0, 0),
			Position = UDim2.new(0, 20, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}) or nil
	})
end

return function(p3)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), RoactModule (copy), TransportStateTable (copy), CandidateTable (copy), GroupHeader (copy), SdpSection (copy), CollapsibleSectionModule (copy), MainRowPadding (copy), CellLabelModule (copy)
	local Connectivity = p3.connectivity or {}
	local LayoutOrder = p3.layoutOrder
	local FFlagVoiceDebugConsoleV2Module = GetFFlagVoiceDebugConsoleV2Module()
	local Data = {
		TransportState = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement(TransportStateTable, { layoutOrder = 1, connectivity = Connectivity }) or nil,
		PublishCandidates = RoactModule.createElement(CandidateTable, {
			title = "Publish ICE candidates",
			layoutOrder = 2,
			candidates = Connectivity.icePublishCandidates
		}),
		SubscribeCandidates = RoactModule.createElement(CandidateTable, {
			title = "Subscribe ICE candidates",
			layoutOrder = 3,
			candidates = Connectivity.iceSubscribeCandidates
		}),
		SessionDescriptionsHeader = FFlagVoiceDebugConsoleV2Module and RoactModule.createElement(GroupHeader, {
			title = "Session descriptions",
			subtitle = "addresses redacted",
			layoutOrder = 4
		}) or nil,
		PublishOffer = RoactModule.createElement(SdpSection, {
			label = "Publish offer",
			layoutOrder = 5,
			sdp = Connectivity.sdpPublishOffer
		}),
		PublishRemoteAnswer = RoactModule.createElement(SdpSection, {
			label = "Publish remote answer",
			layoutOrder = 6,
			sdp = Connectivity.sdpPublishRemoteAnswer
		}),
		SubscribeRemoteOffer = RoactModule.createElement(SdpSection, {
			label = "Subscribe remote offer",
			layoutOrder = 7,
			sdp = Connectivity.sdpSubscribeRemoteOffer
		}),
		SubscribeAnswer = RoactModule.createElement(SdpSection, {
			label = "Subscribe answer",
			layoutOrder = 8,
			sdp = Connectivity.sdpSubscribeAnswer
		})
	}
	
	if FFlagVoiceDebugConsoleV2Module then
		return RoactModule.createElement(CollapsibleSectionModule, { title = "Connectivity", layoutOrder = LayoutOrder }, Data)
	else
		Data.UIListLayout = RoactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, MainRowPadding)
		})
		Data.SectionHeader = RoactModule.createElement(CellLabelModule, {
			text = "CONNECTIVITY",
			bold = true,
			layoutOrder = 0,
			size = UDim2.new(1, 0, 0, 20),
			pos = UDim2.new()
		})
		
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder
		}, Data)
	end
end