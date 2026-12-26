-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize

local function fadeStyle(p1, p2, p3)
	local p4 = p3 or 0
	
	return p1:map(function(Scale)
		-- upvalues: p2 (copy), p4 (copy)
		return { Color3 = p2, Transparency = 1 - (1 - p4) * Scale }
	end)
end

local function renderCorner()
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
end

local function renderPressArea(OnStickInputBegan)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		[ReactModule.Event.InputBegan] = OnStickInputBegan
	})
end

local function renderHoldButton(UseTokensResult, Opacity, Name, Position, OnLowerInputBegan, TestId)
	-- upvalues: ReactModule (copy), View (copy), Icon (copy), IconSize (copy), renderPressArea (copy)
	local CreateElementFunction = ReactModule.createElement
	local SurfaceColor3 = UseTokensResult.Color.Surface.Surface_0.Color3
	local A = 0.35
	local Data = {
		tag = "anchor-bottom-right",
		Position = Position,
		Size = UDim2.fromOffset(56, 56),
		backgroundStyle = Opacity:map(function(Scale)
			-- upvalues: SurfaceColor3 (copy), A (copy)
			return {
				Color3 = SurfaceColor3,
				Transparency = 1 - (1 - A) * Scale
			}
		end),
		testId = TestId
	}
	local EmphasisColor3 = UseTokensResult.Color.Content.Emphasis.Color3
	local Transparency = UseTokensResult.Color.Content.Emphasis.Transparency or 0
	
	return CreateElementFunction(View, Data, {
		Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
		Icon = ReactModule.createElement(Icon, {
			name = Name,
			size = IconSize.Medium,
			style = Opacity:map(function(Scale)
				-- upvalues: EmphasisColor3 (copy), Transparency (copy)
				return {
					Color3 = EmphasisColor3,
					Transparency = 1 - (1 - Transparency) * Scale
				}
			end),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		}),
		PressArea = renderPressArea(OnLowerInputBegan)
	})
end

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), View (copy), renderPressArea (copy), renderHoldButton (copy), IconName (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Area = p1.area
	
	if not p1.isVisible or Area == nil or Area.Width <= 0 or Area.Height <= 0 then
		return nil
	else
		local ScaledStickRadius = p1.stickRadius * 2
		local CreateElementFunction1 = ReactModule.createElement
		local Properties = {
			testId = "WorldTouchControls",
			Position = UDim2.fromOffset(Area.Min.X, Area.Min.Y),
			Size = UDim2.fromOffset(Area.Width, Area.Height)
		}
		local CreateElementFunction = ReactModule.createElement
		local SurfaceColor3 = UseTokensResult.Color.Surface.Surface_0.Color3
		local A = 0.5
		local Data = {
			tag = "anchor-bottom-left",
			testId = "WorldTouchControls.Stick",
			Position = UDim2.new(0, 24, 1, -24),
			Size = UDim2.fromOffset(ScaledStickRadius, ScaledStickRadius),
			backgroundStyle = p1.opacity:map(function(Scale)
				-- upvalues: SurfaceColor3 (copy), A (copy)
				return {
					Color3 = SurfaceColor3,
					Transparency = 1 - (1 - A) * Scale
				}
			end)
		}
		local EmphasisColor3 = UseTokensResult.Color.Content.Emphasis.Color3
		local B = 0.15
		
		return CreateElementFunction1(View, Properties, {
			Stick = CreateElementFunction(View, Data, {
				Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
				Knob = ReactModule.createElement(View, {
					tag = "anchor-center-center",
					testId = "WorldTouchControls.Knob",
					Position = p1.knobOffset:map(function(Vector): UDim2
						return UDim2.new(0.5, Vector.X, 0.5, Vector.Y)
					end),
					Size = UDim2.fromOffset(48, 48),
					backgroundStyle = p1.opacity:map(function(Scale)
						-- upvalues: EmphasisColor3 (copy), B (copy)
						return {
							Color3 = EmphasisColor3,
							Transparency = 1 - (1 - B) * Scale
						}
					end)
				}, {
					Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
				}),
				PressArea = renderPressArea(p1.onStickInputBegan)
			}),
			Raise = renderHoldButton(UseTokensResult, p1.opacity, IconName.ChevronLargeUp, UDim2.new(1, -24, 1, -92), p1.onRaiseInputBegan, "WorldTouchControls.Raise"),
			Lower = renderHoldButton(UseTokensResult, p1.opacity, IconName.ChevronLargeDown, UDim2.new(1, -24, 1, -24), p1.onLowerInputBegan, "WorldTouchControls.Lower")
		})
	end
end