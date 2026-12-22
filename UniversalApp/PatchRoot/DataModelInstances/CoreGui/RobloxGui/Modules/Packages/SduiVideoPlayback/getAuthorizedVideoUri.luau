local UrlEncodeFunction = require(script:FindFirstAncestor("SduiVideoPlayback").Parent.HttpClient.buildRequest).urlEncode

return function(p1, p2)
	-- upvalues: UrlEncodeFunction (copy)
	return if p2 == nil or p2 == "" then p1 else `{p1}&accessContext={UrlEncodeFunction(p2)}`
end