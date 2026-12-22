local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return TypedReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy)
	local ChromeTravel = p1.chromeTravel
	local BackgroundStyle = p1.backgroundStyle
	local TopPadding: number = p1.topPadding
	local Geometry = p1.geometry
	local UseTokensResult = UseTokensFunction()
	
	return TypedReactModule.createElement(FoundationModule.View, {
		LayoutOrder = 1,
		ZIndex = 2,
		ClipsDescendants = false,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y
	}, {
		Translation = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = false,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			Background = TypedReactModule.createElement("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = TypedReactModule.useMemo(function()
					-- upvalues: ChromeTravel (copy)
					return ChromeTravel:map(function(YOffset): UDim2
						return UDim2.new(1, 0, 1, YOffset)
					end)
				end, { ChromeTravel }),
				BackgroundColor3 = if BackgroundStyle then BackgroundStyle.Color3 else UseTokensResult.Color.Surface.Surface_0.Color3,
				BackgroundTransparency = if BackgroundStyle and BackgroundStyle.Transparency ~= nil then BackgroundStyle.Transparency else 0,
				BorderSizePixel = 0,
				ZIndex = 0,
				[TypedReactModule.Tag] = "data-testid=PageStickyBackground"
			}),
			Content = TypedReactModule.createElement(FoundationModule.View, {
				tag = "col size-full-0 auto-y",
				AnchorPoint = Geometry.AnchorPoint,
				Position = Geometry.Position,
				padding = Geometry.padding,
				sizeConstraint = Geometry.sizeConstraint
			}, {
				TopSpacer = if TopPadding > 0 then TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, TopPadding)
				}) else nil,
				Body = TypedReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, {
					Header = if p1.header then TypedReactModule.createElement(p1.header, { viewModel = p1.viewModel, resource = p1.resource }) else p1.content
				})
			})
		})
	})
end)