-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetColorStyleWithTransparencyModule = require(Moments.Utils.getColorStyleWithTransparency)
local MomentContextModule = require(script.Parent.MomentContext)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseSignalStateFunction = SignalsReactModule.useSignalState

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), MomentContextModule (copy), UseSignalStateFunction (copy), GetColorStyleWithTransparencyModule (copy), ReactModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseMomentResult = MomentContextModule.useMoment()
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = UseTokensResult.Color.Common.Scrim.Color3,
		BackgroundTransparency = UseMomentResult.animationRatio:map(function(A: number)
			-- upvalues: GetColorStyleWithTransparencyModule (upval), UseTokensResult (copy)
			return GetColorStyleWithTransparencyModule(UseTokensResult.Color.Common.Scrim, 1 - A).Transparency or 0
		end),
		Active = UseSignalStateFunction(UseMomentResult.store.getIsScrubbing),
		ZIndex = p1.ZIndex
	})
end)