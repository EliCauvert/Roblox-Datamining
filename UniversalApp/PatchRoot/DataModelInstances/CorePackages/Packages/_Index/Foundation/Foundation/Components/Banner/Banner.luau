local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ButtonModule = require(Foundation.Components.Button)
local CardModule = require(Foundation.Components.Card)
local _ = require(Foundation.Components.Types)
local BannerSizeModule = require(Foundation.Enums.BannerSize)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local CardHeaderSizeModule = require(Foundation.Enums.CardHeaderSize)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(script.Parent.Subcomponents.Thumbnail)
local UpsellContentModule = require(script.Parent.Subcomponents.UpsellContent)
local config = {
	testId = "--foundation-banner",
	size = BannerSizeModule.Medium,
	density = CardDensityModule.Default
}

local function Banner(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Banner (copy), WithDefaultsModule (copy), config (copy), CardDensityModule (copy), CardHeaderSizeModule (copy), CardVariantModule (copy), BannerSizeModule (copy), UpsellContentModule (copy), ButtonModule (copy), ButtonVariantModule (copy), InputSizeModule (copy), ReactModule (copy), CardModule (copy), WithCommonPropsModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(34, Banner)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local Primary = if p1.actions then p1.actions.primary else nil
	local config1 = {
		variant = CardVariantModule.Emphasis,
		density = CgResultEntry.density,
		headerSize = if CgResultEntry.density == CardDensityModule.Compact then CardHeaderSizeModule.Small else CardHeaderSizeModule.Medium,
		onActivated = if Primary then Primary.onActivated else nil,
		ref = Ref
	}
	local CgResultEntry2 = nil
	
	if p1.size == BannerSizeModule.Small then
		local Density = CgResultEntry.density
		local Title = CgResultEntry.title
		local Description = CgResultEntry.description
		local OnActivated = if Primary then Primary.onActivated else nil
		local OnClose = if Primary then nil else p1.onClose
		local TestId = CgResultEntry.testId
		local _ = CgResult[33]
		local CgResultEntry1 = CgResult[34]
		
		if CgResult[26] ~= p1.thumbnail or CgResult[27] ~= Density or CgResult[28] ~= Description or CgResult[29] ~= TestId or CgResult[30] ~= Title or CgResult[31] ~= OnActivated or CgResult[32] ~= OnClose then
			local JsxResult = ReactCompilerRuntimeModule.jsx(UpsellContentModule, {
				density = Density,
				title = Title,
				description = Description,
				thumbnail = p1.thumbnail,
				onActivated = OnActivated,
				onClose = OnClose,
				testId = TestId
			})
			CgResultEntry1 = { UpsellContent = JsxResult }
			CgResult[26] = p1.thumbnail
			CgResult[27] = Density
			CgResult[28] = Description
			CgResult[29] = TestId
			CgResult[30] = Title
			CgResult[31] = OnActivated
			CgResult[32] = OnClose
			CgResult[33] = JsxResult
			CgResult[34] = CgResultEntry1
		end
		CgResultEntry2 = CgResultEntry1
	else
		local Secondary = if p1.actions then p1.actions.secondary else nil
		
		if p1.onClose then
			config1.onClose = p1.onClose
		end
		config1.title = CgResultEntry.title
		config1.description = CgResultEntry.description
		local Description: number = if CgResultEntry.density == CardDensityModule.Compact then 2 else 3
		local CgResultEntry3 = CgResult[17]
		
		if CgResult[16] ~= Description then
			CgResultEntry3 = { description = Description }
			CgResult[16] = Description
			CgResult[17] = CgResultEntry3
		end
		config1.lineClamp = CgResultEntry3
		local Media = nil
		
		if typeof(p1.media) == "table" then
			local CgResultEntry4 = CgResult[20]
			
			if CgResult[18] ~= p1.media.image or CgResult[19] ~= p1.media.width then
				CgResultEntry4 = { image = p1.media.image, width = p1.media.width }
				local Width = p1.media.width
				CgResult[18] = p1.media.image
				CgResult[19] = Width
				CgResult[20] = CgResultEntry4
			end
			Media = CgResultEntry4
		else
			Media = p1.media
		end
		config1.media = Media
		local v1 = nil
		
		if Secondary then
			local Text = ("" .. tostring(CgResultEntry.testId)) .. "--secondary-action"
			local _ = CgResult[24]
			local config2 = CgResult[25]
			
			if CgResult[21] ~= Secondary.onActivated or CgResult[22] ~= Secondary.text or CgResult[23] ~= Text then
				local JsxResult = ReactCompilerRuntimeModule.jsx(ButtonModule, {
					LayoutOrder = 1,
					text = Secondary.text,
					onActivated = Secondary.onActivated,
					variant = ButtonVariantModule.SoftEmphasis,
					size = InputSizeModule.Small,
					testId = Text
				})
				config2 = { SecondaryAction = JsxResult }
				local Text1 = Secondary.text
				CgResult[21] = Secondary.onActivated
				CgResult[22] = Text1
				CgResult[23] = Text
				CgResult[24] = JsxResult
				CgResult[25] = config2
			end
			v1 = config2
		else
			v1 = nil
		end
		CgResultEntry2 = v1
	end
	return ReactModule.createElement(CardModule, WithCommonPropsModule(CgResultEntry, config1), CgResultEntry2)
end

ReactCompilerRuntimeModule.am(Banner, true)

return ReactModule.memo(ReactModule.forwardRef(Banner))