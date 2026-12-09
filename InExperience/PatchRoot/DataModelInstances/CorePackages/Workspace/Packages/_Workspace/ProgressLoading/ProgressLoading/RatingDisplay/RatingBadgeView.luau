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
	local IsCard = Frame.variant == "Card"
	local IsHidden = Frame.hidden == true
	local None = if IsHidden then UseTokensResult.Color.None else nil
	local Size850 = if Frame.compact then UseTokensResult.Size.Size_850 else UseTokensResult.Size.Size_1600
	local _Vector2 = Vector2.new(UseTokensResult.Size.Size_1000 * 7, 1e999)
	
	return ReactModule.createElement(View, {
		testId = "rating-badge",
		tag = {
			["row align-y-center gap-medium auto-xy"] = true,
			["padding-large"] = IsCard,
			["radius-large bg-surface-0"] = IsCard and not IsHidden
		},
		LayoutOrder = Frame.LayoutOrder,
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position,
		ref = Frame.rootRef
	}, {
		Icon = if Icon then ReactModule.createElement(Image, {
			LayoutOrder = 1,
			testId = "rating-badge-icon",
			Image = Icon.image,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Size850 * Icon.aspectRatio, Size850),
			imageStyle = None,
			onLoaded = UseResult
		}) else nil,
		TextColumn = ReactModule.createElement(View, { tag = "col auto-xy", LayoutOrder = 2 }, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = {
					["auto-xy text-title-small text-wrap text-align-x-left"] = true,
					["content-emphasis"] = not IsHidden
				},
				Text = Content.title,
				textStyle = None,
				sizeConstraint = { MaxSize = _Vector2 }
			}),
			Description = if Content.description then ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = {
					["auto-xy text-body-small text-wrap text-align-x-left"] = true,
					["content-muted"] = not IsHidden
				},
				Text = Content.description,
				textStyle = None,
				sizeConstraint = { MaxSize = _Vector2 }
			}) else nil
		})
	})
end)