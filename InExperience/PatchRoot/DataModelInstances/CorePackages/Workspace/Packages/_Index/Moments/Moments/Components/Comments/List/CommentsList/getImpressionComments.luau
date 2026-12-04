local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local _ = require(Parent.ViewRecycler)
local _ = require(script.Parent.Parent.Rows.CommentRowTypes)
local _ = require(Moments.Components.Comments.createCommentsRecommendationSession)

return function(p1)
	local List = {}
	local VisibleRange = p1.visibleRange
	
	for i = math.max(VisibleRange.firstIndex, 1), math.min(VisibleRange.lastIndex, #p1.items) do
		local Item = p1.items[i]
		
		if Item.type == "comment" and p1.resolveComment(Item.commentId) ~= nil then
			table.insert(List, { commentId = Item.commentId, position = i })
		end
	end
	return List
end