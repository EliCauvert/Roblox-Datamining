local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BannerModule = require(Foundation.Components.Banner)
local _ = require(Foundation.Components.Banner.Banner)
local InternalFloatingElementModule = require(Foundation.Components.InternalFloatingElement)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local BannerSizeModule = require(Foundation.Enums.BannerSize)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local ElevationLayerModule = require(Foundation.Enums.ElevationLayer)
local ScreenRegionModule = require(Foundation.Providers.ScreenRegion.ScreenRegion)
local ScreenRegionKindModule = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { testId = "--foundation-floating-banner" }

local function FloatingBanner(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), ScreenRegionModule (copy), ScreenRegionKindModule (copy), WithCommonPropsModule (copy), ElevationLayerModule (copy), BannerModule (copy), BannerSizeModule (copy), CardDensityModule (copy), ViewModule (copy), InternalFloatingElementModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Callback = nil
	local OnCloseFunction = nil
	local Primary = nil
	local CResult = ReactCompilerRuntimeModule.c(19)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), Callback (ref)
		if not WithDefaultsModuleResult1.isOpen then
			Callback(false)
		end
	end, { WithDefaultsModuleResult1.isOpen })
	OnCloseFunction = WithDefaultsModuleResult1.onClose
	Primary = if WithDefaultsModuleResult1.actions then WithDefaultsModuleResult1.actions.primary else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Primary (ref), Callback (ref)
		return if Primary == nil then nil else {
			primary = {
				onActivated = function()
					-- upvalues: Callback (upval), Primary (upval)
					Callback(true)
					Primary.onActivated()
				end
			}
		}
	end, { Primary })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: OnCloseFunction (ref), Callback (ref)
		return if OnCloseFunction == nil then nil else function()
			-- upvalues: Callback (upval), OnCloseFunction (upval)
			Callback(true)
			OnCloseFunction()
		end
	end, { OnCloseFunction })
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= UseStateResult then
		local NoUseStateResult: boolean = WithDefaultsModuleResult1.isOpen and not UseStateResult
		local OnCloseComplete = WithDefaultsModuleResult1.onCloseComplete
		local CResultEntry1 = CResult[6]
		
		if CResult[5] ~= true then
			CResultEntry1 = {
				region = ScreenRegionModule.Bottom,
				kind = ScreenRegionKindModule.FloatingBanner
			}
			CResult[5] = true
			CResult[6] = CResultEntry1
		end
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, {
			isOpen = NoUseStateResult,
			onCloseComplete = OnCloseComplete,
			layer = ElevationLayerModule.Floating,
			queue = CResultEntry1,
			ref = Ref
		})
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = UseStateResult
		CResult[4] = CResultEntry
	end
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--fill"
	local CResultEntry2 = CResult[8]
	
	if CResult[7] ~= Text then
		CResultEntry2 = {
			LayoutOrder = 1,
			tag = "shadow-overlay-100 size-full-0 auto-y radius-medium bg-surface-200",
			testId = Text
		}
		CResult[7] = Text
		CResult[8] = CResultEntry2
	end
	local Title = WithDefaultsModuleResult1.title
	local Description = WithDefaultsModuleResult1.description
	local Thumbnail = WithDefaultsModuleResult1.thumbnail
	local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--banner"
	local Description1 = WithDefaultsModuleResult.description
	local Thumbnail1 = WithDefaultsModuleResult.thumbnail
	local Title1 = WithDefaultsModuleResult.title
	local _ = CResult[17]
	local _ = CResult[18]
	local CResultEntry3 = CResult[19]
	
	if CResult[9] ~= Description1 or CResult[10] ~= Thumbnail1 or CResult[11] ~= Title1 or CResult[12] ~= UseMemoResult or CResult[13] ~= UseMemoResult1 or CResult[14] ~= CResultEntry or CResult[15] ~= CResultEntry2 or CResult[16] ~= Text1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(BannerModule, {
			size = BannerSizeModule.Small,
			density = CardDensityModule.Compact,
			title = Title,
			description = Description,
			thumbnail = Thumbnail,
			actions = UseMemoResult,
			onClose = UseMemoResult1,
			testId = Text1
		})
		local Element = ReactModule.createElement(ViewModule, CResultEntry2, { Banner = JsxResult })
		CResultEntry3 = ReactModule.createElement(InternalFloatingElementModule, CResultEntry, { Fill = Element })
		CResult[9] = Description1
		CResult[10] = Thumbnail1
		CResult[11] = Title1
		CResult[12] = UseMemoResult
		CResult[13] = UseMemoResult1
		CResult[14] = CResultEntry
		CResult[15] = CResultEntry2
		CResult[16] = Text1
		CResult[17] = JsxResult
		CResult[18] = Element
		CResult[19] = CResultEntry3
	end
	return CResultEntry3
end

ReactCompilerRuntimeModule.am(FloatingBanner, true)

return ReactModule.memo(ReactModule.forwardRef(FloatingBanner))