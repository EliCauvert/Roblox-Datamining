-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatLayoutHorizontalAlignmentChangedModule = require(Actions.ChatLayoutHorizontalAlignmentChanged)
local ChatLayoutVerticalAlignmentChangedModule = require(Actions.ChatLayoutVerticalAlignmentChanged)
local ChatLayoutOffsetsChangedModule = require(Actions.ChatLayoutOffsetsChanged)
local ChatLayoutOffsetsResetModule = require(Actions.ChatLayoutOffsetsReset)
local FFlagExpChatWindowLayoutRulesModule = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)
local Y = game:GetService("GuiService"):GetGuiInset().Y
local Properties = {
	Position = UDim2.new(0, 8, 0, 4),
	AnchorPoint = Vector2.new(0, 0),
	UIListLayoutVerticalAlignment = Enum.VerticalAlignment.Top
}

if FFlagExpChatWindowLayoutRulesModule then
	Properties.HorizontalAlignment = Enum.HorizontalAlignment.Left
	Properties.VerticalAlignment = Enum.VerticalAlignment.Top
	Properties.HorizontalOffset = 8
	Properties.VerticalOffset = 4
end
local Callback = nil
Callback = RoduxModule.createReducer(Properties, {
	[ChatLayoutHorizontalAlignmentChangedModule.name] = function(Frame, p1)
		-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), Dictionary (copy)
		local Position = Frame.Position
		local AnchorPoint = Frame.AnchorPoint
		local HorizontalOffset = if FFlagExpChatWindowLayoutRulesModule then Frame.HorizontalOffset else 8
		
		if p1.value == Enum.HorizontalAlignment.Left then
			Position = UDim2.new(0, HorizontalOffset, Position.Y.Scale, Position.Y.Offset)
			AnchorPoint = Vector2.new(0, AnchorPoint.Y)
		elseif p1.value == Enum.HorizontalAlignment.Center then
			Position = UDim2.new(0.5, 0, Position.Y.Scale, Position.Y.Offset)
			AnchorPoint = Vector2.new(0.5, AnchorPoint.Y)
		elseif p1.value == Enum.HorizontalAlignment.Right then
			Position = UDim2.new(1, -HorizontalOffset, Position.Y.Scale, Position.Y.Offset)
			AnchorPoint = Vector2.new(1, AnchorPoint.Y)
		end
		return Dictionary.join(Frame, {
			Position = Position,
			AnchorPoint = AnchorPoint,
			HorizontalAlignment = if FFlagExpChatWindowLayoutRulesModule then p1.value else nil
		})
	end,
	[ChatLayoutVerticalAlignmentChangedModule.name] = function(Frame, p1)
		-- upvalues: FFlagExpChatWindowLayoutRulesModule (copy), Y (copy), Dictionary (copy)
		local Position = Frame.Position
		local AnchorPoint = Frame.AnchorPoint
		local VerticalOffset = if FFlagExpChatWindowLayoutRulesModule then Frame.VerticalOffset else 4
		
		if p1.value == Enum.VerticalAlignment.Top then
			Position = UDim2.new(Position.X.Scale, Position.X.Offset, 0, VerticalOffset)
			AnchorPoint = Vector2.new(AnchorPoint.X, 0)
		elseif p1.value == Enum.VerticalAlignment.Center then
			Position = UDim2.new(Position.X.Scale, Position.X.Offset, 0.5, -Y)
			AnchorPoint = Vector2.new(AnchorPoint.X, 0.5)
		elseif p1.value == Enum.VerticalAlignment.Bottom then
			Position = UDim2.new(Position.X.Scale, Position.X.Offset, 1, -VerticalOffset)
			AnchorPoint = Vector2.new(AnchorPoint.X, 1)
		end
		return Dictionary.join(Frame, {
			Position = Position,
			AnchorPoint = AnchorPoint,
			UIListLayoutVerticalAlignment = p1.value,
			VerticalAlignment = if FFlagExpChatWindowLayoutRulesModule then p1.value else nil
		})
	end,
	[ChatLayoutOffsetsChangedModule.name] = function(p1, p2)
		-- upvalues: Dictionary (copy), Callback (ref), ChatLayoutHorizontalAlignmentChangedModule (copy), ChatLayoutVerticalAlignmentChangedModule (copy)
		local JoinResult = Dictionary.join(p1, p2.offsets)
		
		return Callback(Callback(JoinResult, ChatLayoutHorizontalAlignmentChangedModule(JoinResult.HorizontalAlignment)), ChatLayoutVerticalAlignmentChangedModule(JoinResult.VerticalAlignment))
	end,
	[ChatLayoutOffsetsResetModule.name] = function(p1)
		-- upvalues: Callback (ref), ChatLayoutOffsetsChangedModule (copy)
		return Callback(p1, ChatLayoutOffsetsChangedModule({ HorizontalOffset = 8, VerticalOffset = 4 }))
	end
})

return Callback