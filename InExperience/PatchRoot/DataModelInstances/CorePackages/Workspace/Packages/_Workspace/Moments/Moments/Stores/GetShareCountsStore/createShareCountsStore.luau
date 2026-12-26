-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local CryoModule = require(Parent.Cryo)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local Config = { shareCount = 0, hasShared = false }

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), Config (copy), CryoModule (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Tbl = {}
	
	return {
		getShareInfoByMomentId = Signal,
		getShareInfo = function(Key)
			-- upvalues: Tbl (copy), CreateComputedFunction (upval), Signal (copy), Config (upval)
			if Tbl[Key] == nil then
				Tbl[Key] = CreateComputedFunction(function(p1)
					-- upvalues: Signal (upval), Key (copy), Config (upval)
					return Signal(p1)[Key] or Config
				end)
			end
			return Tbl[Key]
		end,
		setBatchShareCounts = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(function(Tbl)
				-- upvalues: p1 (copy)
				local Copy = table.clone(Tbl)
				
				for i, Value in p1 do
					local Entry = Tbl[i]
					
					if Entry == nil or not Entry.hasShared or Value.hasShared then
						Copy[i] = Value
					else
						Copy[i] = {
							hasShared = true,
							shareCount = math.max(Entry.shareCount, Value.shareCount)
						}
					end
				end
				return Copy
			end)
		end,
		setShareCount = function(p2, ShareCount, HasShared)
			-- upvalues: Signal2 (copy), CryoModule (upval)
			Signal2(function(p3)
				-- upvalues: CryoModule (upval), p2 (copy), ShareCount (copy), HasShared (copy)
				return (CryoModule.Dictionary.union(p3, {
					[p2] = { shareCount = ShareCount, hasShared = HasShared }
				}))
			end)
		end,
		markShared = function(p2)
			-- upvalues: Signal (copy), Config (upval), Signal2 (copy), CryoModule (upval)
			local SignalResult = Signal(false)
			local SignalResultEntry = SignalResult[p2] or Config
			
			if not SignalResultEntry.hasShared then
				Signal2((CryoModule.Dictionary.union(SignalResult, {
					[p2] = {
						hasShared = true,
						shareCount = SignalResultEntry.shareCount + 1
					}
				})))
			end
		end,
		clear = function()
			-- upvalues: Signal2 (copy), Tbl (copy)
			Signal2({})
			table.clear(Tbl)
		end
	}
end