-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.Parent.projectMessageEnvelope)

local function getReference(p1) --[[ Line: 4 | Recovered 3 calls inlined by the compiler ]]
	local RepliesTo = p1.repliesTo
	
	return if RepliesTo == nil then nil else RepliesTo[1]
end

return {
	getReplyText = function(p1)
		-- upvalues: getReference (copy)
		local Reference = getReference(p1)
		local Preview = if Reference == nil then nil else Reference.preview
		
		return if Preview == nil or Preview.fallbackText == "" then nil else Preview.fallbackText
	end,
	getReplyLabel = function(p1)
		-- upvalues: getReference (copy)
		local Reference = getReference(p1)
		
		if Reference ~= nil then
			local Reference1 = getReference(p1)
			local Preview = if Reference1 == nil then nil else Reference1.preview
			
			if (if Preview == nil or Preview.fallbackText == "" then nil else Preview.fallbackText) ~= nil then
				local Label = Reference.label
				
				return if Label == nil or Label == "" then nil else Label
			end
		end
		return nil
	end
}