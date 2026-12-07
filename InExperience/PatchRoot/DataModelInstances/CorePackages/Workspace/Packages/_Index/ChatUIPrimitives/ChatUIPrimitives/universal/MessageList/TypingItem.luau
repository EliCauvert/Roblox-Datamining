local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local TypingIndicatorRowModule = require(script.Parent.Parent.Typing.TypingIndicatorRow)
local _ = require(script.Parent.groupMessages)

return function(p1)
	-- upvalues: SignalsReactModule (copy), FoundationModule (copy), ReactModule (copy), TypingIndicatorRowModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
	
	return ReactModule.createElement(TypingIndicatorRowModule, {
		store = UseSignalStateResult.store,
		channel = UseSignalStateResult.channel,
		textColor = FoundationModule.Hooks.useTokens().Color.Content.Muted.Color3
	})
end