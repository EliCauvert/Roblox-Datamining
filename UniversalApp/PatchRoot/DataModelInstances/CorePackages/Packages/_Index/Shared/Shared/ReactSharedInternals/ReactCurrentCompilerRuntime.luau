return {
	current = nil,
	renderingComponent = nil,
	guardedCacheGranted = false,
	autoMemoKeys = setmetatable({}, { __mode = "k" })
}