local function _(Layer)
	return { layer = Layer }
end

return table.freeze({
	ServeThumbnailsFromEdge = { layer = "CoreServices.Thumbnail.ServeThumbnailsFromEdge" }
})