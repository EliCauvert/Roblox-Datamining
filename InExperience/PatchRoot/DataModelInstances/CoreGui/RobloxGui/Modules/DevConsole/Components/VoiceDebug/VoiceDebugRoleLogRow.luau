local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), RoactModule (copy), ConstantsModule (copy)
	return if ShouldShowVoiceDebugRoleViewsModule() then RoactModule.createElement("TextLabel", {
		BackgroundTransparency = 1,
		Text = p1.text,
		Size = UDim2.new(1, 0, 1, 0),
		LayoutOrder = p1.layoutOrder,
		Font = ConstantsModule.Font.MainWindow,
		TextSize = ConstantsModule.DefaultFontSize.MainWindow,
		TextColor3 = p1.textColor or ConstantsModule.Color.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd
	}) else nil
end