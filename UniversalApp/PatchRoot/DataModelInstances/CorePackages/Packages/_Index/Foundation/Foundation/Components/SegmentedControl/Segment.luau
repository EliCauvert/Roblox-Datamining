local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.FillBehavior)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Enums.SegmentedControlVariant)
local DevAssertModule = require(Foundation.Utility.devAssert)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local UseSegmentedControlVariantsModule = require(script.Parent.useSegmentedControlVariants)

local function Segment(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Segment (copy), FlagsModule (copy), UseTokensModule (copy), UseSegmentedControlVariantsModule (copy), DevAssertModule (copy), WithCommonPropsModule (copy), IconModule (copy), TextModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(21, Segment)
	local Variant = if FlagsModule.FoundationSegmentedControlBeta then p1.variant else nil
	local FillBehavior = if FlagsModule.FoundationSegmentedControlBeta then p1.fillBehavior else nil
	local UseSegmentedControlVariantsModuleResult = UseSegmentedControlVariantsModule(UseTokensModule(), p1.size, if FlagsModule.FoundationSegmentedControlBeta then Variant else nil, if FlagsModule.FoundationSegmentedControlBeta then FillBehavior else nil, p1.isCircular, if FlagsModule.FoundationSegmentedControlBeta then p1.isActive else nil)
	DevAssertModule(p1.text == nil or p1.icon == nil, "Segment: `text` and `icon` are mutually exclusive. Only one can be provided.")
	local HasIcon = p1.icon ~= nil
	local Variant1 = nil
	local Name = nil
	local Icon = nil
	
	if HasIcon then
		local Name1 = nil
		local Variant11 = nil
		if typeof(p1.icon) == "table" then
			local Icon1 = p1.icon
			Name1 = Icon1.name
			Variant11 = Icon1.variant
		else
			Name1 = p1.icon
			Variant11 = nil
		end
		Name = Name1
		Variant1 = Variant11
		Icon = UseSegmentedControlVariantsModuleResult.icon
	else
		Name = nil
		Variant1 = nil
		Icon = nil
	end
	local Tag = UseSegmentedControlVariantsModuleResult.segment.tag
	local CgResultEntry = CgResult[4]
	
	if CgResult[1] ~= p1 or CgResult[2] ~= Ref or CgResult[3] ~= Tag then
		local Tag1 = UseSegmentedControlVariantsModuleResult.segment.tag
		local CgResultEntry1: () -> () = CgResult[7]
		
		if CgResult[5] ~= p1.id or CgResult[6] ~= p1.onActivated then
			CgResultEntry1 = function()
				-- upvalues: p1 (copy)
				p1.onActivated(p1.id)
			end
			
			local OnActivated = p1.onActivated
			CgResult[5] = p1.id
			CgResult[6] = OnActivated
			CgResult[7] = CgResultEntry1
		end
		CgResultEntry = WithCommonPropsModule(p1, { tag = Tag1, onActivated = CgResultEntry1, ref = Ref })
		CgResult[1] = p1
		CgResult[2] = Ref
		CgResult[3] = Tag
		CgResult[4] = CgResultEntry
	end
	local Text = nil
	if HasIcon then
		local Size = Icon.size
		local Style = Icon.style
		local Text1 = if FlagsModule.FoundationSegmentedControlBeta then ("" .. tostring(p1.testId)) .. "--icon" else nil
		local CgResultEntry2 = CgResult[18]
		
		if CgResult[13] ~= Text1 or CgResult[14] ~= Name or CgResult[15] ~= Variant1 or CgResult[16] ~= Size or CgResult[17] ~= Style then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Name,
				variant = Variant1,
				size = Size,
				style = Style,
				testId = Text1
			})
			CgResult[13] = Text1
			CgResult[14] = Name
			CgResult[15] = Variant1
			CgResult[16] = Size
			CgResult[17] = Style
			CgResult[18] = CgResultEntry2
		end
		Text = CgResultEntry2
	else
		local Tag2 = UseSegmentedControlVariantsModuleResult.text.tag
		local Text1 = p1.text
		local Style1 = if FlagsModule.FoundationSegmentedControlBeta then UseSegmentedControlVariantsModuleResult.text.style else nil
		local Text2 = if FlagsModule.FoundationSegmentedControlBeta then ("" .. tostring(p1.testId)) .. "--text" else nil
		local JsxResult = CgResult[12]
		
		if CgResult[8] ~= p1.text or CgResult[9] ~= Tag2 or CgResult[10] ~= Style1 or CgResult[11] ~= Text2 then
			JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = Tag2,
				Text = Text1,
				textStyle = Style1,
				testId = Text2
			})
			CgResult[8] = p1.text
			CgResult[9] = Tag2
			CgResult[10] = Style1
			CgResult[11] = Text2
			CgResult[12] = JsxResult
		end
		Text = JsxResult
	end
	local Element = CgResult[21]
	
	if CgResult[19] ~= CgResultEntry or CgResult[20] ~= Text then
		Element = ReactModule.createElement(ViewModule, CgResultEntry, { Text = Text })
		CgResult[19] = CgResultEntry
		CgResult[20] = Text
		CgResult[21] = Element
	end
	return Element
end

return ReactModule.memo(ReactModule.forwardRef(Segment))