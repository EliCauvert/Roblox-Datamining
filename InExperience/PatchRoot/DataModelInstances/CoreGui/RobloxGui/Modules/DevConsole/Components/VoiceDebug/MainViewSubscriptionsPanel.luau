-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local CellLabelModule = require(script.Parent.Parent.Parent.Components.CellLabel)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local _ = require(script.Parent.VoiceDebugData)
local _UDim = UDim.new(0.13, 0)
local _UDim1 = UDim.new(0.11, 0)
local _UDim2 = UDim.new(0.11, 0)
local _UDim3 = UDim.new(0.12, 0)
local _UDim4 = UDim.new(0.11, 0)
local _UDim5 = UDim.new(0.14, 0)
local _UDim6 = UDim.new(0.1, 0)
local _UDim7 = UDim.new(0.09, 0)
local _UDim8 = UDim.new(0.09, 0)
local XScale: UDim = _UDim + _UDim1
local NewXScale: UDim = XScale + _UDim2
local XScale1: UDim = NewXScale + _UDim3
local NewXScale1: UDim = XScale1 + _UDim4
local XScale2: UDim = NewXScale1 + _UDim5
local NewXScale2: UDim = XScale2 + _UDim6
local XScale3: UDim = NewXScale2 + _UDim7
local TextBoxGray = ConstantsModule.Color.TextBoxGray

local function formatHexSsrc(A: number): string
	if type(A) == "number" and A == A and A % 1 == 0 then
		return string.format("0x%08X", A)
	else
		return "—"
	end
end

local function formatOrDash(CodecName): string --[[ Line: 44 | Recovered 5 calls inlined by the compiler ]]
	return if CodecName == nil or CodecName == "" then "—" else tostring(CodecName)
end

local function formatBool(Culled): string --[[ Line: 51 | Recovered 3 calls inlined by the compiler ]]
	return if type(Culled) == "boolean" then if Culled then "Yes" else "No" else "—"
end

local function formatBitrate(p1): string
	if p1.culled == true then
		return "—"
	end
	local IncomingBitrateKbps = p1.incomingBitrateKbps
	
	if type(IncomingBitrateKbps) == "number" then
		return string.format("%.2f kbps", IncomingBitrateKbps)
	else
		return "—"
	end
end

local function formatCodec(p1): string
	-- upvalues: formatOrDash (copy)
	if p1.culled == true then
		return "—"
	else
		local CodecName = p1.codecName
		
		return formatOrDash(CodecName)
	end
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

