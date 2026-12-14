local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)
local SizeAnchorModule = require(script.Parent.SizeAnchor)
local ViewModule = require(Foundation.Components.View)
local CalculateSliderValueFractionModule = require(script.Parent.calculateSliderValueFraction)
local _ = require(script.Parent.useSliderVariants)
local _ = require(script.Parent.useSliderThumbs)
local Elements = {
	function(p1)
		return p1.Position
	end,
	function(p1)
		return p1.Size
	end,
	false
}

local function SliderTrack(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), SliderTrack (copy), Elements (copy), CalculateSliderValueFractionModule (copy), FlagsModule (copy), ReactModule (copy), SizeAnchorModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(23, SliderTrack)
	local Tag = p1.bar.tag
	local _UDim2: UDim2 = if p1.isVertical then UDim2.new(0, p1.bar.height, 1, 0) else UDim2.new(1, 0, 0, p1.bar.height)
	local Text = ("" .. tostring(p1.testId)) .. "--bar"
	local Tag1 = p1.fill.tag
	local IsVertical = not p1.isRange and p1.isVertical
	local _Vector2 = if IsVertical then Vector2.new(0, 1) else nil
	local _UDim2_1 = nil
	
	if p1.isRange then
		local ThumbSpan = p1.thumbSpan
		local CgResultEntry = CgResult[2]
		
		if CgResult[1] ~= p1.thumbSpan then
			CgResultEntry = ThumbSpan.map(ThumbSpan, Elements[1])
			CgResult[1] = p1.thumbSpan
			CgResult[2] = CgResultEntry
		end
		_UDim2_1 = CgResultEntry
	else
		_UDim2_1 = if p1.isVertical then UDim2.fromScale(0, 1) else nil
	end
	local Size = nil
	if p1.isRange then
		local ThumbSpan = p1.thumbSpan
		local CgResultEntry = CgResult[11]
		
		if CgResult[10] ~= p1.thumbSpan then
			CgResultEntry = ThumbSpan.map(ThumbSpan, Elements[2])
			CgResult[10] = p1.thumbSpan
			CgResult[11] = CgResultEntry
		end
		Size = CgResultEntry
	else
		local SingleValue = p1.singleValue
		local CgResultEntry1 = CgResult[6]
		
		if CgResult[3] ~= p1.isVertical or CgResult[4] ~= p1.range or CgResult[5] ~= p1.singleValue then
			local MapFunction = SingleValue.map
			local CgResultEntry: (any) -> UDim2 = CgResult[9]
			
			if CgResult[7] ~= p1.isVertical or CgResult[8] ~= p1.range then
				CgResultEntry = function(p2): UDim2
					-- upvalues: CalculateSliderValueFractionModule (upval), p1 (copy)
					local SliderValueFractionModule = CalculateSliderValueFractionModule(p2, p1.range)
					
					return if p1.isVertical then UDim2.fromScale(1, SliderValueFractionModule) else UDim2.fromScale(SliderValueFractionModule, 1)
				end
				
				local Range = p1.range
				CgResult[7] = p1.isVertical
				CgResult[8] = Range
				CgResult[9] = CgResultEntry
			end
			CgResultEntry1 = MapFunction(SingleValue, CgResultEntry)
			local Range = p1.range
			local SingleValue1 = p1.singleValue
			CgResult[3] = p1.isVertical
			CgResult[4] = Range
			CgResult[5] = SingleValue1
			CgResult[6] = CgResultEntry1
		end
		Size = CgResultEntry1
	end
	local Text1 = ("" .. tostring(p1.testId)) .. "--fill"
	local SizeAnchor = nil
	
	if FlagsModule.FoundationSliderAutoSizeFix then
		local Element = Elements[3]
		
		if Element == false then
			Element = ReactModule.createElement(SizeAnchorModule, nil)
			Elements[3] = Element
		end
		SizeAnchor = Element
	else
		SizeAnchor = nil
	end
	local CgResultEntry = CgResult[13]
	
	if CgResult[12] ~= true then
		CgResultEntry = { SizeAnchor = SizeAnchor }
		CgResult[12] = true
		CgResult[13] = CgResultEntry
	end
	local Tag2 = p1.bar.tag
	local Tag21 = p1.fill.tag
	local _ = CgResult[22]
	local JsxResult1 = CgResult[23]
	
	if CgResult[14] ~= Tag2 or (CgResult[15] ~= Tag21 or CgResult[16] ~= _UDim2 or (CgResult[17] ~= Text or CgResult[18] ~= _Vector2 or CgResult[19] ~= _UDim2_1 or CgResult[20] ~= Size or CgResult[21] ~= Text1)) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag1,
			AnchorPoint = _Vector2,
			Position = _UDim2_1,
			Size = Size,
			testId = Text1
		}, CgResultEntry)
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Tag, Size = _UDim2, testId = Text }, { Fill = JsxResult })
		CgResult[14] = Tag2
		CgResult[15] = Tag21
		CgResult[16] = _UDim2
		CgResult[17] = Text
		CgResult[18] = _Vector2
		CgResult[19] = _UDim2_1
		CgResult[20] = Size
		CgResult[21] = Text1
		CgResult[22] = JsxResult
		CgResult[23] = JsxResult1
	end
	return JsxResult1
end

ReactCompilerRuntimeModule.am(SliderTrack, {
	"bar", "fill", "isRange", "isVertical", "range", "singleValue", "testId",
	"thumbSpan"
})

return SliderTrack