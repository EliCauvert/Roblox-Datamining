-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Parent.DataHydration.MomentsStoreTypes)
local _ = require(Moments.Components.Feed.FeedTypes)
local DeriveMomentFromPostModule = require(Moments.Utils.deriveMomentFromPost)

return {
	getAvatarPostPayload = function(p1)
		local v1 = nil
		local v2: number? = nil
		local Tracks = p1.tracks
		
		if Tracks == nil then
			return nil, nil
		end
		for _, Track in Tracks do
			local Slots = Track.slots
			
			if Slots ~= nil then
				for _, Slot in Slots do
					local Content = Slot.content
					
					if Content ~= nil then
						if Content.type == "avatar_annotation" then
							local OutfitId: number = Content.value.outfit_id
							
							if typeof(OutfitId) == "number" and OutfitId > 0 then
								v2 = OutfitId
							end
						elseif Content.type == "visual" then
							local Content1 = Content.value.content
							
							if Content1 ~= nil and Content1.type == "scene" then
								local RbxmData = Content1.value.rbxm_data
								
								if typeof(RbxmData) == "buffer" and buffer.len(RbxmData) > 0 then
									v1 = RbxmData
								end
							end
						end
					end
				end
			end
		end
		return v1, v2
	end,
	classifyPost = function(p2, p3, RbxmData, Id)
		-- upvalues: DeriveMomentFromPostModule (copy)
		local DeriveMomentFromPostModuleResult = DeriveMomentFromPostModule(p2.moment, p3) or p2.moment
		
		if DeriveMomentFromPostModuleResult == p2.moment then
			local Metadata = p3.metadata
			
			if Metadata ~= nil and typeof(Metadata.caption) == "string" and Metadata.caption ~= "" then
				DeriveMomentFromPostModuleResult = table.clone(DeriveMomentFromPostModuleResult)
				DeriveMomentFromPostModuleResult.metadata = table.clone(p2.moment.metadata)
				DeriveMomentFromPostModuleResult.metadata.description = Metadata.caption
			end
		end
		return {
			kind = "avatarMoment",
			moment = DeriveMomentFromPostModuleResult,
			outfit = { source = { type = "outfit", id = Id } },
			rbxmData = RbxmData
		}
	end
}