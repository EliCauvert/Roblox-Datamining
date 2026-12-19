return require(script:FindFirstAncestor("MarketplaceItems").Parent.Data.hostScopedEntityStore)({
	name = "MarketplaceItems.CollectibleItem",
	normalize = function(Tbl)
		local Copy = table.clone(Tbl)
		local Creator = Tbl.creator
		
		if Creator ~= nil then
			local Copy1 = table.clone(Creator)
			Copy1.targetId = if Creator.targetId == nil then Creator.target_id else Creator.targetId
			Copy1.target_id = nil
			Copy1.hasVerifiedBadge = if Creator.hasVerifiedBadge == nil then Creator.has_verified_badge else Creator.hasVerifiedBadge
			Copy1.has_verified_badge = nil
			Copy.creator = Copy1
		end
		local Experiences = Tbl.experiences
		
		if Experiences ~= nil then
			local Buffer = table.create(#Experiences)
			
			for _, experience in Experiences do
				local Copy2 = table.clone(experience)
				Copy2.detailPageLink = if experience.detailPageLink == nil then experience.detail_page_link else experience.detailPageLink
				Copy2.detail_page_link = nil
				table.insert(Buffer, Copy2)
			end
			Copy.experiences = Buffer
		end
		return Copy
	end
})