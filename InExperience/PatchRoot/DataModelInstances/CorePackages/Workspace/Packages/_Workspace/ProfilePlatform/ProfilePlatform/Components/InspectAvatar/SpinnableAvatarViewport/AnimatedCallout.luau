local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AvatarExperienceUIKitModule = require(Parent.AvatarExperienceUIKit)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local ItemCardPriceLine = AvatarExperienceUIKitModule.ItemCardComponents.ItemCardPriceLine
local _ = require(script.Parent.Parent.AvatarSpin.PinSeparation)
local _ = require(script.Parent.Parent.AvatarSpin.CalloutItemInfo)
local _UDim2 = UDim2.fromOffset(-1000, -1000)

local function renderLeader(p1)
	-- upvalues: ReactModule (copy), View (copy), _UDim2 (copy)
	local Callout = p1.callout
	local v1 = nil
	local v2 = nil
	local Config = nil
	local MapResult = ReactModule.joinBindings({ p1.pinStates, p1.reveal }):map(function(Entry)
		-- upvalues: Callout (copy), v1 (ref), v2 (ref), Config (ref)
		local Entry1 = Entry[1][Callout.id]
		local Entry2 = Entry[2][Callout.id] or 0
		
		if Entry1 == v1 and Entry2 == v2 then
			return Config
		end
		v1 = Entry1
		v2 = Entry2
		
		if Entry1 and Entry1.opacity > 0 then
			local ScaledAttachPoint = (Callout.attachPoint - Entry1.position) * Entry2
			Config = {
				midpoint = Entry1.position + ScaledAttachPoint / 2,
				length = ScaledAttachPoint.Magnitude,
				rotation = math.deg((math.atan2(ScaledAttachPoint.Y, ScaledAttachPoint.X))),
				transparency = 1 - 0.8 * Entry2 * Entry1.opacity
			}
			
			return Config
		else
			Config = nil
			
			return nil
		end
	end)
	
	return ReactModule.createElement(View, {
		tag = "anchor-center-center",
		testId = `InspectAvatarCalloutLeader_{Callout.id}`,
		backgroundStyle = MapResult:map(function(p2)
			-- upvalues: p1 (copy)
			return {
				Color3 = p1.leaderColor,
				Transparency = if p2 then p2.transparency else 1
			}
		end),
		Position = MapResult:map(function(p2)
			-- upvalues: _UDim2 (upval)
			return if p2 then UDim2.fromOffset(p2.midpoint.X, p2.midpoint.Y) else _UDim2
		end),
		Size = MapResult:map(function(p2): UDim2
			return UDim2.fromOffset(if p2 then p2.length else 0, 1)
		end),
		Rotation = MapResult:map(function(p2)
			return if p2 then p2.rotation else 0
		end)
	})
end

local function renderCardContent(Callout)
	-- upvalues: ReactModule (copy), View (copy), Text (copy), ItemCardPriceLine (copy), Button (copy), InputSize (copy), ButtonVariant (copy)
	return ReactModule.createElement(View, {
		tag = {
			["col gap-xxsmall padding-small radius-medium bg-over-media-0"] = true,
			["stroke-thick stroke-action-emphasis"] = Callout.isFocused,
			["stroke-standard stroke-muted"] = not Callout.isFocused
		},
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		onActivated = Callout.onActivated,
		testId = `InspectAvatarCallout_{Callout.id}`
	}, {
		Name = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-label-small text-align-x-left text-truncate-end content-emphasis",
			LayoutOrder = 1,
			Text = Callout.name
		}),
		Footer = ReactModule.createElement(View, {
			tag = "row align-x-right align-y-center size-full-0 auto-y",
			LayoutOrder = 2
		}, {
			Price = if Callout.priceLineContent then ReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = 1 }, {
				PriceLine = ReactModule.createElement(ItemCardPriceLine, { content = Callout.priceLineContent })
			}) else nil,
			Buy = if Callout.buyText then ReactModule.createElement(Button, {
				LayoutOrder = 2,
				testId = `InspectAvatarCalloutBuy_{Callout.id}`,
				text = Callout.buyText,
				size = InputSize.XSmall,
				variant = ButtonVariant.Emphasis,
				onActivated = Callout.onBuy
			}) else nil
		})
	})
end

local function renderCard(p1)
	-- upvalues: ReactModule (copy), View (copy), renderCardContent (copy)
	local Callout = p1.callout
	local NewPosition = Callout.position + Callout.size / 2
	local MapResult = if p1.settledReveal == nil then p1.reveal:map(function(p2)
		-- upvalues: Callout (copy)
		return p2[Callout.id] or 0
	end) else nil
	
	return ReactModule.createElement(View, {
		tag = "anchor-center-center",
		Position = UDim2.fromOffset(NewPosition.X, NewPosition.Y),
		Size = UDim2.fromOffset(Callout.size.X + 6, Callout.size.Y + 6),
		GroupTransparency = if MapResult then MapResult:map(function(p2: number): number
			return 1 - p2
		end) else nil,
		scale = if MapResult then MapResult:map(function(p2: number): number
			return p2 * 0.09999999999999998 + 0.9
		end) else nil,
		Visible = if MapResult then MapResult:map(function(p2: number): boolean
			return p2 > 0.01
		end) else nil
	}, { Card = renderCardContent(Callout) })
end

return function(p1)
	-- upvalues: renderLeader (copy), renderCard (copy)
	return if p1.settledReveal == 0 then nil elseif p1.layer == "leader" then renderLeader(p1) else renderCard(p1)
end