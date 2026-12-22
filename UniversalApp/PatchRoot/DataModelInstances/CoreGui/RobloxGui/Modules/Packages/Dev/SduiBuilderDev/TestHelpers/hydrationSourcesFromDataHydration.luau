local ProtobufTimestampToLocalTimeStringFunction = require(script:FindFirstAncestor("SduiBuilderDev").Parent.Parent.SduiBuilder.SduiDataBinderTransformUtilities).protobufTimestampToLocalTimeString

return function(p1)
	-- upvalues: ProtobufTimestampToLocalTimeStringFunction (copy)
	local t = {}
	
	if p1.Badges then
		t.badge = {
			kind = "hydration",
			read = function(p2, _)
				-- upvalues: p1 (copy)
				return p1.Badges.getBadgeInfoStore(false).getBadgeInfo((tostring(p2)))
			end,
			calculateDerivedField = function(p2, p3, _)
				-- upvalues: ProtobufTimestampToLocalTimeStringFunction (upval)
				if p2 == "created_time_formatted" then
					local CreatedTime = p3 and (p3.created_time or p3.createdTime)
					
					return CreatedTime and ProtobufTimestampToLocalTimeStringFunction(CreatedTime)
				elseif p2 == "updated_time_formatted" then
					local UpdatedTime = p3 and (p3.updated_time or p3.updatedTime)
					
					return UpdatedTime and ProtobufTimestampToLocalTimeStringFunction(UpdatedTime)
				elseif p2 == "awarded_time_formatted" then
					local AwardedTime = p3 and (p3.awarded_time or p3.awardedTime)
					
					return AwardedTime and ProtobufTimestampToLocalTimeStringFunction(AwardedTime)
				else
					return nil
				end
			end,
			write = function(p2)
				-- upvalues: p1 (copy)
				p1.Badges.getBadgeInfoStore(false).updateBadges(p2)
			end
		}
	end
	if p1.Creator then
		t.creator = {
			kind = "hydration",
			read = function(p2, _)
				-- upvalues: p1 (copy)
				return p1.Creator.getCreatorInfoStore(false).getCreatorInfo(p2)
			end,
			write = function(p2)
				-- upvalues: p1 (copy)
				p1.Creator.getCreatorInfoStore(false).updateCreatorInfos(p2)
			end
		}
	end
	if p1.Game then
		t.universe = {
			kind = "hydration",
			read = function(p2, p3)
				-- upvalues: p1 (copy)
				local GameInfoStore = p1.Game.getGameInfoStore(false)
				
				return if p3 then GameInfoStore.getAndFetchGameInfo(p2) else GameInfoStore.getGameInfo(p2)
			end,
			write = function(p2)
				-- upvalues: p1 (copy)
				p1.Game.getGameInfoStore(false).updateGameInfos(p2, false)
			end
		}
		t.playability = {
			kind = "hydration",
			read = function(p2, p3)
				-- upvalues: p1 (copy)
				local PlayabilityStore = p1.Game.getPlayabilityStore(false)
				
				return if p3 then PlayabilityStore.getAndFetchPlayability((tostring(p2))) else PlayabilityStore.getPlayability((tostring(p2)))
			end,
			write = function(p2)
				-- upvalues: p1 (copy)
				p1.Game.getPlayabilityStore(false).updatePlayabilities(p2)
			end
		}
	end
	return t
end