-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local UseStyleModule = require(Parent.Core.Style.useStyle)
local ReactOtterModule = require(Parent1.ReactOtter)
local Config = { dampingRatio = 1, frequency = 3 }
local Config1 = {
	top = 270,
	topRight = 305,
	right = 0,
	bottomRight = 45,
	bottom = 90,
	bottomLeft = 135,
	left = 180,
	topLeft = 225
}

return function(p1)
	-- upvalues: UseStyleModule (copy), ReactOtterModule (copy), ReactModule (copy), Config (copy), Config1 (copy)
	local Theme = UseStyleModule().Theme
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if p1.showGradient then 0 else 1)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
		if p1.showGradient == false then
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, Config))
		else
			UseAnimatedBindingResult2(ReactOtterModule.spring(0, Config))
		end
	end, { p1.showGradient })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.ZIndex
	}, {
		Overlay = ReactModule.createElement("Frame", {
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.Overlay.Color,
			BackgroundTransparency = Theme.Overlay.Transparency
		}),
		Gradient = ReactModule.createElement("Frame", {
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = UseAnimatedBindingResult
		}, {
			UIGradient = ReactModule.createElement("UIGradient", {
				Rotation = Config1[p1.gradientDirection],
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
					ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))
				}),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(1, 0.89)
				})
			})
		})
	})
end