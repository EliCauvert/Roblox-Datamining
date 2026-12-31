local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Image = FoundationModule.Image
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function _(AssetFetchStatus): string
	return if AssetFetchStatus == Enum.AssetFetchStatus.Success then "Success" elseif AssetFetchStatus == Enum.AssetFetchStatus.TimedOut then "TimedOut" else "Failure"
end

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Image (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local Content = Frame.content
	local Icon = Content.icon
	local OnPresentedFunction = Frame.onPresented
	local UseResult = ReactModule.useCallback(function(AssetFetchStatus)
		-- upvalues: OnPresentedFunction (copy)
		if OnPresentedFunction then
			OnPresentedFunction(if AssetFetchStatus == Enum.AssetFetchStatus.Success then "Success" elseif AssetFetchStatus == Enum.AssetFetchStatus.TimedOut then "TimedOut" else "Failure")
		end
	end, { OnPresentedFunction })
	local HasIcon = Icon ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasIcon (copy), OnPresentedFunction (copy)
		if not HasIcon and OnPresentedFunction then
			OnPresentedFunction("NoIcon")
		end
	end, { HasIcon, OnPresentedFunction })
	local IsHidden = Frame.hidden == true
	local Fade = Frame.fade
	
	local function _(p1)
		-- upvalues: IsHidden (copy), UseTokensResult (copy), Fade (copy)
		return if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(p2)
			-- upvalues: p1 (copy)
			local Transparency = if p1 and p1.Transparency then p1.Transparency else 0
			
			return {
				Color3 = if p1 then p1.Color3 else nil,
				Transparency = Transparency + (1 - Transparency) * p2
			}
		end) else nil
	end
	
	local Surface0 = UseTokensResult.Color.Surface.Surface_0
	local BackdropOverlay = Frame.backdropOverlay
	local SurfaceColor3 = Surface0.Color3
	local BackdropOverlayColor3 = if BackdropOverlay then BackdropOverlay.Color3 else nil
	
	if BackdropOverlay and SurfaceColor3 and BackdropOverlayColor3 then
		Surface0 = {
			Color3 = SurfaceColor3:Lerp(BackdropOverlayColor3, 1 - (BackdropOverlay.Transparency or 0)),
			Transparency = Surface0.Transparency
		}
	end
	local Size850 = if Frame.compact then UseTokensResult.Size.Size_850 else UseTokensResult.Size.Size_1600
	local _Vector2 = Vector2.new(UseTokensResult.Size.Size_1000 * 7, 1e999)
	local CreateElementFunction = ReactModule.createElement
	local config = {
		testId = "rating-badge",
		tag = {
			["row align-y-center gap-medium auto-xy padding-large"] = true,
			["radius-large bg-surface-0"] = not IsHidden
		},
		LayoutOrder = Frame.LayoutOrder,
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position,
		backgroundStyle = if IsHidden then nil else (if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(p1)
			-- upvalues: Surface0 (copy)
			local Transparency = if Surface0 and Surface0.Transparency then Surface0.Transparency else 0
			
			return {
				Color3 = if Surface0 then Surface0.Color3 else nil,
				Transparency = Transparency + (1 - Transparency) * p1
			}
		end) else nil) or (if BackdropOverlay then Surface0 else nil),
		ref = Frame.rootRef
	}
	local t = {}
	local Icon1 = nil
	
	if Icon then
		local CreateElementFunction1 = ReactModule.createElement
		local config1 = {
			LayoutOrder = 1,
			testId = "rating-badge-icon",
			Image = Icon.image,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Size850 * Icon.aspectRatio, Size850)
		}
		local None = nil
		
		if IsHidden then
			None = UseTokensResult.Color.None
		elseif Fade then
			local v1 = nil
			None = Fade:map(function(p1)
				-- upvalues: v1 (copy)
				local Transparency = if v1 and v1.Transparency then v1.Transparency else 0
				
				return {
					Color3 = if v1 then v1.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * p1
				}
			end)
		else
			None = nil
		end
		config1.imageStyle = None
		config1.onLoaded = UseResult
		Icon1 = CreateElementFunction1(Image, config1)
	else
		Icon1 = nil
	end
	t.Icon = Icon1
	local CreateElementFunction2 = ReactModule.createElement
	local config2 = { tag = "col auto-xy", LayoutOrder = 2 }
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local config3 = {
		Title = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = {
				["auto-xy text-title-small text-wrap text-align-x-left"] = true,
				["content-emphasis"] = not IsHidden
			},
			Text = Content.title,
			textStyle = if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(p1)
				-- upvalues: Emphasis (copy)
				local Transparency = if Emphasis and Emphasis.Transparency then Emphasis.Transparency else 0
				
				return {
					Color3 = if Emphasis then Emphasis.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * p1
				}
			end) else nil,
			sizeConstraint = { MaxSize = _Vector2 }
		})
	}
	local Element = nil
	
	if Content.description then
		local Muted = UseTokensResult.Color.Content.Muted
		Element = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = {
				["auto-xy text-body-small text-wrap text-align-x-left"] = true,
				["content-muted"] = not IsHidden
			},
			Text = Content.description,
			textStyle = if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(p1)
				-- upvalues: Muted (copy)
				local Transparency = if Muted and Muted.Transparency then Muted.Transparency else 0
				
				return {
					Color3 = if Muted then Muted.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * p1
				}
			end) else nil,
			sizeConstraint = { MaxSize = _Vector2 }
		})
	else
		Element = nil
	end
	config3.Description = Element
	t.TextColumn = CreateElementFunction2(View, config2, config3)
	
	return CreateElementFunction(View, config, t)
end)