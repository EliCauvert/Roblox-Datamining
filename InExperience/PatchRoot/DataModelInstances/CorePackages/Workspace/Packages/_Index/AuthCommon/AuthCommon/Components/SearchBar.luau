-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local AppFonts = require(Parent.Style).AppFonts
local RoactModule = require(Parent.Roact)
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local GetImageDataFunction = require(Parent.RobloxAppAssets).GetImageData
local LoginSearchBar = RoactModule.PureComponent:extend("LoginSearchBar")

function LoginSearchBar.init(p1)
	p1.state = { longText = false }
	p1.lastInput = 0
	
	function p1.searchTextChanged(Frame)
		-- upvalues: p1 (copy)
		local IsXAbove = Frame.TextBounds.X > Frame.AbsoluteSize.X
		
		if IsXAbove ~= p1.state.longText then
			Frame.TextXAlignment = IsXAbove and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
			spawn(function()
				-- upvalues: p1 (upval), IsXAbove (copy)
				p1:setState({ longText = IsXAbove })
			end)
		end
		if p1.props.TextChanged then
			p1.lastInput += 1
			local LastInput = p1.lastInput
			wait(0.3)
			
			if LastInput == p1.lastInput then
				p1.props.TextChanged(Frame)
			end
		end
	end
end

function LoginSearchBar.render(p1)
	-- upvalues: RoactModule (copy), ImageSetLabel (copy), GetImageDataFunction (copy), AppFonts (copy)
	local Props = p1.props
	local Offset: number = Props.Size.Y.Offset
	local IconSize = Props.IconSize
	local TextColor3 = Props.TextColor3
	
	return RoactModule.createElement(ImageSetLabel, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = Props.Size,
		Position = Props.Position,
		Image = GetImageDataFunction("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
		ImageColor3 = Props.ImageColor3,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(8, 8, 9, 9)
	}, {
		SearchIcon = RoactModule.createElement(ImageSetLabel, {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, IconSize, 0, IconSize),
			Position = UDim2.new(0, Offset * 0.5, 0, Offset * 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Image = GetImageDataFunction("LuaApp/icons/ic-search-new") or "LuaApp/icons/ic-search-new",
			ImageColor3 = TextColor3
		}),
		SearchInput = RoactModule.createElement("TextBox", {
			Size = UDim2.new(1, -Offset - 10, 1, 0),
			Position = UDim2.new(0, Offset, 0, 0),
			TextSize = Props.TextSize,
			TextColor3 = TextColor3,
			PlaceholderText = Props.PlaceholderText,
			PlaceholderColor3 = Props.PlaceholderColor3,
			Font = AppFonts.default:getDefault(),
			TextXAlignment = p1.state.longText and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Text = Props.Text,
			ClearTextOnFocus = false,
			ClipsDescendants = true,
			[RoactModule.Change.Text] = p1.searchTextChanged
		})
	})
end

return LoginSearchBar