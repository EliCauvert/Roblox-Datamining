-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local NetworkingShareLinksModule = require(AppChat.Http.NetworkingShareLinks)
local NewResult = require(AppChat.Logger):new(script.Name)

return function()
	-- upvalues: SignalsModule (copy), NetworkingShareLinksModule (copy), HttpService (copy), NewResult (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	
	return {
		getShareLinkMetadataTable = function(p1)
			-- upvalues: Signal (copy)
			return Signal(p1)
		end,
		getShareLinkMetadataComputed = function(Key)
			-- upvalues: T (copy), SignalsModule (upval), Signal (copy)
			if not T[Key] then
				T[Key] = SignalsModule.createComputed(function(p1)
					-- upvalues: Signal (upval), Key (copy)
					return Signal(p1)[Key]
				end)
			end
			return T[Key]
		end,
		fetchShareLinkMetadata = function(Callback, LinkId, LinkType)
			-- upvalues: NetworkingShareLinksModule (upval), HttpService (upval), NewResult (upval), Signal2 (copy)
			Callback(NetworkingShareLinksModule.GetMetadata.API({ linkId = LinkId, linkType = LinkType })):andThen(function(Result)
				-- upvalues: HttpService (upval), NewResult (upval), Signal2 (upval), LinkId (copy)
				local ResponseBody = Result.responseBody
				
				if ResponseBody.data then
					local Data = HttpService:JSONDecode(ResponseBody.data)
					
					if not Data.universeId then
						NewResult:warning("Invalid share link metadata: ", Data)
					end
					Signal2(function(Tbl)
						-- upvalues: LinkId (upval), Data (copy)
						local Copy = table.clone(Tbl)
						Copy[LinkId] = Data
						
						return Copy
					end)
				end
			end):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning("Error fetching share link metadata: ", Err)
			end)
		end
	}
end