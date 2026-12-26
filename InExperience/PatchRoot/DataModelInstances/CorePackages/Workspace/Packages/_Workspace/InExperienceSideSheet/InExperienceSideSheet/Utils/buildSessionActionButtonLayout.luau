-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local EnumsModule = require(InExperienceSideSheet.Common.Enums)
local _ = require(InExperienceSideSheet.Common.Types)
local ShortcutButtonModule = require(InExperienceSideSheet.Components.ShortcutButton)
local FFlagSideSheetEmphasizeLeave = require(InExperienceSideSheet.Flags).FFlagSideSheetEmphasizeLeave
local ButtonWidth = EnumsModule.ButtonWidth

local function createShortcutButton(p1, LayoutOrder, Full)
	-- upvalues: ReactModule (copy), ShortcutButtonModule (copy), FFlagSideSheetEmphasizeLeave (copy)
	return ReactModule.createElement(ShortcutButtonModule, {
		label = p1.label,
		getShortcutIcon = p1.getShortcutIcon,
		getOnActivated = p1.getOnActivated,
		getIsEnabled = p1.getIsEnabled,
		width = Full,
		layoutOrder = LayoutOrder,
		isEmphasized = p1.isEmphasized,
		testId = if FFlagSideSheetEmphasizeLeave then p1.testId else nil
	})
end

local function buildHalfWidthRowLayoutItem(Entry, LayoutOrder)
	-- upvalues: createShortcutButton (copy), ButtonWidth (copy), ReactModule (copy), View (copy)
	if #Entry == 1 then
		local Entry1 = Entry[1]
		
		return {
			key = Entry1.name,
			node = createShortcutButton(Entry1, LayoutOrder, ButtonWidth.Full)
		}
	end
	local T = {}
	
	for i, Value in Entry do
		T[Value.name] = createShortcutButton(Value, i, ButtonWidth.Half)
	end
	return {
		key = "HalfWidthRow_" .. LayoutOrder,
		node = ReactModule.createElement(View, {
			tag = "row gap-small size-full-0 auto-y",
			LayoutOrder = LayoutOrder
		}, T)
	}
end

return function(List)
	-- upvalues: buildHalfWidthRowLayoutItem (copy), ButtonWidth (copy), createShortcutButton (copy)
	local Nodes = {}
	local LayoutOrder = 0
	local Tbl = {}
	
	local function flushHalfRow() --[[ Line: 71 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Tbl (copy), LayoutOrder (ref), buildHalfWidthRowLayoutItem (upval), Nodes (copy)
		if #Tbl ~= 0 then
			LayoutOrder += 1
			local HalfWidthRowLayoutItem = buildHalfWidthRowLayoutItem(Tbl, LayoutOrder)
			Nodes[HalfWidthRowLayoutItem.key] = HalfWidthRowLayoutItem.node
			table.clear(Tbl)
		end
	end
	
	for _, Value in List do
		if (Value.width or ButtonWidth.Full) == ButtonWidth.Half then
			table.insert(Tbl, Value)
			
			if #Tbl == 2 and #Tbl ~= 0 then
				LayoutOrder += 1
				local HalfWidthRowLayoutItem = buildHalfWidthRowLayoutItem(Tbl, LayoutOrder)
				Nodes[HalfWidthRowLayoutItem.key] = HalfWidthRowLayoutItem.node
				table.clear(Tbl)
			end
		else
			flushHalfRow()
			LayoutOrder += 1
			Nodes[Value.name] = createShortcutButton(Value, LayoutOrder, ButtonWidth.Full)
		end
	end
	flushHalfRow()
	return Nodes
end