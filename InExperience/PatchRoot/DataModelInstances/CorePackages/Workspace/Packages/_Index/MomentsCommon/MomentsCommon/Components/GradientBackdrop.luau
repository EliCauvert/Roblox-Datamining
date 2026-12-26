-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local GetEasingNumberSequenceModule = require(MomentsCommon.Utils.getEasingNumberSequence)
local UseMemoFunction = ReactModule.useMemo
local Config = {
	endingTransparency = 1,
	startingTransparency = 0.4,
	anchorPoint = Vector2.new(0, 0),
	position = UDim2.fromScale(0, 0)
}

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseMemoFunction (copy), GetEasingNumberSequenceModule (copy), ReactModule (copy), View (copy)
	local UnionResult = CryoModule.Dictionary.union(Config, p1)
	
	return ReactModule.createElement(View, {
		tag = "bg-contrast",
		AnchorPoint = UnionResult.anchorPoint,
		cornerRadius = UnionResult.cornerRadius,
		Position = UnionResult.position,
		Size = UnionResult.size,
		ZIndex = UnionResult.zIndex or 1
	}, {
		UIGradient = ReactModule.createElement("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, UnionResult.color3),
				ColorSequenceKeypoint.new(1, UnionResult.color3)
			}),
			Rotation = UnionResult.rotation,
			Transparency = UseMemoFunction(function(): NumberSequence
				-- upvalues: GetEasingNumberSequenceModule (upval), UnionResult (copy)
				return NumberSequence.new(GetEasingNumberSequenceModule(UnionResult.startingTransparency, UnionResult.endingTransparency, 15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
			end, {
				UnionResult.startingTransparency,
				UnionResult.endingTransparency
			})
		})
	})
end