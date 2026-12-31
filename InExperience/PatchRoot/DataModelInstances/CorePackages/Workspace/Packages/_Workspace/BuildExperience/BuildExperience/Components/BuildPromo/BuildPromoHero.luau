local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local _Vector2 = Vector2.new(320, 180)
local _UDim2 = UDim2.fromScale(0.344, 0.574)
local _UDim2_1 = UDim2.fromScale(0.626, 0.405)
local ScaleDelta = _UDim2_1.Y.Scale - 0.336804839632687
local NewScale = _UDim2.Y.Scale + 0.336804839632687

local function _(p1): number
	-- upvalues: ScaleDelta (copy), _Vector2 (copy)
	return (math.round(p1.Padding.XXLarge - ScaleDelta * _Vector2.Y * p1.Config.UI.Scale))
end

local function glyph(Name, ScaledY: number, Emphasis)
	-- upvalues: ReactModule (copy), Icon (copy)
	return ReactModule.createElement(Icon, {
		ZIndex = 2,
		name = Name,
		size = ScaledY * 0.5,
		style = Emphasis,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5)
	})
end

return {
	BuildPromoHero = function(Frame)
		-- upvalues: FoundationModule (copy), _Vector2 (copy), ReactModule (copy), View (copy), ScaleDelta (copy), _UDim2_1 (copy), glyph (copy), IconName (copy), _UDim2 (copy)
		local UseTokensResult = FoundationModule.Hooks.useTokens()
		local TestId = Frame.testId or "build-promo-hero"
		local ScaledVector = _Vector2 * UseTokensResult.Config.UI.Scale
		local ScaledY = ScaledVector.Y * 0.55
		local _UDim = UDim.new(0, ScaledY * 0.044)
		local Stroke = {
			Transparency = 0.835,
			Color = UseTokensResult.Color.Content.Emphasis.Color3,
			Thickness = ScaledY * 0.012
		}
		
		return ReactModule.createElement(View, {
			tag = "size-full radius-top-large bg-shift-100",
			LayoutOrder = Frame.LayoutOrder,
			testId = TestId
		}, {
			Cards = ReactModule.createElement(View, {
				tag = "anchor-top-center",
				Position = UDim2.new(0.5, 0, 0, (math.round(UseTokensResult.Padding.XXLarge - ScaleDelta * _Vector2.Y * UseTokensResult.Config.UI.Scale))),
				Size = UDim2.fromOffset(ScaledVector.X, ScaledVector.Y)
			}, {
				Back = ReactModule.createElement(View, {
					Rotation = 15,
					tag = "anchor-center-center",
					ZIndex = 1,
					Position = _UDim2_1,
					Size = UDim2.fromOffset(ScaledY, ScaledY),
					cornerRadius = _UDim,
					stroke = Stroke,
					testId = `{TestId}-back`
				}, {
					Glyph = glyph(IconName.LightningBolt, ScaledY, UseTokensResult.Color.Content.Emphasis)
				}),
				Front = ReactModule.createElement(View, {
					Rotation = -15,
					tag = "anchor-center-center bg-surface-100",
					ZIndex = 2,
					Position = _UDim2,
					Size = UDim2.fromOffset(ScaledY, ScaledY),
					cornerRadius = _UDim,
					stroke = Stroke,
					testId = `{TestId}-front`
				}, {
					BandFill = ReactModule.createElement(View, {
						tag = "size-full bg-shift-100",
						ZIndex = 1,
						cornerRadius = _UDim
					}),
					Glyph = glyph(IconName.Nebula, ScaledY, UseTokensResult.Color.Content.Emphasis)
				})
			})
		})
	end,
	getHeight = function(p1): number
		-- upvalues: ScaleDelta (copy), _Vector2 (copy), NewScale (copy)
		return (math.round(math.round(p1.Padding.XXLarge - ScaleDelta * _Vector2.Y * p1.Config.UI.Scale) + NewScale * _Vector2.Y * p1.Config.UI.Scale + p1.Padding.XXLarge))
	end
}