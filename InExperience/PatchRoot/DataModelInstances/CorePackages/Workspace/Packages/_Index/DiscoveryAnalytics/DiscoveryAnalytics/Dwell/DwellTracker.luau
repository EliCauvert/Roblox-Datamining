-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

return {
	new = function(p1)
		local Tbl = {}
		local v1 = nil
		
		local function finish(View, Reason, NowResult, WallNowResult) --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
			View.maxGap = math.max(View.maxGap, NowResult - View.lastPresent)
			
			return {
				view = View,
				timestamp = WallNowResult,
				duration = NowResult - View.start,
				reason = Reason
			}
		end
		
		return {
			sample = function(Cells)
				-- upvalues: p1 (copy), Tbl (copy), v1 (ref), finish (copy)
				local NowResult = p1.now()
				local WallNowResult = p1.wallNow()
				local T = {}
				local List = {}
				local List1 = {}
				
				for i, Cell in Cells do
					local Item = p1.getItem(Cell)
					
					if Item then
						local IdentityResult = p1.identity(Item)
						
						if not T[IdentityResult] then
							T[IdentityResult] = true
							local Entry = Tbl[IdentityResult]
							
							if Entry then
								Entry.maxGap = math.max(Entry.maxGap, NowResult - Entry.lastPresent)
								Entry.lastPresent = NowResult
								Entry.count += 1
								Entry.cell = Cell
							else
								local Data = {
									count = 1,
									maxGap = 0,
									item = Item,
									cell = Cell,
									uuid = p1.newUuid(),
									start = NowResult,
									startTimestamp = WallNowResult,
									precedingGap = if v1 then NowResult - v1 else -1,
									lastPresent = NowResult
								}
								Tbl[IdentityResult] = Data
								table.insert(List, Data)
							end
						end
					end
				end
				for i, Value in Tbl do
					if not T[i] then
						local Item = p1.getItem(Value.cell)
						local IdentityChanged: string = if Item and p1.identity(Item) ~= i then "identityChanged" else "notVisible"
						table.insert(List1, finish(Value, IdentityChanged, NowResult, WallNowResult))
						Tbl[i] = nil
					end
				end
				v1 = NowResult
				
				if #List1 > 0 then
					p1.sendEnds(List1)
				end
				if #List > 0 then
					p1.sendStarts(List)
				end
			end,
			close = function(Reason)
				-- upvalues: p1 (copy), Tbl (copy), v1 (ref), finish (copy)
				local List = {}
				local NowResult = p1.now()
				local WallNowResult = p1.wallNow()
				
				for _, Value in Tbl do
					table.insert(List, finish(Value, Reason, NowResult, WallNowResult))
				end
				table.clear(Tbl)
				v1 = nil
				
				if #List > 0 then
					p1.sendEnds(List)
				end
			end
		}
	end
}