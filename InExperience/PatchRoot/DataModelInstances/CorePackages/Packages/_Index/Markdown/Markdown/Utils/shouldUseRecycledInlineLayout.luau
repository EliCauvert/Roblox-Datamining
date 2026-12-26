-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function hasCustomRenderers(p1): boolean
	return next(p1.Renderers or {}) ~= nil or next(p1.AdditionalFeatureRenderers or {}) ~= nil
end

return function(p1, p2)
	-- upvalues: hasCustomRenderers (copy)
	if p1.__inlineLayout ~= nil then
		return p1.__inlineLayout == "recycled", false
	elseif not p2.FFlagMarkdownRecycledInlineLayout then
		return false, false
	elseif p1.ForceRecycledInlineLayout or not hasCustomRenderers(p1) then
		return true, false
	else
		return false, p1.ForceRecycledInlineLayout == nil
	end
end