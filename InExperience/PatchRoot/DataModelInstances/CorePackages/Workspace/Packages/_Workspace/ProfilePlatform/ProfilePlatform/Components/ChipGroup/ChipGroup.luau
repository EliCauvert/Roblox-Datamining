-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(ProfilePlatform.Common.Types)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local _UDim2 = UDim2.new(1, 0, 0, 32)

function ChipGroup(p1)
	-- upvalues: ReactModule (copy), Chip (copy), _UDim2 (copy), View (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2_2 (copy), UseStateResult (copy), UseStateResult1 (copy)
		if p1.scrollingEnabledOverride == nil then
			UseStateResult2_2(UseStateResult1 < UseStateResult)
		else
			UseStateResult2_2(p1.scrollingEnabledOverride)
		end
	end, {
		UseStateResult,
		UseStateResult1,
		p1.scrollingEnabledOverride
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), Chip (upval)
		local Elements = {}
		
		for i, Chip1 in ipairs(p1.chips) do
			local Text = if Chip1.count then `{Chip1.count} {Chip1.text}` else Chip1.text
			Elements[i] = ReactModule.createElement(Chip, {
				isChecked = false,
				text = Text,
				onActivated = Chip1.onActivated,
				isDisabled = Chip1.isDisabled or false,
				LayoutOrder = Chip1.layoutOrder or i,
				size = Chip1.size or "Medium",
				leading = Chip1.leading,
				trailing = Chip1.trailing,
				testId = Chip1.testId
			})
		end
		return Elements
	end, { p1.chips })
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.X)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.X)
	end, {})
	
	if #p1.chips == 0 then
		return nil
	else
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = p1.layoutOrder,
			Size = p1.size or _UDim2
		}, {
			DynamicScrollingFrame = ReactModule.createElement("ScrollingFrame", {
				ref = UseRefResult,
				AutomaticCanvasSize = Enum.AutomaticSize.X,
				BackgroundTransparency = 1,
				CanvasSize = p1.size or _UDim2,
				ClipsDescendants = false,
				ElasticBehavior = Enum.ElasticBehavior.Always,
				ScrollBarThickness = 0,
				ScrollingDirection = Enum.ScrollingDirection.X,
				ScrollingEnabled = UseStateResult3,
				Selectable = false,
				Size = p1.size or _UDim2,
				ZIndex = 1,
				[ReactModule.Change.AbsoluteSize] = UseResult
			}, {
				ChipRow = ReactModule.createElement(View, {
					tag = "row gap-small auto-y size-full-0",
					ref = UseRefResult1,
					AutomaticSize = Enum.AutomaticSize.X,
					onAbsoluteSizeChanged = UseResult1
				}, table.unpack(UseMemoResult))
			})
		})
	end
end

return ChipGroup