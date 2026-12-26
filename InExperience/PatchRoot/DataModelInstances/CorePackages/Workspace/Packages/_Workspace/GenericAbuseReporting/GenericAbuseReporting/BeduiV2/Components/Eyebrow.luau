-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local ReactModule = require(GenericAbuseReporting.Parent.React)
local TextWithTranslationModule = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)
local _ = require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), TextWithTranslationModule (copy)
	if p1.eyebrow then
		return ReactModule.createElement(TextWithTranslationModule, {
			tag = "size-full-0 auto-y text-label-large",
			input = p1.eyebrow,
			LayoutOrder = p1.layoutOrder
		})
	else
		return nil
	end
end)