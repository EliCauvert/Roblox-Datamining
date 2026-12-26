-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local ToolkitModule = require(RecycledInlineLayout.Toolkit)
local TextLeaf = ToolkitModule.TextLeaf

local function clearSelection(TextBox) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	if TextBox == nil then return end
	if TextBox:IsFocused() then
		TextBox:ReleaseFocus()
	end
	TextBox.SelectionStart = -1
	TextBox.CursorPosition = -1
end

local SelectableText, SelectableText2 = ToolkitModule.defineLeaf({
	name = "SelectableText",
	canForceSplit = true,
	view = ReactModule.memo(function(p1)
		-- upvalues: ReactModule (copy), ToolkitModule (copy), SignalsModule (copy), TextLeaf (copy), FoundationModule (copy), clearSelection (copy)
		local UseRefResult = ReactModule.useRef(nil)
		local UseRecyclingAssignmentResult = ToolkitModule.Utils.useRecyclingAssignment()
		ReactModule.useLayoutEffect(function()
			-- upvalues: SignalsModule (upval), UseRecyclingAssignmentResult (copy), UseRefResult (copy), clearSelection (upval)
			local Key = nil
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: UseRecyclingAssignmentResult (upval), Key (ref), UseRefResult (upval), clearSelection (upval)
				local UseRecyclingAssignmentResultResult = UseRecyclingAssignmentResult(p2)
				local Key1 = if UseRecyclingAssignmentResultResult then UseRecyclingAssignmentResultResult.key else nil
				
				if Key1 == nil or Key ~= nil and Key1 ~= Key then
					local Current = UseRefResult.current
					clearSelection(Current)
				end
				Key = Key1 or Key
			end)
		end, { UseRecyclingAssignmentResult })
		ToolkitModule.Utils.useTestId(p1.testId, { UseRefResult })
		local StylePropsResult = TextLeaf.styleProps(p1, FoundationModule.Hooks.useTokens())
		StylePropsResult.BackgroundTransparency = 1
		StylePropsResult.BorderSizePixel = 0
		StylePropsResult.Size = UDim2.fromScale(1, 1)
		StylePropsResult.Text = p1.Text
		StylePropsResult.TextEditable = false
		StylePropsResult.ClearTextOnFocus = false
		StylePropsResult.TextWrapped = false
		StylePropsResult.RichText = false
		StylePropsResult.ref = UseRefResult
		
		return ReactModule.createElement("TextBox", StylePropsResult)
	end),
	props = {
		Text = { layout = "split", delivery = "binding" },
		fontStyle = { layout = "measure", delivery = "binding" },
		SplitBy = { layout = "measure", delivery = "binding" },
		textStyle = { layout = "none", delivery = "binding" }
	},
	measure = TextLeaf.measure,
	split = TextLeaf.split,
	trimStart = TextLeaf.trimStart,
	trimEnd = TextLeaf.trimEnd
})

return {
	SelectableText = SelectableText,
	definition = SelectableText2
}