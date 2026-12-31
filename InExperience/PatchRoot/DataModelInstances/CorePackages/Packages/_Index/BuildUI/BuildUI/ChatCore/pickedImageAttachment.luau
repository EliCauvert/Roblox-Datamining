local HttpService = game:GetService("HttpService")
local ChatTypesModule = require(script.Parent.chatTypes)

return {
	createLoading = function(PreviewContent, AspectRatio)
		-- upvalues: HttpService (copy)
		local Guid = HttpService:GenerateGUID(false)
		
		return {
			uploadStatus = "uploading",
			id = Guid,
			previewContent = PreviewContent,
			aspectRatio = AspectRatio
		}, Guid
	end,
	withPreview = function(p1, PreviewContent, p2)
		return {
			id = p1.id,
			uploadStatus = p1.uploadStatus or "uploading",
			previewContent = PreviewContent,
			aspectRatio = p2 or p1.aspectRatio
		}
	end,
	approve = function(p1, Text: string)
		return {
			uploadStatus = "uploaded",
			id = p1.id,
			uri = if string.find(Text, "://", 1, true) == nil then `rbxassetid://{Text}` else Text,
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
		
		return p1.uploadStatus == "failed" and (LoadError == nil or ChatTypesModule.isRetryablePickedImageError(LoadError))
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