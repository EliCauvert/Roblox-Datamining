local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)
local HeaderBarContextModule = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlotModule = require(Foundation.Enums.HeaderBarSlot)
local ViewModule = require(Foundation.Components.View)
local ConstantsModule = require(Foundation.Components.HeaderBar.constants)
local UseHeaderBarContextModule = require(Foundation.Components.HeaderBar.useHeaderBarContext)

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseHeaderBarContextModule (copy), FlagsModule (copy), HeaderBarSlotModule (copy), ReactModule (copy), ViewModule (copy), ConstantsModule (copy), HeaderBarContextModule (copy)
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(21)
	local UseHeaderBarContextModuleResult = UseHeaderBarContextModule()
	
	if FlagsModule.FoundationHeaderBarSlotSizing then
		local OnSideWidthChanged = UseHeaderBarContextModuleResult.onSideWidthChanged
		Callback = OnSideWidthChanged
		local CResultEntry: () -> any = CResult[7]
		local CResultEntry1 = CResult[8]
		
		if CResult[6] ~= OnSideWidthChanged then
			CResultEntry = function()
				-- upvalues: Callback (ref), HeaderBarSlotModule (upval)
				return function()
					-- upvalues: Callback (upval), HeaderBarSlotModule (upval)
					if Callback then
						Callback(HeaderBarSlotModule.Trailing, 0)
					end
				end
			end
			
			CResultEntry1 = { Callback }
			CResult[6] = OnSideWidthChanged
			CResult[7] = CResultEntry
			CResult[8] = CResultEntry1
		end
		ReactModule.useLayoutEffect(CResultEntry, CResultEntry1)
		local TestId2 = UseHeaderBarContextModuleResult.testId
		local LeadingWidth = UseHeaderBarContextModuleResult.leadingWidth
		local TrailingWidth = UseHeaderBarContextModuleResult.trailingWidth
		local Text1 = ("" .. tostring(UseHeaderBarContextModuleResult.testId)) .. "--trailing"
		local CResultEntry2: (any) -> () = CResult[10]
		
		if CResult[9] ~= OnSideWidthChanged then
			CResultEntry2 = function(Frame)
				-- upvalues: Callback (ref), HeaderBarSlotModule (upval)
				if Callback then
					Callback(HeaderBarSlotModule.Trailing, Frame.AbsoluteSize.X)
				end
			end
			
			CResult[9] = OnSideWidthChanged
			CResult[10] = CResultEntry2
		end
		local TestId3 = UseHeaderBarContextModuleResult.testId
		local Text2 = ("" .. tostring(TestId3)) .. "--trailing--content"
		local _ = CResult[19]
		local _ = CResult[20]
		local CResultEntry3 = CResult[21]
		
		if CResult[11] ~= p1.children or CResult[12] ~= LeadingWidth or CResult[13] ~= OnSideWidthChanged or CResult[14] ~= TestId3 or CResult[15] ~= TrailingWidth or CResult[16] ~= Text1 or CResult[17] ~= CResultEntry2 or CResult[18] ~= Text2 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row align-y-center gap-small size-0-full auto-x",
				LayoutOrder = 1,
				onAbsoluteSizeChanged = CResultEntry2,
				testId = Text2
			}, p1.children)
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row align-x-right align-y-center size-full",
				ZIndex = 2,
				LayoutOrder = ConstantsModule.TRAILING_LAYOUT_ORDER,
				testId = Text1
			}, { Content = JsxResult })
			CResultEntry3 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, {
				testId = TestId2,
				slot = HeaderBarSlotModule.Trailing,
				leadingWidth = LeadingWidth,
				trailingWidth = TrailingWidth,
				onSideWidthChanged = Callback
			}, JsxResult1)
			CResult[11] = p1.children
			CResult[12] = LeadingWidth
			CResult[13] = OnSideWidthChanged
			CResult[14] = TestId3
			CResult[15] = TrailingWidth
			CResult[16] = Text1
			CResult[17] = CResultEntry2
			CResult[18] = Text2
			CResult[19] = JsxResult
			CResult[20] = JsxResult1
			CResult[21] = CResultEntry3
		end
		return CResultEntry3
	else
		local TestId = UseHeaderBarContextModuleResult.testId
		local TestId1 = UseHeaderBarContextModuleResult.testId
		local Text = ("" .. tostring(TestId1)) .. "--trailing"
		local _ = CResult[4]
		local CResultEntry2 = CResult[5]
		
		if CResult[1] ~= p1.children or CResult[2] ~= TestId1 or CResult[3] ~= Text then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row align-x-right align-y-center shrink gap-small size-full",
				LayoutOrder = ConstantsModule.TRAILING_LAYOUT_ORDER,
				testId = Text
			}, p1.children)
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, { testId = TestId, slot = HeaderBarSlotModule.Trailing }, JsxResult)
			CResult[1] = p1.children
			CResult[2] = TestId1
			CResult[3] = Text
			CResult[4] = JsxResult
			CResult[5] = CResultEntry2
		end
		return CResultEntry2
	end
end