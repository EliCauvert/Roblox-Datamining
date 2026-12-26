-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local GetFFlagDevConsoleVoiceDebugRoleSwitcherModule = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local Map = {
	[VoiceDebugViewerRoleModule.Player] = VoiceDebugRoleConstantsModule.Text.RoleSwitcherPlayer,
	[VoiceDebugViewerRoleModule.Creator] = VoiceDebugRoleConstantsModule.Text.RoleSwitcherCreator,
	[VoiceDebugViewerRoleModule.Builder] = VoiceDebugRoleConstantsModule.Text.RoleSwitcherBuilder
}

local function Segment(SelectedRole, IsSelectedRoleMatch, LayoutOrder, p1)
	-- upvalues: RoactModule (copy), Map (copy), VoiceDebugRoleConstantsModule (copy), ConstantsModule (copy)
	return RoactModule.createElement("TextButton", {
		Text = Map[SelectedRole] or SelectedRole,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstantsModule.ROLE_SWITCHER_SEGMENT_HEIGHT),
		LayoutOrder = LayoutOrder,
		Font = ConstantsModule.Font.MainWindow,
		TextSize = ConstantsModule.DefaultFontSize.MainWindow + VoiceDebugRoleConstantsModule.ROLE_SWITCHER_TEXT_SIZE_DELTA,
		TextColor3 = if IsSelectedRoleMatch then ConstantsModule.Color.Text else ConstantsModule.Color.BorderGray,
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		[RoactModule.Event.Activated] = p1
	}, {
		Padding = RoactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, VoiceDebugRoleConstantsModule.ROLE_SWITCHER_SEGMENT_PADDING_X),
			PaddingRight = UDim.new(0, VoiceDebugRoleConstantsModule.ROLE_SWITCHER_SEGMENT_PADDING_X)
		}),
		Underline = if IsSelectedRoleMatch then RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(VoiceDebugRoleConstantsModule.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 1),
			Position = UDim2.new(VoiceDebugRoleConstantsModule.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 0, 1, 0),
			Size = UDim2.new(1, -VoiceDebugRoleConstantsModule.ROLE_SWITCHER_UNDERLINE_INSET, 0, VoiceDebugRoleConstantsModule.ROLE_SWITCHER_UNDERLINE_HEIGHT),
			BackgroundColor3 = ConstantsModule.Color.SelectedBlue
		}) else nil
	})
end

return function(p1)
	-- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleConstantsModule (copy), RoactModule (copy), Segment (copy)
	if not GetFFlagDevConsoleVoiceDebugRoleSwitcherModule() then
		return nil
	end
	local PermittedRolesResult = VoiceDebugViewerRoleModule.permittedRoles(p1.tabRole)
	
	if #PermittedRolesResult < VoiceDebugRoleConstantsModule.MIN_SWITCHABLE_ROLES then
		return nil
	end
	local Data = {
		UIListLayout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for i, Value in PermittedRolesResult do
		local IsSelectedRoleMatch = p1.selectedRole == Value
		Data[Value] = Segment(Value, IsSelectedRoleMatch, i, function()
			-- upvalues: IsSelectedRoleMatch (copy), p1 (copy), Value (copy)
			if not IsSelectedRoleMatch then
				p1.onRoleSelected(Value)
			end
		end)
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstantsModule.ROLE_SWITCHER_SEGMENT_HEIGHT),
		LayoutOrder = p1.layoutOrder
	}, Data)
end