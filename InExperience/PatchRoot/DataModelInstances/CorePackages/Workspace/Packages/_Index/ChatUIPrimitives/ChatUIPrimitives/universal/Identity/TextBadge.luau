-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return ReactModule.memo(function(Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		return { Transparency = 0, Color3 = Frame.color }
	end, { Frame.color })
	local Emphasis = UseTokensResult.LightMode.Content.Emphasis
	local Emphasis1 = UseTokensResult.DarkMode.Content.Emphasis
	local Success, Result = pcall(function()
		-- upvalues: Frame (copy), Emphasis (copy), Emphasis1 (copy)
		return Frame.color:GetContrastingColor(Emphasis.Color3, Emphasis1.Color3)
	end)
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-xy padding-x-xsmall padding-y-xxsmall radius-small",
		backgroundStyle = UseMemoResult,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Label = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-caption-medium",
			Text = Frame.text,
			textStyle = if Success and Result == Emphasis.Color3 then Emphasis else Emphasis1
		})
	})
end)