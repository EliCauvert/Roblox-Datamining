-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local Object = require(Parent.LuauPolyfill).Object
local CryoModule = require(Parent.Cryo)
local ChatBubbleEnumModule = require(script.Parent.ChatBubbleEnum)
local FoundationModule = require(Parent.Foundation)
local UseCursorFunction = FoundationModule.Hooks.useCursor
local Data = {
	contentWidth = 0,
	isIncoming = false,
	isRepliedTo = false,
	imageTransparency = 0,
	padding = 0,
	hasTail = false,
	imageColor = Color3.new(0, 0, 0),
	onAbsoluteSizeChanged = function(_) end,
	setContentWidth = function(_) end,
	handleEvent = function(_) end,
	containerChildren = {}
}

function ChatBubble(p1)
	-- upvalues: UseCursorFunction (copy), FoundationModule (copy), CryoModule (copy), Data (copy), ChatBubbleEnumModule (copy), ReactModule (copy), Object (copy)
	local UseCursorResult = UseCursorFunction(FoundationModule.Enums.CursorType.RoundedRect)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local _UDim = UDim.new(0, UnionResult.padding or Data.padding)
	local NewTailWidth = ChatBubbleEnumModule.TAIL_WIDTH + (if UnionResult.isRepliedTo then ChatBubbleEnumModule.REPLIED_TO_MARKER_WIDTH + ChatBubbleEnumModule.REPLIED_TO_MARKER_GAP else 0)
	local _UDim2: UDim2 = if UnionResult.isIncoming then UDim2.new(0, NewTailWidth, 0, 0) else UDim2.new(1, -NewTailWidth, 0, 0)
	local ReceivedBubbleWithTail = if UnionResult.hasTail then if UnionResult.isIncoming then ChatBubbleEnumModule.RECEIVED_BUBBLE_WITH_TAIL else ChatBubbleEnumModule.SENT_BUBBLE_WITH_TAIL else ChatBubbleEnumModule.BUBBLE
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UnionResult (copy)
		UnionResult.onAbsoluteSizeChanged(p2)
	end, { UnionResult.onAbsoluteSizeChanged })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UnionResult (copy), _UDim (copy)
		UnionResult.setContentWidth(p2.AbsoluteContentSize.X + _UDim.Offset * 2)
	end, { UnionResult.setContentWidth })
	
	return ReactModule.createElement("ImageLabel", {
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.new(0, UnionResult.contentWidth, 0, 0),
		AnchorPoint = UnionResult.isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0),
		BackgroundTransparency = 1,
		ImageColor3 = UnionResult.imageColor,
		Image = ReceivedBubbleWithTail,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = ChatBubbleEnumModule.SLIDE_CENTER,
		ImageTransparency = UnionResult.imageTransparency,
		Position = _UDim2,
		Selectable = not UnionResult.hasTail,
		SelectionImageObject = UseCursorResult,
		[ReactModule.Change.AbsoluteSize] = UseResult
	}, Object.assign(table.clone(UnionResult.containerChildren), {
		["$margin"] = ReactModule.createElement("UIPadding", {
			PaddingBottom = _UDim,
			PaddingTop = _UDim,
			PaddingRight = _UDim,
			PaddingLeft = _UDim
		}),
		["$layout"] = ReactModule.createElement("UIListLayout", { [ReactModule.Change.AbsoluteContentSize] = UseResult1 })
	}))
end

return ReactModule.memo(ChatBubble)