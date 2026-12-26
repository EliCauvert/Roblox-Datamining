-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ThemeModule = require(game:GetService("CoreGui").RobloxGui.Modules.Settings.Theme)
local RectangleButton = RoactModule.PureComponent:extend("RectangleButton")
RectangleButton.defaultProps = { visible = true }

function RectangleButton.init(p1)
	p1.state = { isHovering = false }
end

function RectangleButton.render(p1)
	-- upvalues: RoactModule (copy), ThemeModule (copy)
	local Size = p1.props.size
	local Position = p1.props.position
	local AnchorPoint = p1.props.anchorPoint
	local LayoutOrder = p1.props.layoutOrder
	local ZIndex = p1.props.zIndex
	local OnClickFunction = p1.props.onClick
	local Visible = p1.props.visible
	local Property = p1.props[RoactModule.Children] or {}
	Property.Border = RoactModule.createElement("UIStroke", {
		Color = ThemeModule.color("DefaultButtonStroke"),
		Transparency = ThemeModule.transparency("DefaultButtonStroke"),
		Thickness = ThemeModule.DefaultStokeThickness
	})
	Property.UICorner = RoactModule.createElement("UICorner", { CornerRadius = ThemeModule.DefaultCornerRadius })
	
	return RoactModule.createElement("ImageButton", {
		BackgroundTransparency = 1,
		Image = "",
		Selectable = false,
		Size = Size,
		Position = Position,
		AnchorPoint = AnchorPoint,
		LayoutOrder = LayoutOrder,
		ZIndex = ZIndex,
		Visible = Visible,
		[RoactModule.Event.InputBegan] = function()
			-- upvalues: p1 (copy)
			p1:setState({ isHovering = true })
		end,
		[RoactModule.Event.InputEnded] = function()
			-- upvalues: p1 (copy)
			p1:setState({ isHovering = false })
		end,
		[RoactModule.Event.Activated] = function()
			-- upvalues: OnClickFunction (copy), p1 (copy)
			if OnClickFunction then
				p1:setState({ isHovering = false })
				OnClickFunction()
			end
		end
	}, {
		ButtonBackgroundUIBlox = RoactModule.createElement("ImageLabel", {
			BackgroundColor3 = ThemeModule.color(if p1.state.isHovering then "DefaultButtonHover" else "DefaultButton"),
			BackgroundTransparency = ThemeModule.transparency(if p1.state.isHovering then "DefaultButtonHover" else "DefaultButton"),
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = ZIndex
		}, Property)
	})
end

return RectangleButton