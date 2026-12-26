-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.Parent.Hooks.useMomentProgress)
local GetColorStyleWithTransparencyModule = require(Moments.Utils.getColorStyleWithTransparency)
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function formatTime(Duration: number): string
	local Largest = math.max(0, Duration)
	
	return string.format("%d:%02d", math.floor(Largest / 60), (math.floor(Largest % 60)))
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), formatTime (copy), GetColorStyleWithTransparencyModule (copy), ReactModule (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(Text, {
		tag = "auto-xy text-label-medium content-emphasis",
		Text = Frame.progress:map(function(p1): string
			-- upvalues: formatTime (upval)
			local Largest = math.max(0, p1.time)
			
			return string.format("%s / %s", string.format("%d:%02d", math.floor(Largest / 60), (math.floor(Largest % 60))), formatTime(p1.duration))
		end),
		textStyle = Frame.animationRatio:map(function(A: number)
			-- upvalues: GetColorStyleWithTransparencyModule (upval), UseTokensResult (copy)
			return GetColorStyleWithTransparencyModule(UseTokensResult.Color.Content.Emphasis, 1 - A)
		end),
		LayoutOrder = Frame.LayoutOrder
	})
end)