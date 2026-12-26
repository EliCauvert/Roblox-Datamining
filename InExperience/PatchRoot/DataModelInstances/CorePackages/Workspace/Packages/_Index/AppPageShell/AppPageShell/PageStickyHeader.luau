-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(AppPageShell.PageTypes)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy)
	local TopPadding: number = p1.topPadding
	local BackgroundStyle = p1.backgroundStyle
	local Slots = p1.slots
	local ChromeHeight = p1.chromeHeight or 0
	local UseTokensResult = UseTokensFunction()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), ChromeHeight (copy)
		return UseBindingResult:map(function(p2): UDim2
			-- upvalues: ChromeHeight (upval)
			return UDim2.new(1, 0, 0, p2 + ChromeHeight)
		end)
	end, { UseBindingResult, ChromeHeight })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Slots (copy)
		if Slots == nil or next(Slots) == nil then
			return nil
		end
		local T = {}
		
		for i, Slot in Slots do
			T[`Sticky{i}`] = Slot
		end
		return T
	end, { Slots })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy)
		return UseBindingResult:map(function(YOffset): UDim2
			return UDim2.new(1, 0, 0, YOffset)
		end)
	end, { UseBindingResult })
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.Y)
	end, {})
	
	if UseMemoResult1 == nil then
		return nil
	else
		return ReactModule.createElement(View, {
			LayoutOrder = 1,
			ZIndex = 2,
			ClipsDescendants = false,
			Size = UseMemoResult2
		}, {
			Translation = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				ClipsDescendants = false,
				[ReactModule.Change.AbsoluteSize] = UseResult
			}, {
				Background = ReactModule.createElement("Frame", {
					BorderSizePixel = 0,
					ZIndex = 0,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UseMemoResult,
					BackgroundColor3 = if BackgroundStyle then BackgroundStyle.Color3 else UseTokensResult.Color.Surface.Surface_0.Color3,
					BackgroundTransparency = if BackgroundStyle and BackgroundStyle.Transparency ~= nil then BackgroundStyle.Transparency else 0
				}),
				Content = ReactModule.createElement(View, { tag = `col size-full-0 auto-y {p1.tag or ""}` }, {
					TopSpacer = if TopPadding and TopPadding > 0 then ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						LayoutOrder = 1,
						Size = UDim2.new(1, 0, 0, TopPadding)
					}) else nil,
					Body = ReactModule.createElement(View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, UseMemoResult1)
				})
			})
		})
	end
end)