local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local GridDebugStyleSheetModule = require(script.Parent.GridDebugStyleSheet)
local ReactModule = require(Foundation.Parent.React)
local StyleSheetContextModule = require(Foundation.Providers.Style.StyleSheetContext)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local GetGridMetricsModule = require(Foundation.Utility.getGridMetrics)
local UseBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local UseResponsiveModule = require(Foundation.Providers.Responsive.useResponsive)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)

local function DebugCol(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), DebugCol (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(5, DebugCol)
	local Size = Frame.size
	local Size1 = if Size then Size else UDim2.new(0, Frame.width or 0, 1, 0)
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.backgroundStyle or CgResult[3] ~= Frame.tag or CgResult[4] ~= Size1 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			Size = Size1,
			backgroundStyle = Frame.backgroundStyle,
			LayoutOrder = Frame.LayoutOrder,
			tag = Frame.tag
		})
		local BackgroundStyle = Frame.backgroundStyle
		local Tag = Frame.tag
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = BackgroundStyle
		CgResult[3] = Tag
		CgResult[4] = Size1
		CgResult[5] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(DebugCol, {
	"LayoutOrder",
	"backgroundStyle",
	"size",
	"tag",
	"width"
})
local config = { debugTransparency = 0.7 }
local list = { false }

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), UseResponsiveModule (copy), UseBreakpointModule (copy), GetGridMetricsModule (copy), BreakpointModule (copy), list (copy), DebugCol (copy), GridDebugStyleSheetModule (copy), ViewModule (copy), TextModule (copy), StyleSheetContextModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(2)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResponsiveModuleResult = UseResponsiveModule()
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseBreakpointModuleResult, UseBreakpointModuleResult2 = UseBreakpointModule(UseStateResult1)
	local GridMetricsModule = GetGridMetricsModule(UseResponsiveModuleResult.config, UseBreakpointModuleResult, UseBreakpointModuleResult2.X)
	local Width = UseResponsiveModuleResult.config.breakpoint.widths[BreakpointModule.XLarge]
	local Entry = list[1]
	
	if Entry == false then
		Entry = {}
		list[1] = Entry
	end
	local JsxResults = {}
	Entry[Enum.ItemLineAlignment.Start] = "position-top-left anchor-top-left"
	Entry[Enum.ItemLineAlignment.Center] = "position-top-center anchor-top-center"
	Entry[Enum.ItemLineAlignment.End] = "position-top-right anchor-top-right"
	local Entry1 = Entry[CResultEntry.align]
	local ColCountDelta = GridMetricsModule.full.colCount - 1
	local LayoutOrder = 1
	local v1 = 1
	while true do
		if v1 == 1 then
			local IsColCountDeltaAbove = ColCountDelta >= LayoutOrder
			
			if not IsColCountDeltaAbove and true then break end
			v1 = 2
		else
			if v1 == 2 then
				v1 = if LayoutOrder < GridMetricsModule.full.colCount then 6 else 7
			elseif v1 == 3 then
				LayoutOrder += 1
				v1 = 1
			elseif v1 == 5 then
				v1 = 3
			elseif v1 == 6 then
				table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(DebugCol, {
					key = "DebugCol" .. tostring(LayoutOrder),
					width = GridMetricsModule.gutterWidth,
					backgroundStyle = {
						Transparency = 0.5,
						Color3 = UseTokensModuleResult.Color.System.Alert.Color3
					},
					LayoutOrder = LayoutOrder
				}))
				v1 = 5
			elseif v1 == 7 then
				v1 = 5
			else
				error("invalid reactive loop state", 0)
			end
		end
	end
	return ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full-full " .. tostring(Entry1) }, {
		GridDebugStyleSheet = ReactCompilerRuntimeModule.jsx(GridDebugStyleSheetModule, {
			breakpoint = UseBreakpointModuleResult,
			ref = UseStateResult2
		}),
		GridDebugMeasureWrapper = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full-0", ref = UseStateResult2_1 }, {
			GridMeasureSizeConstraint = ReactCompilerRuntimeModule.el("UISizeConstraint", { MaxSize = Vector2.new(Width, 1e999) }, nil, ReactCompilerRuntimeModule.P)
		}),
		GridDebugMeasure = ReactCompilerRuntimeModule.jsx(ViewModule, {
			Size = UDim2.new(1, 0, 0, 4),
			backgroundStyle = {
				Color3 = Color3.fromRGB(255, 0, 0),
				Transparency = CResultEntry.debugTransparency
			}
		}),
		GridDebugSizeConstraint = ReactCompilerRuntimeModule.el("UISizeConstraint", { MaxSize = Vector2.new(Width, 1e999) }, nil, ReactCompilerRuntimeModule.P),
		GridDebugSizeLabel = ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "position-top-center anchor-top-center auto-xy padding-xxsmall text-label-small text-truncate-end bg-over-media-300",
			Text = (((((((((("breakpoint: " .. tostring(UseResponsiveModuleResult.config.breakpoint.shortNames[UseBreakpointModuleResult])) .. ", width: ") .. tostring(UseBreakpointModuleResult2.X)) .. ", columns: ") .. tostring(GridMetricsModule.full.colCount)) .. ", maxWidth: ") .. tostring(Width)) .. ", margin: ") .. tostring(GridMetricsModule.margin)) .. ", gapWidth: ") .. tostring(GridMetricsModule.gutterWidth)
		}),
		GridDebug = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "row size-full-full",
			backgroundStyle = {
				Color3 = UseTokensModuleResult.Color.System.Emphasis.Color3,
				Transparency = CResultEntry.debugTransparency
			}
		}, {
			LeftMargin = ReactCompilerRuntimeModule.jsx(DebugCol, {
				LayoutOrder = 0,
				width = GridMetricsModule.margin,
				backgroundStyle = {
					Color3 = UseTokensModuleResult.Color.System.Warning.Color3,
					Transparency = CResultEntry.debugTransparency
				}
			}),
			Columns = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row flex-x-evenly fill size-0-full",
				LayoutOrder = 1,
				backgroundStyle = {
					Color3 = UseTokensModuleResult.Color.System.Emphasis.Color3,
					Transparency = CResultEntry.debugTransparency
				}
			}, JsxResults),
			RightMargin = ReactCompilerRuntimeModule.jsx(DebugCol, {
				LayoutOrder = 2,
				width = GridMetricsModule.margin,
				backgroundStyle = {
					Color3 = UseTokensModuleResult.Color.System.Warning.Color3,
					Transparency = CResultEntry.debugTransparency
				}
			})
		}),
		GridDebugContent = if UseStateResult then ReactCompilerRuntimeModule.jsx(StyleSheetContextModule.Provider, { value = UseStateResult }, ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full-full" }, {
			GridDebugPadding = ReactCompilerRuntimeModule.el("UIPadding", {
				PaddingTop = UDim.new(0, GridMetricsModule.gapHeight * 2)
			}, nil, ReactCompilerRuntimeModule.P),
			GridDebugChildren = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
		})) else nil
	})
end