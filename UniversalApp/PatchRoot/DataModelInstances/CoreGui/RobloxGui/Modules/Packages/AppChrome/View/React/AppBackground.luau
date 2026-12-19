local Parent = script:FindFirstAncestor("AppChrome").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	local ChromeProps = p1.chromeProps
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(ChromeProps.chrome.isRevealingSceneBehind)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(ChromeProps.chrome.insetBackground)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(ChromeProps.chrome.backgroundFills)
	local UseSignalBindingResult3 = SignalsReactModule.useSignalBinding(ChromeProps.chrome.themeBackground)
	local UseSignalBindingResult4 = SignalsReactModule.useSignalBinding(ChromeProps.chrome.containedPanelBox)
	local WindowFrameFunction = p1.windowFrame
	local UseSignalBindingResult5 = SignalsReactModule.useSignalBinding(TypedReactModule.useMemo(function()
		-- upvalues: WindowFrameFunction (copy)
		return WindowFrameFunction or function()
			return nil
		end
	end, { WindowFrameFunction }))
	local UseSignalStateResult = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: WindowFrameFunction (copy), ChromeProps (copy)
		if WindowFrameFunction == nil then
			ChromeProps.chrome.isRevealingSceneBehind(p2)
			
			return false
		else
			local WindowFrameResult = WindowFrameFunction(p2)
			
			return WindowFrameResult ~= nil and not WindowFrameResult.fillsArea
		end
	end, { ChromeProps, WindowFrameFunction }))
	
	local function _(p2)
		return if p2.frame == nil and p2.background.visible and p2.background.contentRight ~= nil then p2.background.insets else nil
	end
	
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult5 (copy), UseSignalBindingResult2 (copy)
		return TypedReactModule.joinBindings({
			frame = UseSignalBindingResult5,
			fills = UseSignalBindingResult2
		}):map(function(p2): UDim
			local Frame = p2.frame
			
			return if Frame and not Frame.fillsArea then UDim.new(0, p2.fills.windowRadius) else UDim.new(0, 0)
		end)
	end, { UseSignalBindingResult5, UseSignalBindingResult2 })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult2 (copy)
		return UseSignalBindingResult2:map(function(p2)
			return p2.surface.Color3
		end)
	end, { UseSignalBindingResult2 })
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult2 (copy)
		return UseSignalBindingResult2:map(function(p2)
			return p2.surface.Transparency
		end)
	end, { UseSignalBindingResult2 })
	local UseMemoResult3 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult3 (copy), UseSignalBindingResult5 (copy)
		return TypedReactModule.joinBindings({
			theme = UseSignalBindingResult3,
			frame = UseSignalBindingResult5
		}):map(function(p2)
			local Theme = p2.theme
			
			if Theme == nil then
				return nil
			end
			local Box = Theme.box
			local Frame = p2.frame
			
			if Frame == nil then
				return {
					image = Theme.image,
					left = Box.left,
					top = Box.top,
					right = Box.right,
					bottom = Box.bottom,
					whole = Box
				}
			else
				local Largest = math.max(Box.left, Frame.rect.x)
				local Largest1 = math.max(Box.top, Frame.rect.y)
				local Smallest = math.min(Box.right, Frame.rect.x + Frame.rect.width)
				local Smallest1 = math.min(Box.bottom, Frame.rect.y + Frame.rect.height)
				
				return if Smallest <= Largest or Smallest1 <= Largest1 then nil else {
					image = Theme.image,
					left = Largest,
					top = Largest1,
					right = Smallest,
					bottom = Smallest1,
					whole = Box
				}
			end
		end)
	end, { UseSignalBindingResult3, UseSignalBindingResult5 })
	local UseMemoResult4 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult4 (copy), UseSignalBindingResult (copy), UseSignalBindingResult5 (copy)
		return TypedReactModule.joinBindings({
			box = UseSignalBindingResult4,
			reveals = UseSignalBindingResult,
			frame = UseSignalBindingResult5
		}):map(function(p2)
			return if p2.reveals or p2.frame ~= nil then nil else p2.box
		end)
	end, {
		UseSignalBindingResult4,
		UseSignalBindingResult,
		UseSignalBindingResult5
	})
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		AppSurface = TypedReactModule.createElement("Frame", {
			Visible = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult5 (copy)
				return TypedReactModule.joinBindings({
					reveals = UseSignalBindingResult,
					frame = UseSignalBindingResult5
				}):map(function(p2): boolean
					return p2.frame ~= nil or not p2.reveals
				end)
			end, { UseSignalBindingResult, UseSignalBindingResult5 }),
			Position = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseSignalBindingResult1 (copy), UseSignalBindingResult5 (copy)
				return TypedReactModule.joinBindings({
					background = UseSignalBindingResult1,
					frame = UseSignalBindingResult5
				}):map(function(p2): UDim2
					local Frame = p2.frame
					local Insets = if p2.frame == nil and p2.background.visible and p2.background.contentRight ~= nil then p2.background.insets else nil
					
					return if Frame then UDim2.fromOffset(Frame.rect.x, Frame.rect.y) elseif Insets then UDim2.fromOffset(0, -Insets.top) else UDim2.fromOffset(0, 0)
				end)
			end, { UseSignalBindingResult1, UseSignalBindingResult5 }),
			Size = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseSignalBindingResult1 (copy), UseSignalBindingResult5 (copy)
				return TypedReactModule.joinBindings({
					background = UseSignalBindingResult1,
					frame = UseSignalBindingResult5
				}):map(function(p2): UDim2
					local Frame = p2.frame
					local Insets = if p2.frame == nil and p2.background.visible and p2.background.contentRight ~= nil then p2.background.insets else nil
					
					return if Frame then UDim2.fromOffset(Frame.rect.width, Frame.rect.height) elseif Insets then UDim2.new(1, Insets.right, 1, Insets.top + Insets.bottom) else UDim2.fromScale(1, 1)
				end)
			end, { UseSignalBindingResult1, UseSignalBindingResult5 }),
			BackgroundColor3 = UseMemoResult1,
			BackgroundTransparency = UseMemoResult2,
			BorderSizePixel = 0,
			ZIndex = p1.zIndex or 0,
			[TypedReactModule.Tag] = "data-testid=AppSurface"
		}, {
			Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UseMemoResult })
		}),
		ThemeBackground = TypedReactModule.createElement(if UseSignalStateResult then "CanvasGroup" else "Frame", {
			ClipsDescendants = not UseSignalStateResult,
			Visible = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult3 (copy)
				return UseMemoResult3:map(function(p2): boolean
					return p2 ~= nil
				end)
			end, { UseMemoResult3 }),
			Position = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult3 (copy)
				return UseMemoResult3:map(function(p2): UDim2
					return if p2 then UDim2.fromOffset(p2.left, p2.top) else UDim2.new()
				end)
			end, { UseMemoResult3 }),
			Size = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult3 (copy)
				return UseMemoResult3:map(function(p2): UDim2
					return if p2 then UDim2.fromOffset(p2.right - p2.left, p2.bottom - p2.top) else UDim2.new()
				end)
			end, { UseMemoResult3 }),
			BackgroundColor3 = UseMemoResult1,
			BackgroundTransparency = UseMemoResult2,
			BorderSizePixel = 0,
			ZIndex = (p1.zIndex or 0) + 1,
			[TypedReactModule.Tag] = "data-testid=AppThemeBackground"
		}, {
			Image = TypedReactModule.createElement("ImageLabel", {
				BackgroundTransparency = 1,
				Image = TypedReactModule.useMemo(function()
					-- upvalues: UseMemoResult3 (copy)
					return UseMemoResult3:map(function(p2)
						return if p2 then p2.image else ""
					end)
				end, { UseMemoResult3 }),
				ScaleType = Enum.ScaleType.Crop,
				Position = TypedReactModule.useMemo(function()
					-- upvalues: UseMemoResult3 (copy)
					return UseMemoResult3:map(function(p2): UDim2
						return if p2 then UDim2.fromOffset(p2.whole.left - p2.left, p2.whole.top - p2.top) else UDim2.new()
					end)
				end, { UseMemoResult3 }),
				Size = TypedReactModule.useMemo(function()
					-- upvalues: UseMemoResult3 (copy)
					return UseMemoResult3:map(function(p2): UDim2
						return if p2 then UDim2.fromOffset(p2.whole.right - p2.whole.left, p2.whole.bottom - p2.whole.top) else UDim2.new()
					end)
				end, { UseMemoResult3 })
			}),
			Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UseMemoResult })
		}),
		ContainedPanel = TypedReactModule.createElement("Frame", {
			Visible = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult4 (copy)
				return UseMemoResult4:map(function(p2): boolean
					return p2 ~= nil
				end)
			end, { UseMemoResult4 }),
			Position = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult4 (copy)
				return UseMemoResult4:map(function(p2)
					return if p2 then p2.position else UDim2.new()
				end)
			end, { UseMemoResult4 }),
			Size = TypedReactModule.useMemo(function()
				-- upvalues: UseMemoResult4 (copy)
				return UseMemoResult4:map(function(p2)
					return if p2 then p2.size else UDim2.new()
				end)
			end, { UseMemoResult4 }),
			BackgroundColor3 = TypedReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult2 (copy)
				return UseSignalBindingResult2:map(function(p2)
					return p2.panel.Color3
				end)
			end, { UseSignalBindingResult2 }),
			BackgroundTransparency = TypedReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult2 (copy)
				return UseSignalBindingResult2:map(function(p2)
					return p2.panel.Transparency
				end)
			end, { UseSignalBindingResult2 }),
			BorderSizePixel = 0,
			ZIndex = (p1.zIndex or 0) + 2,
			[TypedReactModule.Tag] = "data-testid=AppContainedPanel"
		}, {
			Corner = TypedReactModule.createElement("UICorner", {
				CornerRadius = TypedReactModule.useMemo(function()
					-- upvalues: UseSignalBindingResult2 (copy)
					return UseSignalBindingResult2:map(function(p2): UDim
						return UDim.new(0, p2.windowRadius)
					end)
				end, { UseSignalBindingResult2 })
			})
		}),
		InsetBackground = TypedReactModule.createElement("Frame", {
			Visible = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseSignalBindingResult1 (copy), UseSignalBindingResult5 (copy)
				return TypedReactModule.joinBindings({
					background = UseSignalBindingResult1,
					frame = UseSignalBindingResult5
				}):map(function(p2): boolean
					return p2.background.visible and p2.frame == nil
				end)
			end, { UseSignalBindingResult1, UseSignalBindingResult5 }),
			Position = TypedReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult1 (copy)
				return UseSignalBindingResult1:map(function(p2): UDim2
					return UDim2.fromOffset(-p2.insets.left, -p2.insets.top)
				end)
			end, { UseSignalBindingResult1 }),
			Size = TypedReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult1 (copy)
				return UseSignalBindingResult1:map(function(p2): UDim2
					local Insets = p2.insets
					local ContentRight = p2.contentRight
					
					return UDim2.new(if p2.isRailOnly then UDim.new(0, Insets.left + p2.railWidth) elseif ContentRight == nil then UDim.new(1, Insets.left + Insets.right) else UDim.new(0, Insets.left + ContentRight), UDim.new(1, Insets.top + Insets.bottom))
				end)
			end, { UseSignalBindingResult1 }),
			BackgroundColor3 = UseMemoResult1,
			BackgroundTransparency = UseMemoResult2,
			BorderSizePixel = 0,
			ZIndex = p1.zIndex or 0,
			[TypedReactModule.Tag] = "data-testid=AppInsetBackground"
		})
	})
end