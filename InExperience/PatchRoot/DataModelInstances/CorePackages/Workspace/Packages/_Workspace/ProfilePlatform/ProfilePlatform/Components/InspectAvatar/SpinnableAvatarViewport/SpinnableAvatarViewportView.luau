local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local EditProfileBackgroundModule = require(Parent.EditProfileBackground)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local DisplayBackground = EditProfileBackgroundModule.DisplayBackground
local AnimatedCalloutModule = require(script.Parent.AnimatedCallout)
local UseRevealProgressModule = require(script.Parent.useRevealProgress)
local PINHITSIZE = require(script.Parent.Parent.AvatarSpin.TapTargets).PIN_HIT_SIZE
local _UDim2 = UDim2.fromOffset(-1000, -1000)

local function renderPin(p1, p2)
	-- upvalues: ReactModule (copy), View (copy), PINHITSIZE (copy), _UDim2 (copy), StateLayerAffordance (copy)
	local MapResult = p2.pinStates:map(function(p3)
		-- upvalues: p1 (copy)
		return p3[p1]
	end)
	
	return ReactModule.createElement(View, {
		tag = "anchor-center-center",
		testId = `InspectAvatarPin_{p1}`,
		Size = UDim2.fromOffset(PINHITSIZE, PINHITSIZE),
		Position = MapResult:map(function(p3)
			-- upvalues: _UDim2 (upval)
			return if p3 then UDim2.fromOffset(p3.position.X, p3.position.Y) else _UDim2
		end),
		Visible = MapResult:map(function(p3): boolean
			return p3 ~= nil and p3.opacity > 0
		end),
		onActivated = function()
			-- upvalues: p2 (copy), p1 (copy)
			p2.onPinActivated(p1)
		end,
		stateLayer = { affordance = StateLayerAffordance.None }
	}, {
		Dot = ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center radius-circle",
			Size = MapResult:map(function(p3): UDim2
				local XOffset: number = if p3 and p3.isFocused then 14 else 10
				
				return UDim2.fromOffset(XOffset, XOffset)
			end),
			backgroundStyle = MapResult:map(function(p3)
				-- upvalues: p2 (copy)
				return {
					Color3 = if p3 and p3.isFocused then p2.focusColor else p2.pinColor,
					Transparency = if p3 then 1 - p3.opacity else 1
				}
			end),
			stroke = {
				Thickness = 2,
				Color = p2.pinRingColor,
				Transparency = MapResult:map(function(p3): number
					return if p3 then 1 - p3.opacity * 0.5 else 1
				end)
			}
		})
	})
end

local function renderHint(p1)
	-- upvalues: ReactModule (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), Text (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-xsmall anchor-bottom-center auto-xy padding-x-medium padding-y-xsmall radius-circle bg-over-media-0",
		ZIndex = 7,
		testId = "InspectAvatarSpinHint",
		Position = UDim2.new(0.5, 0, 1, -16)
	}, {
		Icon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = IconName.HandDualArrows,
			size = IconSize.Small
		}),
		Label = ReactModule.createElement(Text, {
			tag = "auto-xy text-label-small content-emphasis",
			LayoutOrder = 2,
			Text = p1.hintText
		})
	})
end

return function(p1)
	-- upvalues: renderPin (copy), UseRevealProgressModule (copy), ReactModule (copy), AnimatedCalloutModule (copy), View (copy), DisplayBackground (copy), renderHint (copy)
	local t = {}
	
	for _, pinItemId in p1.pinItemIds do
		t[`Pin_{pinItemId}`] = renderPin(pinItemId, p1)
	end
	local Ids = {}
	
	for _, callout in p1.callouts do
		table.insert(Ids, callout.id)
	end
	local UseRevealProgressModuleResult = UseRevealProgressModule({
		staggerSeconds = 0.045,
		ids = Ids,
		isShown = p1.areCalloutsShown,
		isInstant = p1.reduceMotion
	})
	local Elements = {}
	local Elements1 = {}
	
	for _, callout1 in p1.callouts do
		local function _(Layer)
			-- upvalues: callout1 (copy), UseRevealProgressModuleResult (copy), p1 (copy)
			return {
				callout = callout1,
				reveal = UseRevealProgressModuleResult.progress,
				settledReveal = UseRevealProgressModuleResult.settled[callout1.id],
				pinStates = p1.pinStates,
				layer = Layer,
				leaderColor = p1.pinColor
			}
		end
		
		Elements[`Leader_{callout1.id}`] = ReactModule.createElement(AnimatedCalloutModule, {
			layer = "leader",
			callout = callout1,
			reveal = UseRevealProgressModuleResult.progress,
			settledReveal = UseRevealProgressModuleResult.settled[callout1.id],
			pinStates = p1.pinStates,
			leaderColor = p1.pinColor
		})
		Elements1[`Card_{callout1.id}`] = ReactModule.createElement(AnimatedCalloutModule, {
			layer = "card",
			callout = callout1,
			reveal = UseRevealProgressModuleResult.progress,
			settledReveal = UseRevealProgressModuleResult.settled[callout1.id],
			pinStates = p1.pinStates,
			leaderColor = p1.pinColor
		})
	end
	return ReactModule.createElement(View, {
		testId = "SpinnableAvatarViewportView",
		ZIndex = 2,
		Size = if p1.showScene then UDim2.new(1, 0, 0, p1.height) else UDim2.fromScale(1, 1)
	}, {
		Scene = if p1.showScene then ReactModule.createElement(DisplayBackground, {
			height = p1.height,
			userId = p1.userId,
			userThumbnail = p1.userThumbnail,
			onSceneReady = p1.onSceneReady
		}) else nil,
		InputLayer = ReactModule.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Active = true,
			Selectable = false,
			ZIndex = 3,
			[ReactModule.Event.InputBegan] = p1.onInputBegan
		}),
		Leaders = ReactModule.createElement(View, { tag = "size-full", ZIndex = 4 }, Elements),
		Pins = ReactModule.createElement(View, { tag = "size-full", ZIndex = 5 }, t),
		Cards = ReactModule.createElement(View, { tag = "size-full", ZIndex = 6 }, Elements1),
		Hint = if p1.showHint then renderHint(p1) else nil
	})
end