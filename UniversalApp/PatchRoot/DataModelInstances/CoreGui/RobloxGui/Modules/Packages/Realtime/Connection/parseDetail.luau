local TryJsonDecodeFunction = require(script:FindFirstAncestor("Realtime").Parent.HttpClient.codecs).tryJsonDecode

return function(p1)
	-- upvalues: TryJsonDecodeFunction (copy)
	if p1 == nil or p1 == "" then
		return {}
	else
		local TryJsonDecodeResult = TryJsonDecodeFunction(p1)
		
		return if TryJsonDecodeResult == nil then p1 else TryJsonDecodeResult
	end
end