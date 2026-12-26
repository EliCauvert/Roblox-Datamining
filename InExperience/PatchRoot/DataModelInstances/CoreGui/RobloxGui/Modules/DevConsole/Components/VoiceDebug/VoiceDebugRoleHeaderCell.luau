-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), RoactModule (copy), ConstantsModule (copy)
	if ShouldShowVoiceDebugRoleViewsModule() then
		return RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = string.upper(p1.text),
			Size = p1.size,
			Position = p1.pos,
			Font = ConstantsModule.Font.MainWindowHeader,
			TextSize = ConstantsModule.DefaultFontSize.MainWindowHeader,
			TextColor3 = ConstantsModule.Color.BorderGray,
			TextXAlignment = Enum.TextXAlignment.Left
		})
	else
		return nil
	end
end