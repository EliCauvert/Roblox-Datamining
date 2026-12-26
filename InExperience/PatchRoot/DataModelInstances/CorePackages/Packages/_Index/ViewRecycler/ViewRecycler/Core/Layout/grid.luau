-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Layout.LayoutRuntime)
local TypesModule = require(ViewRecycler.Core.Types)
local StaticPartsModule = require(ViewRecycler.Core.Layout.staticParts)

return function(p1)
	-- upvalues: TypesModule (copy), DataSourceChangeTypeModule (copy), StaticPartsModule (copy)
	assert(p1.itemLength > 0, "Layout.grid: itemLength must be positive")
	assert((p1.crossAxisCount ~= nil) ~= (p1.crossAxisItemLength ~= nil), "Layout.grid: provide exactly one of crossAxisCount or crossAxisItemLength")
	local ItemLength = p1.itemLength
	local Spacing = p1.spacing or 0
	local PaddingBefore = p1.paddingBefore or 0
	local PaddingAfter = p1.paddingAfter or 0
	local NewItemLength = ItemLength + Spacing
	local CrossAxisCount = p1.crossAxisCount or 1
	local CountKeys = 0
	
	local function rowCount(): number --[[ Line: 42 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: CountKeys (ref), CrossAxisCount (ref)
		return (math.ceil(CountKeys / CrossAxisCount))
	end
	
	return {
		getItemCount = function()
			-- upvalues: CountKeys (ref)
			return CountKeys
		end,
		getContentLength = function()
			-- upvalues: CountKeys (ref), CrossAxisCount (ref), PaddingBefore (copy), ItemLength (copy), Spacing (copy), PaddingAfter (copy), rowCount (copy)
			local RowCountResult: number = rowCount()
			
			return if RowCountResult == 0 then 0 else PaddingBefore + RowCountResult * ItemLength + (RowCountResult - 1) * Spacing + PaddingAfter
		end,
		getIntersectingIndexRange = function(p2, p3)
			-- upvalues: CountKeys (ref), TypesModule (upval), PaddingBefore (copy), NewItemLength (copy), ItemLength (copy), CrossAxisCount (ref), rowCount (copy)
			if CountKeys == 0 or p3 <= p2 then
				return TypesModule.EMPTY_INDEX_RANGE
			end
			local A = 1
			local B = p2 - PaddingBefore
			
			if B > 0 then
				A = B // NewItemLength + 1
				
				if PaddingBefore + (A - 1) * NewItemLength + ItemLength <= p2 then
					A += 1
				end
			end
			local C = p3 - PaddingBefore
			
			if C <= 0 then
				return TypesModule.EMPTY_INDEX_RANGE
			end
			local NewNewItemLength = C // NewItemLength + 1
			
			if p3 <= PaddingBefore + (NewNewItemLength - 1) * NewItemLength then
				NewNewItemLength -= 1
			end
			local Largest = math.max(1, A)
			local Smallest = math.min(rowCount(), NewNewItemLength)
			
			return if Smallest < Largest then TypesModule.EMPTY_INDEX_RANGE else {
				firstIndex = (Largest - 1) * CrossAxisCount + 1,
				lastIndex = math.min(CountKeys, Smallest * CrossAxisCount)
			}
		end,
		expandIndexRange = function(p2, p3, p4)
			-- upvalues: CrossAxisCount (ref), CountKeys (ref), rowCount (copy)
			return {
				firstIndex = (math.max(1, (p2.firstIndex - 1) // CrossAxisCount + 1 - p3) - 1) * CrossAxisCount + 1,
				lastIndex = math.min(CountKeys, math.min(rowCount(), (p2.lastIndex - 1) // CrossAxisCount + 1 + (p4 or p3)) * CrossAxisCount)
			}
		end,
		getItemLayout = function(A: number)
			-- upvalues: CrossAxisCount (ref), PaddingBefore (copy), NewItemLength (copy), ItemLength (copy)
			return {
				startOffset = PaddingBefore + ((A - 1) // CrossAxisCount + 1 - 1) * NewItemLength,
				length = ItemLength,
				crossAxisIndex = (A - 1) % CrossAxisCount + 1,
				crossAxisCount = CrossAxisCount
			}
		end,
		updateItemMeasurement = StaticPartsModule.updateItemMeasurementNoop,
		requiresItemMeasurement = StaticPartsModule.requiresItemMeasurementFalse,
		applyDataSourceChange = function(p2): boolean
			-- upvalues: CountKeys (ref), DataSourceChangeTypeModule (upval)
			local CountKeys1: number = CountKeys
			
			if p2.type == DataSourceChangeTypeModule.Reset then
				CountKeys = #p2.keys
			elseif p2.type == DataSourceChangeTypeModule.Insert then
				CountKeys += #p2.keys
			elseif p2.type == DataSourceChangeTypeModule.Remove then
				CountKeys -= #p2.keys
			end
			return CountKeys ~= CountKeys1
		end,
		setViewportCrossAxisLength = function(A: number): boolean
			-- upvalues: p1 (copy), CrossAxisCount (ref)
			if p1.crossAxisItemLength == nil then
				return false
			end
			local Largest = math.max(1, A // p1.crossAxisItemLength)
			
			if Largest == CrossAxisCount then
				return false
			else
				CrossAxisCount = Largest
				
				return true
			end
		end,
		destroy = StaticPartsModule.noop
	}
end