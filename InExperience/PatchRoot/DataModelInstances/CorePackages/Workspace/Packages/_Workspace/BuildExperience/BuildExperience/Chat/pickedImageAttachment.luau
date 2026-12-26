-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local ChatTypesModule = require(script.Parent.chatTypes)

return {
	createLoading = function()
		-- upvalues: HttpService (copy)
		local Guid = HttpService:GenerateGUID(false)
		
		return { uploadStatus = "uploading", id = Guid }, Guid
	end,
	withPreview = function(p1, PreviewContent, AspectRatio)
		return {
			uploadStatus = "uploading",
			id = p1.id,
			previewContent = PreviewContent,
			aspectRatio = AspectRatio
		}
	end,
	approve = function(p1, p2)
		return {
			uploadStatus = "uploaded",
			id = p1.id,
			uri = `rbxassetid://{p2}`,
			previewContent = p1.previewContent,
			aspectRatio = p1.aspectRatio
		}
	end,
	fail = function(p1, LoadError)
		return {
			uploadStatus = "failed",
			id = p1.id,
			previewContent = p1.previewContent,
			aspectRatio = p1.aspectRatio,
			loadError = LoadError
		}
	end,
	canRetry = function(p1)
		-- upvalues: ChatTypesModule (copy)
		local LoadError = p1.loadError
		
		return p1.uploadStatus == "failed" and (LoadError ~= nil and ChatTypesModule.isRetryablePickedImageError(LoadError))
	end,
	retry = function(p1)
		return {
			uploadStatus = "uploading",
			id = p1.id,
			previewContent = p1.previewContent,
			aspectRatio = p1.aspectRatio
		}
	end
}