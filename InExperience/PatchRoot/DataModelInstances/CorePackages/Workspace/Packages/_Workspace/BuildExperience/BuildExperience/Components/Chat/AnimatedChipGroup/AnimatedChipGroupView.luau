-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagBuildFTUXChipFullBleedModule = require(BuildExperience.Flags.FFlagBuildFTUXChipFullBleed)
local Chip = FoundationModule.Chip
local ChipSize = FoundationModule.Enums.ChipSize
local Radius = FoundationModule.Enums.Radius
local ScrollView = FoundationModule.ScrollView
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local Visibility = FoundationModule.Enums.Visibility

local function AnimatedChipSlot(p1)
	-- upvalues: ReactModule (copy), View (copy), Skeleton (copy), Radius (copy), Chip (copy), ChipSize (copy)
	return ReactModule.createElement(View, { tag = "auto-xy", LayoutOrder = p1.index }, {
		Skeleton = ReactModule.createElement(Skeleton, {
			LayoutOrder = p1.index,
			Position = UDim2.fromOffset(0, 0),
			radius = Radius.Circle,
			Size = UDim2.fromOffset(p1.tokens.Size.Size_2800, p1.tokens.Size.Size_800),
			Visible = p1.animationState.hasStarted:map(function(p2): boolean
				return not p2
			end),
			testId = `PromptChipGroup.Skeleton{p1.index}`
		}),
		Chip = ReactModule.createElement(View, {
			tag = "auto-xy",
			GroupTransparency = p1.animationState.groupTransparency,
			Visible = p1.animationState.hasStarted,
			testId = `PromptChipGroup.Fade{p1.index}`
		}, {
			Content = ReactModule.createElement(Chip, {
				leading = p1.chip.leading,
				onActivated = p1.chip.onActivated,
				size = ChipSize.Medium,
				text = p1.chip.text,
				testId = `PromptChipGroup.Chips--chip-{p0.index}`
			})
		})
	})
end

local function createEdgeFade(Str, XOffset)
	-- upvalues: ReactModule (copy), View (copy)
	local IsLeft = Str == "Left"
	
	return ReactModule.createElement(View, {
		ZIndex = 2,
		tag = "bg-surface-0",
		AnchorPoint = Vector2.new(if IsLeft then 0 else 1, 0),
		Position = UDim2.fromScale(if IsLeft then 0 else 1, 0),
		Size = UDim2.new(0, XOffset, 1, 0),
		testId = `PromptChipGroup.EdgeFade{Str}`
	}, {
		Gradient = ReactModule.createElement("UIGradient", {
			Rotation = if IsLeft then 180 else 0,
			Transparency = NumberSequence.new(1, 0)
		})
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), AnimatedChipSlot (copy), Skeleton (copy), Radius (copy), FFlagBuildFTUXChipFullBleedModule (copy), ScrollView (copy), Visibility (copy), View (copy), createEdgeFade (copy)
	local Elements = {}
	
	for Index, Chip in p1.chips do
		Elements[`Chip{Index}`] = ReactModule.createElement(AnimatedChipSlot, {
			animationState = p1.chipAnimationStates[Index],
			chip = Chip,
			index = Index,
			tokens = p1.tokens
		})
	end
	for i = #p1.chips + 1, #p1.chips + p1.skeletonCount do
		Elements[`Skeleton{i}`] = ReactModule.createElement(Skeleton, {
			LayoutOrder = i,
			radius = Radius.Circle,
			Size = UDim2.fromOffset(p1.tokens.Size.Size_2800, p1.tokens.Size.Size_800),
			testId = `PromptChipGroup.Skeleton{i}`
		})
	end
	local EdgeMargin = if FFlagBuildFTUXChipFullBleedModule then p1.edgeMargin else nil
	
	if EdgeMargin ~= nil then
		Elements.CanvasPadding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, EdgeMargin),
			PaddingRight = UDim.new(0, EdgeMargin)
		})
	end
	local Element = ReactModule.createElement(ScrollView, {
		tag = "size-full-0 auto-y",
		testId = if p1.skeletonCount > 0 then "PromptChipGroup.Skeletons" else nil,
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, p1.tokens.Padding.Small)
		},
		scroll = {
			AutomaticSize = Enum.AutomaticSize.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.fromScale(0, 1),
			ScrollingDirection = Enum.ScrollingDirection.X,
			scrollBarVisibility = Visibility.None
		}
	}, Elements)
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		testId = "PromptChipGroup.Chips",
		ref = p1.chipGroupRef
	}, {
		Scroll = if FFlagBuildFTUXChipFullBleedModule and EdgeMargin ~= nil then nil else Element,
		Bleed = if EdgeMargin == nil then nil else ReactModule.createElement(View, {
			tag = "auto-y",
			testId = "PromptChipGroup.Bleed",
			Position = UDim2.fromOffset(-EdgeMargin, 0),
			Size = UDim2.new(1, 2 * EdgeMargin, 0, 0)
		}, {
			Scroll = Element,
			EdgeFadeLeft = createEdgeFade("Left", EdgeMargin),
			EdgeFadeRight = createEdgeFade("Right", EdgeMargin)
		})
	})
end