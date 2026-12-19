local Parent = script:FindFirstAncestor("Users").Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)

return {
	create = function(p1)
		-- upvalues: Parent (copy), DelayWhileActiveModule (copy)
		return {
			filterKeys = function(List)
				local List1 = {}
				
				for _, value in List do
					if tonumber(value) ~= nil then
						table.insert(List1, value)
					end
				end
				return List1
			end,
			api = function(p2)
				-- upvalues: p1 (copy), Parent (upval), DelayWhileActiveModule (upval)
				local Tbl = {}
				local UserIdResult = p1.identity.userId(false)
				local Effects = {}
				
				local function fetchWithRetries(Key, p3)
					-- upvalues: p1 (upval), Tbl (copy), p2 (copy), Effects (copy), Parent (upval), DelayWhileActiveModule (upval), fetchWithRetries (copy)
					local UserIdResult = p1.identity.userId(false)
					Tbl[Key] = true
					p2.fetch(Key)
					local GetResult = p2.get(Key)
					local Flag = false
					
					local function _()
						-- upvalues: Effects (upval), Key (copy)
						local Effect: () -> () = Effects[Key]
						Effects[Key] = nil
						
						if Effect ~= nil then
							Effect()
						end
					end
					
					local function onSettled(StatusResult)
						-- upvalues: Flag (ref), Effects (upval), Key (copy), p1 (upval), UserIdResult (copy), p3 (copy), Parent (upval), DelayWhileActiveModule (upval), fetchWithRetries (upval), Tbl (upval)
						Flag = true
						local Effect: () -> () = Effects[Key]
						Effects[Key] = nil
						
						if Effect ~= nil then
							Effect()
						end
						if p1.identity.userId(false) ~= UserIdResult then return end
						if StatusResult == "Failed" and p3 < require(Parent.PlatformFlags.hostFlags)().FIntUserProfileNamesRetryCount then
							DelayWhileActiveModule(2 ^ p3 + math.random(), function()
								-- upvalues: p1 (upval), UserIdResult (upval), fetchWithRetries (upval), Key (upval), p3 (upval)
								if p1.identity.userId(false) == UserIdResult then
									fetchWithRetries(Key, p3 + 1)
								end
							end)
							
							return
						else
							Tbl[Key] = nil
						end
					end
					
					Effects[Key] = require(Parent.Signals).createEffect(function(p4)
						-- upvalues: GetResult (copy), Flag (ref), onSettled (copy)
						local StatusResult = GetResult.status(p4)
						
						if StatusResult ~= "NotReady" and not Flag then
							onSettled(StatusResult)
						end
					end)
					
					if Flag then
						local Effect: () -> () = Effects[Key]
						Effects[Key] = nil
						
						if Effect ~= nil then
							Effect()
						end
					end
				end
				
				return {
					getNamesByUserIds = function(List, p3)
						-- upvalues: p1 (upval), UserIdResult (ref), Tbl (copy), p2 (copy), fetchWithRetries (copy)
						local UserIdResult1 = p1.identity.userId(false)
						
						if UserIdResult1 ~= UserIdResult then
							UserIdResult = UserIdResult1
							table.clear(Tbl)
						end
						local DataResults = {}
						
						for _, value in List do
							if tonumber(value) ~= nil then
								local GetResult, GetResult2 = p2.get(value)
								
								if GetResult2 and not Tbl[value] then
									fetchWithRetries(value, 0)
								end
								local DataResult = GetResult.data(p3)
								
								if DataResult ~= nil then
									DataResults[value] = DataResult
								end
							end
						end
						return DataResults
					end
				}
			end
		}
	end
}