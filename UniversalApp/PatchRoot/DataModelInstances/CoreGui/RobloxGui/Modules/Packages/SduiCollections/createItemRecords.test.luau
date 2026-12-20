local Parent = script:FindFirstAncestor("SduiCollections").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateItemRecordsModule = require(script.Parent.createItemRecords)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createItemRecords", function()
	-- upvalues: ItFunction (copy), CreateItemRecordsModule (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("SHOULD hold the item count and make a record only for an index that is read", function()
		-- upvalues: CreateItemRecordsModule (upval), ExpectFunction (upval)
		local t = {}
		
		for i = 1, 40 do
			t[i] = i
		end
		local Count = 0
		local ItemRecordsModule = CreateItemRecordsModule({
			items = function()
				-- upvalues: t (copy)
				return t
			end,
			nodeByIdentity = function()
				return {}
			end,
			zIndexOf = function(_)
				-- upvalues: Count (ref)
				Count += 1
				
				return nil
			end
		})
		local ItemRecordsResult = ItemRecordsModule.itemRecords(false)
		ExpectFunction(ItemRecordsResult.count).toBe(40)
		ExpectFunction(Count).toBe(0)
		local AtResult = ItemRecordsResult.at(1)
		ExpectFunction(AtResult.index).toBe(1)
		ExpectFunction(ItemRecordsResult.at(1)).toBe(AtResult)
		ExpectFunction(ItemRecordsModule.itemRecords(false).at(1)).toBe(AtResult)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD keep a record while its fields stay equal and make a new one when they change", function()
		-- upvalues: SignalsModule (upval), CreateItemRecordsModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local list = { 1, 2 }
		local ItemRecordsModule = CreateItemRecordsModule({
			items = function()
				-- upvalues: list (copy)
				return list
			end,
			nodeByIdentity = function()
				return {}
			end,
			automaticSize = Signal
		})
		local AtResult = ItemRecordsModule.itemRecords(false).at(1)
		Signal2(nil)
		ExpectFunction(ItemRecordsModule.itemRecords(false).at(1)).toBe(AtResult)
		Signal2(Enum.AutomaticSize.X)
		local AtResult1 = ItemRecordsModule.itemRecords(false).at(1)
		ExpectFunction(AtResult1).never.toBe(AtResult)
		ExpectFunction(AtResult1.automaticSize).toBe(Enum.AutomaticSize.X)
	end)
end)