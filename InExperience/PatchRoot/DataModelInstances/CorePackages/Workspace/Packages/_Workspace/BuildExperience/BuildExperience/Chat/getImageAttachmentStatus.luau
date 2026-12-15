local _ = require(script.Parent.chatTypes)
local config = {
	uploading = "Loading",
	uploaded = "Ready",
	failed = "Error"
}

return function(p1)
	-- upvalues: config (copy)
	return if p1.uploadStatus == nil then "Ready" else config[p1.uploadStatus]
end