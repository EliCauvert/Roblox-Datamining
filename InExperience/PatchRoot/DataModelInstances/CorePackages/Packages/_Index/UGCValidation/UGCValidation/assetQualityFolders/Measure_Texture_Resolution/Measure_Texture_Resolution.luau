-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.FULL_BODY,
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
		ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	fflag = require(Parent.flags.getFFlagUGCValidateAQTextureQuality),
	run = function(p1, p2)
		-- upvalues: ErrorSourceStringsModule (copy)
		local MeasureTextureResolution = p2.aqsSummaryData.Measure_Texture_Resolution
		
		if MeasureTextureResolution == nil then
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Texture_Resolution" })
			
			return
		end
		for TextureName, Value in MeasureTextureResolution do
			if TextureName ~= "measurement_score" then
				if Value == nil or Value.score == nil then
					p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Texture_Resolution" })
					break
				end
				if tonumber(Value.score) ~= 100 then
					p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_TextureResolution, {
						textureName = TextureName,
						texture_width = Value.texture_width or "unknown",
						texture_height = Value.texture_height or "unknown"
					})
				end
			end
		end
	end
}