-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local TextSizeModule = require(Parent.TextSize)
local GetPreferredTextSizeLineBudgetFunction = require(Parent.SduiSharedUtilities).getPreferredTextSizeLineBudget
local SduiTextModule = require(script.Parent.SduiText)
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), SignalsReactModule (copy), TextSizeModule (copy), GetPreferredTextSizeLineBudgetFunction (copy), ReactModule (copy), SduiTextModule (copy), CryoModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseSignalStateResult = SignalsReactModule.useSignalState(function(p2)
		-- upvalues: TextSizeModule (upval)
		return TextSizeModule.getTextSizeStore(p2).getTextSizeOffset(p2)
	end)
	local Largest = math.max(p1.maxLines or 1, 1)
	local FontStyle = p1.fontStyle or UseTokensResult.Typography.BodyMedium
	local NewLargest = Largest * FontStyle.FontSize * FontStyle.LineHeight + GetPreferredTextSizeLineBudgetFunction(UseSignalStateResult, Largest)
	
	return ReactModule.createElement(SduiTextModule, CryoModule.Dictionary.join(p1, {
		automaticSize = CryoModule.None,
		maxLines = CryoModule.None,
		size = UDim2.new(if p1.size then p1.size.X else UDim.new(1, 0), UDim.new(0, (math.ceil(NewLargest)))),
		textWrapped = if p1.textWrapped == nil then Largest > 1 else p1.textWrapped,
		textTruncate = if p1.textTruncate == nil then Enum.TextTruncate.SplitWord else p1.textTruncate
	}))
end