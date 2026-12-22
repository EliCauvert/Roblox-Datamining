local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local LegacyErrorCodesFunction = require(Parent.HttpClient.codecs).legacyErrorCodes

return {
	create = function(_)
		-- upvalues: GamesRequestsModule (copy), Parent (copy), Games (copy), LegacyErrorCodesFunction (copy)
		return {
			fetchData = function(UniverseId, _)
				-- upvalues: GamesRequestsModule (upval), Parent (upval)
				local UserVote, UserVote2 = GamesRequestsModule.GetUserVote({ universeId = UniverseId }, function(p1)
					return p1
				end)
				
				return UserVote:andThen(function(Result)
					-- upvalues: Parent (upval), GamesRequestsModule (upval), UniverseId (copy), UserVote2 (copy)
					local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
					
					if not GamesRequestsModule.checkGetUserVote(Result) then
						DiscoveryEventErrorAnalyticsModule.reportError("createVotesStore", "Invalid user vote response", { universeId = UniverseId, responseBody = Result })
						error({ response = UserVote2.state(false).response })
					end
					return Result
				end)
			end,
			mutations = {
				UpdateUserVote = {
					guard = function(_, p1, _)
						return if p1 and not p1.canVote then { reasonForNotVoteable = p1.reasonForNotVoteable } else nil
					end,
					optimistic = function(p1, p2, p3)
						-- upvalues: Parent (upval), Games (upval)
						local CryoModule = require(Parent.Cryo)
						local UniverseId = p1.universeId
						local Vote = if type(p1.vote) == "boolean" then p1.vote else nil
						local UserVote = if p2 then p2.userVote else nil
						local GetResult = p3.Votes.get(UniverseId)
						local DataResult = GetResult and GetResult.data(false)
						
						if DataResult then
							local Largest = math.max(0, DataResult.upVotes + (if Vote == true then 1 else 0) - (if UserVote == true then 1 else 0))
							local Largest1 = math.max(0, DataResult.downVotes + (if Vote == false then 1 else 0) - (if UserVote == false then 1 else 0))
							p3.Votes.update(UniverseId, {
								upVotes = Largest,
								downVotes = Largest1,
								rating = require(Games.VoteRating).calculateRating(Largest, Largest1)
							})
						end
						return { userVote = if Vote == nil then CryoModule.None else Vote }, { universeId = UniverseId, previousVotes = DataResult }
					end,
					onFailure = function(p1, p2, p3)
						-- upvalues: LegacyErrorCodesFunction (upval), Parent (upval)
						if p2 and p2.previousVotes then
							p3.Votes.update(p2.universeId, p2.previousVotes)
						end
						local Response = if type(p1) == "table" then p1.response else nil
						local StatusCode = if Response then Response.statusCode else nil
						local ReasonForNotVoteable: string? = nil
						
						if StatusCode then
							for _, value in LegacyErrorCodesFunction(Response) do
								if value == 6 then
									ReasonForNotVoteable = "PlayGame"
								end
							end
							if StatusCode == 429 then
								ReasonForNotVoteable = "FloodCheckThresholdMet"
							end
						end
						require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("updateUserVote", "Error updating user vote", {
							universeId = if p2 then p2.universeId else nil,
							statusCode = StatusCode,
							statusMessage = if Response then Response.statusMessage else nil
						})
						
						return { reasonForNotVoteable = ReasonForNotVoteable }
					end
				}
			},
			api = function(p4)
				return {
					getOptimisticAndFetch = function(p5, p6, p7)
						-- upvalues: p4 (copy)
						local _, AndFetch2 = p4.getAndFetch(p5, p6, p7)
						
						return p4.getOptimistic(p5), AndFetch2
					end,
					getOptimisticAndFetchMany = function(p5, p6, p7)
						-- upvalues: p4 (copy)
						p4.getAndFetchMany(p5, p6, p7)
						
						return (p4.getOptimisticMany(p5))
					end
				}
			end
		}
	end
}