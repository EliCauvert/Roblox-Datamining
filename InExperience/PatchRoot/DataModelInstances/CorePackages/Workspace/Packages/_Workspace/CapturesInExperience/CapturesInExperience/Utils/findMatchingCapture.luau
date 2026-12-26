-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script.Parent.Parent.Types)

local function getLocalId(VideoCapture) --[[ Line: 5 | Recovered 2 calls inlined by the compiler ]]
	return if VideoCapture and VideoCapture.LocalId then VideoCapture.LocalId else nil
end

return function(List, p1)
	-- upvalues: getLocalId (copy)
	local LocalId = getLocalId(p1)
	
	if LocalId == nil then
		return nil
	end
	for _, Value in List do
		if Value.LocalId == LocalId then
			return Value
		elseif Value.videoCapture then
			local VideoCapture = Value.videoCapture
			
			if getLocalId(VideoCapture) == LocalId then
				return Value.videoCapture
			end
		end
	end
	return nil
end