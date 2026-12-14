local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local MediaAspectRatioModule = require(Foundation.Enums.MediaAspectRatio)
local MediaOrientationModule = require(Foundation.Enums.MediaOrientation)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	[MediaAspectRatioModule.Ratio1x1] = 1,
	[MediaAspectRatioModule.Ratio5x4] = 1.25,
	[MediaAspectRatioModule.Ratio4x3] = 1.3333333333333333,
	[MediaAspectRatioModule.Ratio3x2] = 1.5,
	[MediaAspectRatioModule.Ratio16x9] = 1.7777777777777777,
	[MediaAspectRatioModule.Ratio2x1] = 2
}
local config1 = {
	testId = "--foundation-media",
	aspectRatio = MediaAspectRatioModule.Ratio1x1,
	orientation = MediaOrientationModule.Landscape
}

local function Media(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), config (copy), MediaOrientationModule (copy), ReactModule (copy), ImageModule (copy), WithCommonPropsModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(6)
	local _ = CResult[2]
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= p1 then
		local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
		local AspectRatio = WithDefaultsModuleResult.aspectRatio
		local Orientation = WithDefaultsModuleResult.orientation
		local CResultEntry1 = CResult[6]
		
		if CResult[4] ~= AspectRatio or CResult[5] ~= Orientation then
			local Entry: number = config[WithDefaultsModuleResult.aspectRatio]
			CResultEntry1 = {
				AspectRatio = if WithDefaultsModuleResult.orientation == MediaOrientationModule.Portrait then 1 / Entry else Entry,
				AspectType = Enum.AspectType.ScaleWithParentSize,
				DominantAxis = Enum.DominantAxis.Width
			}
			CResult[4] = AspectRatio
			CResult[5] = Orientation
			CResult[6] = CResultEntry1
		end
		local Content = WithDefaultsModuleResult.content
		local IsImage: boolean = Content and Content.type == "Image"
		CResultEntry = ReactModule.createElement(ImageModule, (WithCommonPropsModule(WithDefaultsModuleResult, {
			Image = if IsImage then Content.source else nil,
			ScaleType = Enum.ScaleType.Crop,
			Size = UDim2.fromScale(1, 0),
			aspectRatio = CResultEntry1
		})))
		CResult[1] = p1
		CResult[2] = IsImage
		CResult[3] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(Media, true)

return ReactModule.memo(Media)