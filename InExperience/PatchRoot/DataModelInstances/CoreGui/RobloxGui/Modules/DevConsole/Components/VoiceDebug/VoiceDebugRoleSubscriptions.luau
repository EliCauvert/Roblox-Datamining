-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local CellLabelModule = require(script.Parent.Parent.Parent.Components.CellLabel)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleHeaderCellModule = require(script.Parent.VoiceDebugRoleHeaderCell)
local Text = VoiceDebugRoleConstantsModule.Text
local _UDim = UDim.new(VoiceDebugRoleConstantsModule.SUBSCRIPTION_COL_SCALE, 0)
local SsrcColumnIndex = VoiceDebugRoleConstantsModule.SSRC_COLUMN_INDEX
local List = {
	{ key = "culled", header = Text.CulledHeader },
	{ key = "isMuted", header = Text.MutedHeader },
	{ key = "isMutedLocally", header = Text.MutedLocallyHeader }
}

local function columnPos(Scale): UDim2
	-- upvalues: VoiceDebugRoleConstantsModule (copy)
	return UDim2.new(UDim.new(VoiceDebugRoleConstantsModule.SUBSCRIPTION_COL_SCALE * Scale, 0), UDim.new(0, 0))
end

local function formatHexSsrc(A: number)
	-- upvalues: Text (copy)
	if type(A) == "number" and A == A and A % 1 == 0 then
		return string.format(Text.SsrcFormat, A)
	else
		return Text.Unknown
	end
end

local function formatYesNo(SubscriptionEntry) --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Text (copy)
	return if type(SubscriptionEntry) == "boolean" then if SubscriptionEntry then Text.Yes else Text.No else Text.Unknown
end

local function Badge(p1)
	-- upvalues: RoactModule (copy), VoiceDebugRoleConstantsModule (copy), ConstantsModule (copy)
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = p1.size,
		Position = p1.pos
	}, {
		Pill = RoactModule.createElement("TextLabel", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, VoiceDebugRoleConstantsModule.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, VoiceDebugRoleConstantsModule.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstantsModule.BADGE_HEIGHT),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = p1.text,
			Font = ConstantsModule.Font.MainWindow,
			TextSize = ConstantsModule.DefaultFontSize.MainWindow + VoiceDebugRoleConstantsModule.BADGE_TEXT_SIZE_DELTA,
			TextColor3 = VoiceDebugRoleConstantsModule.BADGE_TEXT_COLOR,
			BackgroundColor3 = VoiceDebugRoleConstantsModule.BADGE_BACKGROUND_COLOR
		}, {
			Corner = RoactModule.createElement("UICorner", {
				CornerRadius = UDim.new(0, VoiceDebugRoleConstantsModule.BADGE_CORNER_RADIUS)
			}),
			Padding = RoactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, VoiceDebugRoleConstantsModule.BADGE_PADDING_X),
				PaddingRight = UDim.new(0, VoiceDebugRoleConstantsModule.BADGE_PADDING_X)
			})
		})
	})
end

local function FlagCell(p1)
	-- upvalues: _UDim (copy), VoiceDebugRoleConstantsModule (copy), VoiceDebugViewerRoleModule (copy), RoactModule (copy), Badge (copy), CellLabelModule (copy), Text (copy), formatYesNo (copy)
	local SubscriptionEntry = p1.subscription[p1.field]
	local _UDim2 = UDim2.new(_UDim, UDim.new(1, 0))
	local _UDim2_1 = UDim2.new(UDim.new(VoiceDebugRoleConstantsModule.SUBSCRIPTION_COL_SCALE * p1.index, 0), UDim.new(0, 0))
	
	if p1.viewerRole ~= VoiceDebugViewerRoleModule.Player then
		return RoactModule.createElement(CellLabelModule, {
			text = formatYesNo(SubscriptionEntry),
			size = _UDim2,
			pos = _UDim2_1
		})
	elseif SubscriptionEntry == true then
		return RoactModule.createElement(Badge, {
			text = VoiceDebugRoleConstantsModule.PlayerSubscriptionBadges[p1.field],
			size = _UDim2,
			pos = _UDim2_1
		})
	else
		return nil
	end
end

local function HeaderCell(p1)
	-- upvalues: RoactModule (copy), VoiceDebugRoleHeaderCellModule (copy), _UDim (copy), VoiceDebugRoleConstantsModule (copy)
	return RoactModule.createElement(VoiceDebugRoleHeaderCellModule, {
		text = p1.text,
		size = UDim2.new(_UDim, UDim.new(1, 0)),
		pos = UDim2.new(UDim.new(VoiceDebugRoleConstantsModule.SUBSCRIPTION_COL_SCALE * p1.index, 0), UDim.new(0, 0))
	})
end

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), RoactModule (copy), HeaderCell (copy), Text (copy), SsrcColumnIndex (copy), List (copy), CellLabelModule (copy), _UDim (copy), VoiceDebugRoleConstantsModule (copy), FlagCell (copy), ConstantsModule (copy), CollapsibleSectionModule (copy)
	if not ShouldShowVoiceDebugRoleViewsModule() then
		return nil
	end
	local Subscriptions = p1.subscriptions or {}
	local ViewerRole = p1.viewerRole
	local Data = {
		AudioSsrc = RoactModule.createElement(HeaderCell, { text = Text.AudioSsrcHeader, index = SsrcColumnIndex })
	}
	
	for Index, Value in List do
		Data[Value.key] = RoactModule.createElement(HeaderCell, { text = Value.header, index = Index })
	end
	local Frames = {}
	
	for LayoutOrder, Subscription in Subscriptions do
		local AudioSsrc: number = Subscription.audioSsrc
		local Data1 = {
			AudioSsrc = RoactModule.createElement(CellLabelModule, {
				text = if type(AudioSsrc) == "number" and AudioSsrc == AudioSsrc and AudioSsrc % 1 == 0 then string.format(Text.SsrcFormat, AudioSsrc) else Text.Unknown,
				size = UDim2.new(_UDim, UDim.new(1, 0)),
				pos = UDim2.new(UDim.new(VoiceDebugRoleConstantsModule.SUBSCRIPTION_COL_SCALE * SsrcColumnIndex, 0), UDim.new(0, 0))
			})
		}
		
		for Index1, Value1 in List do
			Data1[Value1.key] = RoactModule.createElement(FlagCell, {
				subscription = Subscription,
				field = Value1.key,
				index = Index1,
				viewerRole = ViewerRole
			})
		end
		Frames["subscription" .. LayoutOrder] = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT),
			LayoutOrder = LayoutOrder,
			BackgroundColor3 = ConstantsModule.Color.TextBoxGray,
			BackgroundTransparency = if Subscription.culled == true then VoiceDebugRoleConstantsModule.CULLED_ROW_TRANSPARENCY else 1
		}, Data1)
	end
	if next(Frames) == nil then
		Frames.placeholder = RoactModule.createElement(CellLabelModule, {
			layoutOrder = 1,
			text = Text.Unknown,
			size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT),
			pos = UDim2.new()
		})
	end
	return RoactModule.createElement(CollapsibleSectionModule, {
		title = Text.SubscriptionsTitle,
		layoutOrder = p1.layoutOrder
	}, {
		Table = RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			Header = RoactModule.createElement("Frame", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstantsModule.ROW_HEIGHT)
			}, Data),
			Rows = RoactModule.createElement("Frame", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}, {
				UIListLayout = RoactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
				Rows = RoactModule.createFragment(Frames)
			})
		})
	})
end