local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local TypingIndicatorRowModule = require(script.Parent.Parent.TypingIndicatorRow)
local _ = require(script.Parent.Parent.TypingTypes)
local ParentModule = require(script.Parent)

local function FooterSlot(Frame)
	-- upvalues: SignalsReactModule (copy), ParentModule (copy), ReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(ParentModule.getSettings)
	
	return if UseSignalStateResult.slot == "reserved" then nil else ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Padding = ReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, UseSignalStateResult.gap) }),
		Row = Frame.children
	})
end

local function ReservedSlot(Frame)
	-- upvalues: SignalsReactModule (copy), ParentModule (copy), ReactModule (copy), TypingIndicatorRowModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(ParentModule.getSettings)
	
	if UseSignalStateResult.slot == "reserved" then
		local Store = Frame.store
		local Channel = Frame.channel
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 18 + UseSignalStateResult.gap),
			LayoutOrder = Frame.LayoutOrder
		}, {
			Padding = ReactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, Frame.paddingLeft or 0) }),
			Row = if Store and Channel then ReactModule.createElement(TypingIndicatorRowModule, {
				textSize = 14,
				store = Store,
				channel = Channel,
				textColor = Frame.textColor
			}) else nil
		})
	else
		return nil
	end
end

return {
	wrapFooter = function(Children)
		-- upvalues: ParentModule (copy), ReactModule (copy), FooterSlot (copy)
		return if ParentModule.isCommandsEnabled then ReactModule.createElement(FooterSlot, { children = Children }) else Children
	end,
	createReservedSlot = function(p1)
		-- upvalues: ParentModule (copy), ReactModule (copy), ReservedSlot (copy)
		return if ParentModule.isCommandsEnabled then ReactModule.createElement(ReservedSlot, p1) else nil
	end
}