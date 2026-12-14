local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local LoggerModule = require(Foundation.Utility.Logger)
local ButtonModule = require(Foundation.Components.Button)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseCursorModule = require(Foundation.Providers.Cursor.useCursor)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.ButtonVariant)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local InputSizeModule = require(Foundation.Enums.InputSize)
local config = { testId = "--foundation-toast" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseCursorModule (copy), ReactModule (copy), LoggerModule (copy), InputSizeModule (copy), FillBehaviorModule (copy), DashModule (copy), ButtonModule (copy), UseScaledValueModule (copy), WithCommonPropsModule (copy), ImageModule (copy), TextModule (copy), ViewModule (copy)
	local Actions = nil
	local CResult = ReactCompilerRuntimeModule.c(37)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local UseCursorModuleResult = UseCursorModule({
		radius = UDim.new(0, UseTokensModuleResult.Radius.Medium),
		offset = UseTokensModuleResult.Size.Size_200,
		borderWidth = UseTokensModuleResult.Stroke.Thicker
	})
	Actions = CResultEntry.actions
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Actions (ref), LoggerModule (upval), InputSizeModule (upval), FillBehaviorModule (upval), DashModule (upval), ReactModule (upval), ButtonModule (upval)
		local Elements = {}
		
		if Actions then
			for i, action in Actions do
				if i > 2 then
					LoggerModule:warning(`Toast only supports up to {2} actions`)
					
					return Elements
				end
				Elements["ToastButton" .. i] = ReactModule.createElement(ButtonModule, (DashModule.union(action, {
					LayoutOrder = #Actions - i,
					size = InputSizeModule.Medium,
					fillBehavior = FillBehaviorModule.Fill
				})))
			end
		end
		return Elements
	end, { Actions })
	local IsNotIconMatch: boolean = CResultEntry.icon and CResultEntry.icon ~= ""
	local IsNotTitleMatch: boolean = CResultEntry.title and CResultEntry.title ~= ""
	local IsNotTextMatch: boolean = CResultEntry.text and CResultEntry.text ~= ""
	local Width = CResultEntry.width or UDim.new(0, UseScaledValueModule(400))
	local CResultEntry1 = CResult[7]
	
	if CResult[3] ~= Ref or CResult[4] ~= CResultEntry or CResult[5] ~= UseCursorModuleResult or CResult[6] ~= Width then
		local _UDim2 = UDim2.new(Width, UDim.new())
		local _UDim2_1 = UDim2.fromScale(0.5, 0.1)
		local CResultEntry3 = CResult[9]
		
		if CResult[8] ~= UseCursorModuleResult then
			CResultEntry3 = {
				Selectable = false,
				SelectionImageObject = UseCursorModuleResult
			}
			CResult[8] = UseCursorModuleResult
			CResult[9] = CResultEntry3
		end
		CResultEntry1 = WithCommonPropsModule(CResultEntry, {
			tag = "row gap-small auto-y padding-medium radius-medium bg-over-media-0",
			Size = _UDim2,
			Position = _UDim2_1,
			selection = CResultEntry3,
			ref = Ref
		})
		CResult[3] = Ref
		CResult[4] = CResultEntry
		CResult[5] = UseCursorModuleResult
		CResult[6] = Width
		CResult[7] = CResultEntry1
	end
	local Media = nil
	if IsNotIconMatch then
		local Icon = CResultEntry.icon
		local Text2 = ("" .. tostring(CResultEntry.testId)) .. "--media"
		local CResultEntry4 = CResult[12]
		
		if CResult[10] ~= Icon or CResult[11] ~= Text2 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(ImageModule, {
				LayoutOrder = 1,
				tag = "size-1200-1200",
				Image = Icon,
				testId = Text2
			})
			CResult[10] = Icon
			CResult[11] = Text2
			CResult[12] = CResultEntry4
		end
		Media = CResultEntry4
	else
		Media = nil
	end
	local CResultEntry5 = CResult[15]
	
	if CResult[13] ~= IsNotTitleMatch or CResult[14] ~= IsNotTextMatch then
		CResultEntry5 = {
			["fill self-center auto-y"] = true,
			["col gap-xxsmall"] = IsNotTitleMatch or IsNotTextMatch
		}
		CResult[13] = IsNotTitleMatch
		CResult[14] = IsNotTextMatch
		CResult[15] = CResultEntry5
	end
	local Text = ("" .. tostring(CResultEntry.testId)) .. "--content"
	local Header = nil
	
	if IsNotTitleMatch then
		local Title = CResultEntry.title
		local Text1 = ("" .. tostring(CResultEntry.testId)) .. "--header"
		local JsxResult2 = CResult[18]
		
		if CResult[16] ~= Title or CResult[17] ~= Text1 then
			JsxResult2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-small text-align-x-left text-truncate-end content-emphasis",
				Text = Title,
				testId = Text1
			})
			CResult[16] = Title
			CResult[17] = Text1
			CResult[18] = JsxResult2
		end
		Header = JsxResult2
	else
		Header = nil
	end
	local Body = nil
	if IsNotTextMatch then
		local Text3 = CResultEntry.text
		local Text1 = ("" .. tostring(CResultEntry.testId)) .. "--body"
		local CResultEntry2 = CResult[21]
		
		if CResult[19] ~= Text3 or CResult[20] ~= Text1 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
				Text = Text3,
				testId = Text1
			})
			CResult[19] = Text3
			CResult[20] = Text1
			CResult[21] = CResultEntry2
		end
		Body = CResultEntry2
	else
		Body = nil
	end
	local Actions1 = nil
	if Actions and #Actions > 0 then
		local CResultEntry6 = CResult[24]
		
		if CResult[22] ~= IsNotTitleMatch or CResult[23] ~= IsNotTextMatch then
			CResultEntry6 = {
				["row gap-small size-full-0 auto-y"] = true,
				["padding-top-small"] = IsNotTitleMatch or IsNotTextMatch
			}
			CResult[22] = IsNotTitleMatch
			CResult[23] = IsNotTextMatch
			CResult[24] = CResultEntry6
		end
		local Text3 = ("" .. tostring(CResultEntry.testId)) .. "--actions"
		local JsxResult = CResult[28]
		
		if CResult[25] ~= UseMemoResult or CResult[26] ~= CResultEntry6 or CResult[27] ~= Text3 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 3, tag = CResultEntry6, testId = Text3 }, UseMemoResult)
			CResult[25] = UseMemoResult
			CResult[26] = CResultEntry6
			CResult[27] = Text3
			CResult[28] = JsxResult
		end
		Actions1 = JsxResult
	else
		Actions1 = nil
	end
	local _ = CResult[36]
	local Element = CResult[37]
	
	if CResult[29] ~= CResultEntry1 or CResult[30] ~= Media or CResult[31] ~= CResultEntry5 or (CResult[32] ~= Text or CResult[33] ~= Header or (CResult[34] ~= Body or CResult[35] ~= Actions1)) then
		local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = CResultEntry5, testId = Text }, { Header = Header, Body = Body, Actions = Actions1 })
		Element = ReactModule.createElement(ViewModule, CResultEntry1, { Media = Media, Content = JsxResult1 })
		CResult[29] = CResultEntry1
		CResult[30] = Media
		CResult[31] = CResultEntry5
		CResult[32] = Text
		CResult[33] = Header
		CResult[34] = Body
		CResult[35] = Actions1
		CResult[36] = JsxResult1
		CResult[37] = Element
	end
	return Element
end))