local function SubscriptionsTable(p1)
	-- upvalues: RoactModule (copy), TextBoxGray (copy), CellLabelModule (copy), _UDim (copy), _UDim1 (copy), _UDim (copy), _UDim2 (copy), XScale (copy), _UDim3 (copy), NewXScale (copy), _UDim4 (copy), XScale1 (copy), _UDim5 (copy), NewXScale1 (copy), _UDim6 (copy), XScale2 (copy), _UDim7 (copy), NewXScale2 (copy), _UDim8 (copy), XScale3 (copy), HeaderCell (copy), formatOrDash (copy), formatBool (copy)
	local LayoutOrder = p1.layoutOrder
	local T = {}
	
	for LayoutOrder1, Value in p1.subscriptions or {} do
		local IsCulled = Value.culled == true
		local Text = "subscription" .. LayoutOrder1
		local CreateElementFunction3 = RoactModule.createElement
		local Str = "Frame"
		local Properties = {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 20),
			LayoutOrder = LayoutOrder1,
			BackgroundColor3 = TextBoxGray,
			BackgroundTransparency = if IsCulled then 0.6 else 1
		}
		local CreateElementFunction = RoactModule.createElement
		local AudioSsrc: number = Value.audioSsrc
		local Data = {
			text = if type(AudioSsrc) == "number" and AudioSsrc == AudioSsrc and AudioSsrc % 1 == 0 then string.format("0x%08X", AudioSsrc) else "—",
			size = UDim2.new(_UDim, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0)
		}
		local CreateElementFunction2 = RoactModule.createElement
		local FeedReferenceId = Value.feedReferenceId
		local Data1 = {
			text = formatOrDash(FeedReferenceId),
			size = UDim2.new(_UDim1, UDim.new(1, 0)),
			pos = UDim2.new(_UDim, UDim.new(0, 0))
		}
		local CreateElementFunction4 = RoactModule.createElement
		local UserId = Value.userId
		local Data2 = {
			text = formatOrDash(UserId),
			size = UDim2.new(_UDim2, UDim.new(1, 0)),
			pos = UDim2.new(XScale, UDim.new(0, 0))
		}
		local AudioMid = Value.audioMid
		local Data3 = {
			AudioSsrc = CreateElementFunction(CellLabelModule, Data),
			FeedId = CreateElementFunction2(CellLabelModule, Data1),
			UserId = CreateElementFunction4(CellLabelModule, Data2),
			AudioMid = RoactModule.createElement(CellLabelModule, {
				text = formatOrDash(AudioMid),
				size = UDim2.new(_UDim3, UDim.new(1, 0)),
				pos = UDim2.new(NewXScale, UDim.new(0, 0)),
				textTruncate = Enum.TextTruncate.AtEnd
			})
		}
		local CreateElementFunction1 = RoactModule.createElement
		local T1 = {}
		local Formatted = nil
		
		if Value.culled == true then
			Formatted = "—"
		else
			local IncomingBitrateKbps = Value.incomingBitrateKbps
			Formatted = if type(IncomingBitrateKbps) == "number" then string.format("%.2f kbps", IncomingBitrateKbps) else "—"
		end
		T1.text = Formatted
		T1.size = UDim2.new(_UDim4, UDim.new(1, 0))
		T1.pos = UDim2.new(XScale1, UDim.new(0, 0))
		Data3.Bitrate = CreateElementFunction1(CellLabelModule, T1)
		local CreateElementFunction5 = RoactModule.createElement
		local T2 = {}
		local Text1 = nil
		
		if Value.culled == true then
			Text1 = "—"
		else
			local CodecName = Value.codecName
			Text1 = formatOrDash(CodecName)
		end
		T2.text = Text1
		T2.size = UDim2.new(_UDim5, UDim.new(1, 0))
		T2.pos = UDim2.new(NewXScale1, UDim.new(0, 0))
		T2.textTruncate = Enum.TextTruncate.AtEnd
		Data3.Codec = CreateElementFunction5(CellLabelModule, T2)
		local Culled = Value.culled
		Data3.Culled = RoactModule.createElement(CellLabelModule, {
			text = formatBool(Culled),
			size = UDim2.new(_UDim6, UDim.new(1, 0)),
			pos = UDim2.new(XScale2, UDim.new(0, 0))
		})
		local IsMuted = Value.isMuted
		Data3.Muted = RoactModule.createElement(CellLabelModule, {
			text = formatBool(IsMuted),
			size = UDim2.new(_UDim7, UDim.new(1, 0)),
			pos = UDim2.new(NewXScale2, UDim.new(0, 0))
		})
		local IsMutedLocally = Value.isMutedLocally
		Data3.MutedLocally = RoactModule.createElement(CellLabelModule, {
			text = formatBool(IsMutedLocally),
			size = UDim2.new(_UDim8, UDim.new(1, 0)),
			pos = UDim2.new(XScale3, UDim.new(0, 0))
		})
		T[Text] = CreateElementFunction3(Str, Properties, Data3)
	end
	if next(T) == nil then
		T.placeholder = RoactModule.createElement(CellLabelModule, {
			text = "—",
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 20),
			pos = UDim2.new()
		})
	end
	local Frame = RoactModule.createElement("Frame", {
		LayoutOrder = 1,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 20)
	}, {
		AudioSsrc = RoactModule.createElement(HeaderCell, {
			text = "Audio Ssrc",
			size = UDim2.new(_UDim, UDim.new(1, 0)),
			pos = UDim2.new(0, 0, 0, 0)
		}),
		FeedId = RoactModule.createElement(HeaderCell, {
			text = "Feed ID",
			size = UDim2.new(_UDim1, UDim.new(1, 0)),
			pos = UDim2.new(_UDim, UDim.new(0, 0))
		}),
		UserId = RoactModule.createElement(HeaderCell, {
			text = "User ID",
			size = UDim2.new(_UDim2, UDim.new(1, 0)),
			pos = UDim2.new(XScale, UDim.new(0, 0))
		}),
		AudioMid = RoactModule.createElement(HeaderCell, {
			text = "Audio Mid",
			size = UDim2.new(_UDim3, UDim.new(1, 0)),
			pos = UDim2.new(NewXScale, UDim.new(0, 0))
		}),
		Bitrate = RoactModule.createElement(HeaderCell, {
			text = "Bitrate",
			size = UDim2.new(_UDim4, UDim.new(1, 0)),
			pos = UDim2.new(XScale1, UDim.new(0, 0))
		}),
		Codec = RoactModule.createElement(HeaderCell, {
			text = "Codec",
			size = UDim2.new(_UDim5, UDim.new(1, 0)),
			pos = UDim2.new(NewXScale1, UDim.new(0, 0))
		}),
		Culled = RoactModule.createElement(HeaderCell, {
			text = "Culled",
			size = UDim2.new(_UDim6, UDim.new(1, 0)),
			pos = UDim2.new(XScale2, UDim.new(0, 0))
		}),
		Muted = RoactModule.createElement(HeaderCell, {
			text = "Muted",
			size = UDim2.new(_UDim7, UDim.new(1, 0)),
			pos = UDim2.new(NewXScale2, UDim.new(0, 0))
		}),
		MutedLocally = RoactModule.createElement(HeaderCell, {
			text = "Muted Locally",
			size = UDim2.new(_UDim8, UDim.new(1, 0)),
			pos = UDim2.new(XScale3, UDim.new(0, 0))
		})
	})
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = LayoutOrder
	}, {
		UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
		Header = Frame,
		Rows = RoactModule.createElement("Frame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			Rows = RoactModule.createFragment(T)
		})
	})
end

return function(p2)
	-- upvalues: RoactModule (copy), CollapsibleSectionModule (copy), SubscriptionsTable (copy)
	return RoactModule.createElement(CollapsibleSectionModule, { title = "Subscriptions", layoutOrder = p2.layoutOrder }, {
		Table = RoactModule.createElement(SubscriptionsTable, { layoutOrder = 1, subscriptions = p2.subscriptions })
	})
end