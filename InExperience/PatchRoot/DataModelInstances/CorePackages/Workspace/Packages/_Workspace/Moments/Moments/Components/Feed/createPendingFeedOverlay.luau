-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local _ = require(script:FindFirstAncestor("Moments").Parent.MomentsTypes)
local _ = require(script.Parent.FeedTypes)

local function matches(Moment, Published): boolean --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	if Published == nil then
		return false
	else
		local FeedItemId = Published.recommendationMetadata.feedItemId
		
		return Moment.momentId == Published.momentId or FeedItemId ~= nil and (FeedItemId ~= "" and Moment.recommendationMetadata.feedItemId == FeedItemId)
	end
end

return function()
	-- upvalues: matches (copy)
	local T = {}
	local T1 = {}
	
	local function identity(MomentInfo)
		-- upvalues: T (copy), matches (upval)
		if MomentInfo.kind ~= "moment" then
			return nil
		end
		for i, Value in T do
			if MomentInfo.moment.momentId ~= i then
				local Moment = MomentInfo.moment
				local Published = Value.published
				local MatchesResult: boolean = matches(Moment, Published)
				if not MatchesResult then
					continue
				end
			end
			return i
		end
		return MomentInfo.moment.momentId
	end
	
	return {
		update = function(p1, List): boolean
			-- upvalues: T1 (ref), T (copy)
			local Flag = false
			T1 = p1
			
			for _, Value in T1 do
				local Moment = Value.moment
				local Entry = T[Moment.momentId]
				
				if Entry == nil then
					Entry = { retired = false, admitted = false }
					T[Moment.momentId] = Entry
					Flag = true
				end
				if Value.publishedMoment ~= nil then
					Entry.published = Value.publishedMoment
				end
			end
			for _, Value in T do
				if Value.published ~= nil and table.find(List, Value.published.momentId) ~= nil then
					Value.retired = true
				end
			end
			return Flag
		end,
		retireMissing = function(List)
			-- upvalues: identity (copy), T (copy)
			local T1 = {}
			
			for i, Value in List do
				local IdentityResult = identity(Value)
				
				if IdentityResult ~= nil then
					T1[IdentityResult] = true
				end
			end
			for i, Value1 in T do
				if Value1.admitted and not T1[i] then
					Value1.retired = true
				end
			end
		end,
		merge = function(List)
			-- upvalues: T (copy), T1 (ref), identity (copy)
			for _, Value in T do
				Value.admitted = false
			end
			local T2 = {}
			
			for _, Value1 in T1 do
				T2[Value1.moment.momentId] = true
			end
			local T3 = {}
			
			for _, MomentInfo in List do
				local IdentityResult = identity(MomentInfo)
				
				if IdentityResult ~= nil then
					T3[IdentityResult] = true
					local Entry = T[IdentityResult]
					
					if Entry ~= nil and MomentInfo.kind == "moment" and MomentInfo.moment.momentId ~= IdentityResult then
						Entry.published = MomentInfo.moment
					end
				end
			end
			local List1 = {}
			local T4 = {}
			
			local function append(MomentInfo) --[[ Line: 106 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: identity (upval), T4 (copy), List1 (copy)
				local IdentityResult = identity(MomentInfo)
				
				if IdentityResult ~= nil then
					if T4[IdentityResult] then return end
					T4[IdentityResult] = true
				end
				table.insert(List1, MomentInfo)
			end
			
			for _, Value2 in T1 do
				local Moment = Value2.moment
				local MomentId = Moment.momentId
				local Entry = T[MomentId]
				
				if not T3[MomentId] and not Entry.retired then
					local MomentInfo = { kind = "moment", moment = Entry.published or Moment }
					append(MomentInfo)
					Entry.admitted = true
				end
			end
			for _, MomentInfo in List do
				local IdentityResult = identity(MomentInfo)
				local Entry = if IdentityResult == nil then nil else T[IdentityResult]
				
				if Entry ~= nil and MomentInfo.kind == "moment" then
					if not Entry.retired and (T2[IdentityResult] or MomentInfo.moment.momentId ~= IdentityResult) then
						local Published = Entry.published or MomentInfo.moment
						local MomentInfo1 = if Published == MomentInfo.moment then MomentInfo else { kind = "moment", moment = Published }
						append(MomentInfo1)
						Entry.admitted = true
					end
					continue
				end
				append(MomentInfo)
			end
			return List1
		end,
		identity = identity
	}
end