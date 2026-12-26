-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Image = FoundationModule.Image
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function toPresentedOutcome(AssetFetchStatus): string --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	return if AssetFetchStatus == Enum.AssetFetchStatus.Success then "Success" elseif AssetFetchStatus == Enum.AssetFetchStatus.TimedOut then "TimedOut" else "Failure"
end

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Image (copy), Text (copy), toPresentedOutcome (copy)
	local UseTokensResult = UseTokensFunction()
	local Content = Frame.content
	local Icon = Content.icon
	local OnPresentedFunction = Frame.onPresented
	local UseResult = ReactModule.useCallback(function(AssetFetchStatus)
		-- upvalues: OnPresentedFunction (copy), toPresentedOutcome (upval)
		if OnPresentedFunction then
			OnPresentedFunction(toPresentedOutcome(AssetFetchStatus))
		end
	end, { OnPresentedFunction })
	local HasIcon = Icon ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasIcon (copy), OnPresentedFunction (copy)
		if not HasIcon and OnPresentedFunction then
			OnPresentedFunction("NoIcon")
		end
	end, { HasIcon, OnPresentedFunction })
	local IsCard = Frame.variant == "Card"
	local IsHidden = Frame.hidden == true
	local Fade = Frame.fade
	
	local function styleFor(p1)
		-- upvalues: IsHidden (copy), UseTokensResult (copy), Fade (copy)
		if IsHidden then
			return UseTokensResult.Color.None
		elseif Fade then
			return Fade:map(function(Alpha)
				-- upvalues: p1 (copy)
				local Transparency = if p1 and p1.Transparency then p1.Transparency else 0
				
				return {
					Color3 = if p1 then p1.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * Alpha
				}
			end)
		else
			return nil
		end
	end
	
	local Size850 = if Frame.compact then UseTokensResult.Size.Size_850 else UseTokensResult.Size.Size_1600
	local _Vector2 = Vector2.new(UseTokensResult.Size.Size_1000 * 7, math.huge)
	local CreateElementFunction2 = ReactModule.createElement
	local Data = {
		testId = "rating-badge",
		tag = {
			["row align-y-center gap-medium auto-xy"] = true,
			["padding-large"] = IsCard,
			["radius-large bg-surface-0"] = IsCard and not IsHidden
		},
		LayoutOrder = Frame.LayoutOrder,
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position
	}
	local None = nil
	
	if IsCard and not IsHidden then
		local Surface0 = UseTokensResult.Color.Surface.Surface_0
		None = if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(Alpha)
			-- upvalues: Surface0 (copy)
			local Transparency = if Surface0 and Surface0.Transparency then Surface0.Transparency else 0
			
			return {
				Color3 = if Surface0 then Surface0.Color3 else nil,
				Transparency = Transparency + (1 - Transparency) * Alpha
			}
		end) else nil
	else
		None = nil
	end
	Data.backgroundStyle = None
	Data.ref = Frame.rootRef
	local T = {}
	local Icon1 = nil
	
	if Icon then
		local CreateElementFunction = ReactModule.createElement
		local Data1 = {
			LayoutOrder = 1,
			testId = "rating-badge-icon",
			Image = Icon.image,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Size850 * Icon.aspectRatio, Size850)
		}
		local None1 = nil
		
		if IsHidden then
			None1 = UseTokensResult.Color.None
		elseif Fade then
			local v1 = nil
			None1 = Fade:map(function(Alpha)
				-- upvalues: v1 (copy)
				local Transparency = if v1 and v1.Transparency then v1.Transparency else 0
				
				return {
					Color3 = if v1 then v1.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * Alpha
				}
			end)
		else
			None1 = nil
		end
		Data1.imageStyle = None1
		Data1.onLoaded = UseResult
		Icon1 = CreateElementFunction(Image, Data1)
	else
		Icon1 = nil
	end
	T.Icon = Icon1
	local CreateElementFunction1 = ReactModule.createElement
	local Config = { tag = "col auto-xy", LayoutOrder = 2 }
	local Emphasis = UseTokensResult.Color.Content.Emphasis
	local Data2 = {
		Title = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = {
				["auto-xy text-title-small text-wrap text-align-x-left"] = true,
				["content-emphasis"] = not IsHidden
			},
			Text = Content.title,
			textStyle = if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(Alpha)
				-- upvalues: Emphasis (copy)
				local Transparency = if Emphasis and Emphasis.Transparency then Emphasis.Transparency else 0
				
				return {
					Color3 = if Emphasis then Emphasis.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * Alpha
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
			textStyle = if IsHidden then UseTokensResult.Color.None elseif Fade then Fade:map(function(Alpha)
				-- upvalues: Muted (copy)
				local Transparency = if Muted and Muted.Transparency then Muted.Transparency else 0
				
				return {
					Color3 = if Muted then Muted.Color3 else nil,
					Transparency = Transparency + (1 - Transparency) * Alpha
				}
			end) else nil,
			sizeConstraint = { MaxSize = _Vector2 }
		})
	else
		Element = nil
	end
	Data2.Description = Element
	T.TextColumn = CreateElementFunction1(View, Config, Data2)
	
	return CreateElementFunction2(View, Data, T)
end)