-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Foundation)

local function fade(p1)
	return {
		Color3 = p1.Color3,
		Transparency = 1 - (1 - (p1.Transparency or 0)) * 0.5
	}
end

return function(p1, p2, p3)
	local Data = if p1 then {
		backgroundStyle = p2.Color.System.Emphasis,
		textStyle = p2.Color.ActionEmphasis.Foreground
	} else {
		backgroundStyle = p2.Color.Shift.Shift_400,
		textStyle = p2.Color.Content.Emphasis
	}
	
	if p3 then
		local BackgroundStyle = Data.backgroundStyle
		local Properties = {
			Color3 = BackgroundStyle.Color3,
			Transparency = 1 - (1 - (BackgroundStyle.Transparency or 0)) * 0.5
		}
		local TextStyle = Data.textStyle
		
		return {
			backgroundStyle = Properties,
			textStyle = {
				Color3 = TextStyle.Color3,
				Transparency = 1 - (1 - (TextStyle.Transparency or 0)) * 0.5
			}
		}
	else
		return Data
	end
end