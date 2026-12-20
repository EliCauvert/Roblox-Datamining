local Games = script:FindFirstAncestor("Games")
local _ = Games.Parent

local function sanitizeItem(p1)
	-- upvalues: Games (copy)
	local UpVotes = p1.upVotes
	local DownVotes = p1.downVotes
	
	if typeof(UpVotes) == "number" and typeof(DownVotes) == "number" then
		p1.rating = require(Games.VoteRating).calculateRating(UpVotes, DownVotes)
	end
	return p1
end

return {
	create = function(_)
		-- upvalues: sanitizeItem (copy), Games (copy)
		return {
			sanitizeItem = sanitizeItem,
			fromResponse = function(p1, _)
				-- upvalues: Games (upval)
				local VoteRatingModule = require(Games.VoteRating)
				
				if not p1 or not p1.data then
					error("Error requesting votes: the response has no data")
				end
				local t = {}
				
				for _, entry in p1.data do
					local Rating = nil
					local UpVotes = entry.upVotes
					local DownVotes = entry.downVotes
					
					if typeof(UpVotes) == "number" and typeof(DownVotes) == "number" then
						Rating = VoteRatingModule.calculateRating(UpVotes, DownVotes)
					end
					t[tostring(entry.id)] = {
						upVotes = UpVotes,
						downVotes = DownVotes,
						rating = Rating
					}
				end
				return t
			end,
			api = function(p2)
				-- upvalues: Games (upval)
				return {
					updateVoteItem = function(p3, DownVotes, UpVotes)
						-- upvalues: Games (upval), p2 (copy)
						p2.update(p3, {
							downVotes = DownVotes,
							upVotes = UpVotes,
							rating = require(Games.VoteRating).calculateRating(UpVotes, DownVotes)
						})
					end,
					updateVoteItems = function(List)
						-- upvalues: Games (upval), p2 (copy)
						local VoteRatingModule = require(Games.VoteRating)
						local t = {}
						
						for i, value in List do
							t[i] = {
								upVotes = value.upVotes,
								downVotes = value.downVotes,
								rating = VoteRatingModule.calculateRating(value.upVotes, value.downVotes)
							}
						end
						p2.updateMany(t)
					end,
					fillVoteItems = function(List)
						-- upvalues: Games (upval), p2 (copy)
						local VoteRatingModule = require(Games.VoteRating)
						local t = {}
						
						for i, value in List do
							local GetResult = p2.get(i)
							local DataResult = if GetResult == nil then nil else GetResult.data(false)
							local UpVotes = if DataResult == nil or DataResult.upVotes == nil then value.upVotes else DataResult.upVotes
							local DownVotes = if DataResult == nil or DataResult.downVotes == nil then value.downVotes else DataResult.downVotes
							t[i] = {
								upVotes = value.upVotes,
								downVotes = value.downVotes,
								rating = if typeof(UpVotes) == "number" and typeof(DownVotes) == "number" then VoteRatingModule.calculateRating(UpVotes, DownVotes) else nil
							}
						end
						p2.fillMany(t)
					end
				}
			end
		}
	end
}