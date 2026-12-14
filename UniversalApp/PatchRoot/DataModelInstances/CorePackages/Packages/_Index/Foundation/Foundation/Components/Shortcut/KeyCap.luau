local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local IconModule = require(Foundation.Components.Icon)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.InputPlatform)
local KeyDisplayModule = require(script.Parent.keyDisplay)
local _ = require(script.Parent.useShortcutVariants)

local function KeyCap(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), KeyCap (copy), KeyDisplayModule (copy), IconModule (copy), ViewModule (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(27, KeyCap)
	local ResolveKeyResult = KeyDisplayModule.resolveKey(Frame.keyCode, Frame.platform)
	
	if ResolveKeyResult == nil then
		return nil
	end
	if ResolveKeyResult.kind == "GamepadIcon" then
		local Icon = ResolveKeyResult.icon
		local Text = ("" .. tostring(Frame.testId)) .. "--icon"
		local _ = CgResult[26]
		local CgResultEntry = CgResult[27]
		
		if CgResult[19] ~= Frame.LayoutOrder or CgResult[20] ~= Frame.testId or CgResult[21] ~= Frame.variantProps.capless.tag or CgResult[22] ~= Frame.variantProps.gamepadIcon.size or CgResult[23] ~= Frame.variantProps.gamepadIcon.style or CgResult[24] ~= Icon or CgResult[25] ~= Text then
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Icon,
				size = Frame.variantProps.gamepadIcon.size,
				style = Frame.variantProps.gamepadIcon.style,
				testId = Text
			})
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Frame.variantProps.capless.tag,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			}, { Content = JsxResult1 })
			local TestId = Frame.testId
			local Tag = Frame.variantProps.capless.tag
			local Size = Frame.variantProps.gamepadIcon.size
			local Style = Frame.variantProps.gamepadIcon.style
			CgResult[19] = Frame.LayoutOrder
			CgResult[20] = TestId
			CgResult[21] = Tag
			CgResult[22] = Size
			CgResult[23] = Style
			CgResult[24] = Icon
			CgResult[25] = Text
			CgResult[26] = JsxResult1
			CgResult[27] = CgResultEntry
		end
		return CgResultEntry
	else
		local IsText = ResolveKeyResult.kind == "Text"
		local Padding = nil
		
		if if IsText then (utf8.len(ResolveKeyResult.text) or 0) > 1 else IsText then
			local _UDim = UDim.new(0, Frame.variantProps.capWide.padding)
			local _UDim1 = UDim.new(0, Frame.variantProps.capWide.padding)
			local CgResultEntry = CgResult[3]
			
			if CgResult[1] ~= _UDim or CgResult[2] ~= _UDim1 then
				CgResultEntry = { left = _UDim, right = _UDim1 }
				CgResult[1] = _UDim
				CgResult[2] = _UDim1
				CgResult[3] = CgResultEntry
			end
			Padding = CgResultEntry
		else
			Padding = nil
		end
		local Content = nil
		if ResolveKeyResult.kind == "Icon" then
			local Icon = ResolveKeyResult.icon
			local Text = ("" .. tostring(Frame.testId)) .. "--icon"
			local JsxResult2 = CgResult[12]
			
			if CgResult[8] ~= Frame.variantProps.icon.size or CgResult[9] ~= Frame.variantProps.icon.style or (CgResult[10] ~= Icon or CgResult[11] ~= Text) then
				JsxResult2 = ReactCompilerRuntimeModule.jsx(IconModule, {
					name = Icon,
					size = Frame.variantProps.icon.size,
					style = Frame.variantProps.icon.style,
					testId = Text
				})
				local Style = Frame.variantProps.icon.style
				CgResult[8] = Frame.variantProps.icon.size
				CgResult[9] = Style
				CgResult[10] = Icon
				CgResult[11] = Text
				CgResult[12] = JsxResult2
			end
			Content = JsxResult2
		else
			local Text = ResolveKeyResult.text
			local Text1 = ("" .. tostring(Frame.testId)) .. "--text"
			local JsxResult3 = CgResult[7]
			
			if CgResult[4] ~= Frame.variantProps.text.tag or CgResult[5] ~= Text or CgResult[6] ~= Text1 then
				JsxResult3 = ReactCompilerRuntimeModule.jsx(TextModule, {
					Text = Text,
					tag = Frame.variantProps.text.tag,
					testId = Text1
				})
				CgResult[4] = Frame.variantProps.text.tag
				CgResult[5] = Text
				CgResult[6] = Text1
				CgResult[7] = JsxResult3
			end
			Content = JsxResult3
		end
		local JsxResult = CgResult[18]
		
		if CgResult[13] ~= Frame.LayoutOrder or CgResult[14] ~= Frame.testId or (CgResult[15] ~= Frame.variantProps.cap.tag or CgResult[16] ~= Padding or CgResult[17] ~= Content) then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Frame.variantProps.cap.tag,
				padding = Padding,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			}, { Content = Content })
			local TestId = Frame.testId
			local Tag = Frame.variantProps.cap.tag
			CgResult[13] = Frame.LayoutOrder
			CgResult[14] = TestId
			CgResult[15] = Tag
			CgResult[16] = Padding
			CgResult[17] = Content
			CgResult[18] = JsxResult
		end
		return JsxResult
	end
end

return KeyCap