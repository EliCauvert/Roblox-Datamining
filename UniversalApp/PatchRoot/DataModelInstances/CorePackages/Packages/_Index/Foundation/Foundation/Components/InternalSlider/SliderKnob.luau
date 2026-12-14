local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local KnobModule = require(Foundation.Components.Knob)
local _ = require(Foundation.Components.Types)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local _ = require(Foundation.Enums.InputSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local _ = require(script.Parent.useSliderVariants)
local config = { colorNamespace = ColorNamespaceModule.Inverse }
local list = { false }

local function SliderKnob(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), BlendTransparenciesModule (copy), list (copy), config (copy), KnobModule (copy), PresentationContextModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(7)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return if p1.isVisible then if p1.isDragging then p1.variant.dragStyle else p1.variant.style else { Transparency = 1, Color3 = p1.variant.style.Color3 }
	end, {
		p1.variant.style,
		p1.variant.dragStyle,
		p1.isVisible,
		p1.isDragging
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), BlendTransparenciesModule (upval)
		return if p1.variant.stroke then {
			Color = p1.variant.stroke.Color,
			Thickness = p1.variant.stroke.Thickness,
			Transparency = BlendTransparenciesModule(if typeof(p1.variant.stroke.Transparency) == "number" then p1.variant.stroke.Transparency else nil, if p1.isVisible then 0 else 1)
		} else nil
	end, { p1.variant.stroke, p1.isVisible })
	local Entry = list[1]
	
	if Entry == false then
		Entry = { value = config }
		list[1] = Entry
	end
	local Size = p1.size
	local HasShadow = p1.variant.hasShadow
	local TestId = p1.testId
	local HasShadow1 = p1.variant.hasShadow
	local _ = CResult[6]
	local CResultEntry = CResult[7]
	
	if CResult[1] ~= p1.size or CResult[2] ~= p1.testId or CResult[3] ~= HasShadow1 or CResult[4] ~= UseMemoResult or CResult[5] ~= UseMemoResult1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(KnobModule, {
			size = Size,
			style = UseMemoResult,
			stroke = UseMemoResult1,
			hasShadow = HasShadow,
			testId = TestId
		})
		CResultEntry = ReactModule.createElement(PresentationContextModule.Provider, Entry, { Knob = JsxResult })
		local TestId1 = p1.testId
		CResult[1] = p1.size
		CResult[2] = TestId1
		CResult[3] = HasShadow1
		CResult[4] = UseMemoResult
		CResult[5] = UseMemoResult1
		CResult[6] = JsxResult
		CResult[7] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(SliderKnob, {
	"isDragging",
	"isVisible",
	"size",
	"testId",
	"variant"
})

return SliderKnob