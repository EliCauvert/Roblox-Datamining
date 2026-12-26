-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local ReactModule = require(Parent.React)
local _ = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport

return ReactModule.createContext({
	custom = if FFlagAddThumbnailSelectorReport then {} else nil,
	formData = {},
	updateForm = function(_, _) end,
	additionalReportTags = if FFlagAddThumbnailSelectorReport then {} else nil,
	updateAdditionalReportTags = if FFlagAddThumbnailSelectorReport then function(_, _) end else nil
})