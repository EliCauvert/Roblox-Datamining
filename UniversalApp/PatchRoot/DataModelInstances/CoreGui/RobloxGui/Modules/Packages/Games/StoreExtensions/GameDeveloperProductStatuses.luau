local Games = script:FindFirstAncestor("Games")
local PromiseModule = require(Games.Parent.Promise)

local function _(Text, Text1): string
	return Text .. "|" .. Text1
end

local _ = function()
	-- upvalues: Games (copy)
	return require(Games.Generated.DataStores.GameDeveloperProductDataStore).get()
end

local function parseStatusCounts(List)
	local t = {}
	
	if typeof(List) ~= "table" then
		return t
	end
	for _, value in ipairs(List) do
		if typeof(value) == "table" and value.actionArgs and value.receipt then
			for _, actionArg in ipairs(value.actionArgs) do
				if actionArg.Key == "productId" and actionArg.Value then
					t[tostring(actionArg.Value)] = (t[tostring(actionArg.Value)] or 0) + 1
				end
			end
		end
	end
	return t
end

return {
	create = function(_)
		-- upvalues: Games (copy), PromiseModule (copy), parseStatusCounts (copy)
		local self = setmetatable({}, { __mode = "k" })
		
		return {
			sanitizeItem = function(p1)
				-- upvalues: self (copy), Games (upval)
				local Counts = p1.counts
				local SelfEntry = if Counts == nil then nil else self[Counts]
				
				if Counts ~= nil and SelfEntry ~= nil then
					self[Counts] = nil
					require(Games.Generated.DataStores.GameDeveloperProductDataStore).get().updateMany(SelfEntry)
				end
				return p1
			end,
			fetchData = function(Text: string, p1)
				-- upvalues: PromiseModule (upval), Games (upval), parseStatusCounts (upval), self (copy)
				local Match, Match2 = string.match(Text, "^(.-)|(.+)$")
				
				return if Match == nil or Match2 == nil then PromiseModule.reject("Invalid developer product statuses key: " .. tostring(Text)) else require(Games.Generated.GamesRequests).GetDeveloperProductStatuses({ playerId = Match, placeId = Match2 }):andThen(function(Result)
					-- upvalues: Match (copy), Match2 (copy), parseStatusCounts (upval), p1 (copy), self (upval)
					local config = {
						playerId = Match,
						placeId = Match2,
						counts = parseStatusCounts(Result)
					}
					local Counts = config.counts
					local t = {}
					
					for i, count in Counts do
						t[i] = { pendingReceiptCount = count }
					end
					local DataResult = p1 and p1.data(false)
					
					if DataResult and DataResult.counts then
						for count1 in DataResult.counts do
							if Counts[count1] == nil then
								t[count1] = { pendingReceiptCount = 0 }
							end
						end
					end
					if next(t) ~= nil then
						self[Counts] = t
					end
					return config
				end)
			end,
			api = function(p2)
				return {
					fetchStatuses = function(Text, Text1)
						-- upvalues: p2 (copy)
						p2.fetch(Text .. "|" .. Text1)
					end
				}
			end
		}
	end
}