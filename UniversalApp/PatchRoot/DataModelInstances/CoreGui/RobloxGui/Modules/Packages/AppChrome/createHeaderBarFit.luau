local Parent = script:FindFirstAncestor("AppChrome").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local CreateHeaderFitModule = require(script.Parent.createHeaderFit)
local PredictHeaderWidthsModule = require(script.Parent.predictHeaderWidths)

local function sameDrawn(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return p1.row == p2.row and (p1.leading == p2.leading and (p1.trailing == p2.trailing and p1.inline == p2.inline)) and (TypedTutilsModule.shallowEqual(p1.widths, p2.widths) and TypedTutilsModule.shallowEqual(p1.forms, p2.forms))
end

return function(p1)
	-- upvalues: SignalsModule (copy), Parent (copy), ReportShellErrorModule (copy), CreateHeaderFitModule (copy), PredictHeaderWidthsModule (copy), sameDrawn (copy), TypedTutilsModule (copy)
	local BarFunction = p1.bar
	local EntryWidthFunction = p1.entryWidth
	local HeaderRow = p1.metrics.headerRow
	local WidgetsFunction = p1.widgets
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: EntryWidthFunction (copy), BarFunction (copy), p1 (copy), HeaderRow (copy)
		if EntryWidthFunction == nil then
			return 0
		else
			local Composition = BarFunction(p2).composition
			local MaxWidths = p1.composition.getMaxWidths(p2)
			
			return HeaderRow.row(HeaderRow.frame(EntryWidthFunction(p2), Composition, if Composition == "detail" then MaxWidths.detail else MaxWidths.discovery, p1.composition.getLayout(p2).margin, p2), p2)
		end
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy), BarFunction (copy), EntryWidthFunction (copy), p1 (copy), HeaderRow (copy)
		local ComputedResult = Computed(p2)
		local Composition = BarFunction(p2).composition
		
		if EntryWidthFunction == nil or Composition == "none" then
			return ComputedResult
		end
		local LayoutsAhead = p1.composition.getLayoutsAhead(p2)
		
		if LayoutsAhead.viewportWidth <= 0 then
			return ComputedResult
		end
		local EntryWidthResult = EntryWidthFunction(p2)
		
		for _, tier in LayoutsAhead.tiers do
			ComputedResult = math.min(ComputedResult, HeaderRow.row(HeaderRow.frame(EntryWidthResult * tier.width / LayoutsAhead.viewportWidth, Composition, if Composition == "detail" then tier.maxWidths.detail else tier.maxWidths.discovery, tier.margin, p2), p2))
		end
		return ComputedResult
	end)
	local AnchoredFunction = p1.anchored
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: Parent (upval), BarFunction (copy)
		local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
		local BarResult = BarFunction(p3)
		local TitleText = BarResult.titleText
		
		if not TitleText then
			if BarResult.titleKey then
				return (GetLocalizationStoreFunction().getText(BarResult.titleKey)(p3))
			end
			TitleText = nil
		end
		return TitleText
	end)
	local Computed3 = SignalsModule.createComputed(function(p3)
		-- upvalues: HeaderRow (copy)
		return HeaderRow.slotGeometry(p3)
	end)
	local t = {}
	
	local function report(Key)
		-- upvalues: t (copy), ReportShellErrorModule (upval)
		if not t[Key] then
			t[Key] = true
			ReportShellErrorModule(Key, { source = "AppChrome" })
		end
	end
	
	local t1 = {}
	local Computed4 = SignalsModule.createComputed(function(p3)
		-- upvalues: BarFunction (copy), WidgetsFunction (copy), HeaderRow (copy), Computed2 (copy), t1 (ref), CreateHeaderFitModule (upval), Computed3 (copy), report (copy)
		local BarResult = BarFunction(p3)
		local WidgetsResult = WidgetsFunction()
		local List1 = {}
		local t = {}
		local v1 = nil
		
		local function _(Id, Forms)
			-- upvalues: List1 (copy)
			table.insert(List1, { id = Id, forms = Forms })
		end
		
		local _ = function(Name, Slot, Min)
			return { { name = Name, slot = Slot, min = Min } }
		end
		
		if BarResult.leadingAction ~= "none" then
			table.insert(List1, {
				id = "leadingAction",
				forms = {
					{
						name = "icon",
						slot = "leading",
						min = HeaderRow.iconRun(1, p3)
					}
				}
			})
		end
		local Leading: string = if BarResult.titleAlignment == "leading" then "leading" else "center"
		
		if BarResult.titleWidget then
			table.insert(List1, {
				id = "title",
				forms = {
					{
						name = "widget",
						slot = Leading,
						min = if WidgetsResult then WidgetsResult.titleWidgetWidth(BarResult.titleWidget, p3) else 0
					}
				}
			})
		else
			local ComputedResult = Computed2(p3)
			
			if ComputedResult ~= nil then
				local TitleWidthResult = HeaderRow.titleWidth(ComputedResult, BarResult.leadingAction ~= "none", p3)
				table.insert(List1, {
					id = "title",
					forms = {
						if Leading == "leading" then {
							name = "leading",
							slot = "leading",
							min = TitleWidthResult
						} else {
							name = "centered",
							slot = "center",
							min = 0,
							max = TitleWidthResult
						}
					}
				})
			end
		end
		local FormsOf = if WidgetsResult then WidgetsResult.formsOf else nil
		local Id = ""
		
		local _ = function()
			-- upvalues: v1 (ref), t (copy), Id (ref), HeaderRow (upval), p3 (copy), List1 (copy)
			if v1 ~= nil then
				t[Id] = v1
				table.insert(List1, {
					id = Id,
					forms = {
						{
							name = "icon",
							slot = "trailing",
							min = HeaderRow.iconRun(#v1, p3)
						}
					}
				})
				v1 = nil
			end
		end
		
		for _, value in BarResult.trailing do
			if value.kind == "custom" then
				local List = v1 or {}
				
				if v1 == nil then
					Id = `custom:{value.id}`
					v1 = List
				end
				table.insert(List, value)
				continue
			else
				if v1 ~= nil then
					t[Id] = v1
					table.insert(List1, {
						id = Id,
						forms = {
							{
								name = "icon",
								slot = "trailing",
								min = HeaderRow.iconRun(#v1, p3)
							}
						}
					})
					v1 = nil
				end
				table.insert(List1, {
					id = value.id,
					forms = (if FormsOf then FormsOf(value.id, p3) else nil) or {
						{
							name = "icon",
							slot = "trailing",
							min = HeaderRow.iconButton(p3)
						}
					}
				})
			end
		end
		if v1 ~= nil then
			t[Id] = v1
			table.insert(List1, {
				id = Id,
				forms = {
					{
						name = "icon",
						slot = "trailing",
						min = HeaderRow.iconRun(#v1, p3)
					}
				}
			})
			v1 = nil
		end
		t1 = t
		
		return CreateHeaderFitModule(List1, Computed3(p3), report)
	end)
	local Computed5 = SignalsModule.createComputed(function(p4)
		-- upvalues: Computed4 (copy), Computed1 (copy)
		return Computed4(p4).resolve(Computed1(p4))
	end)
	local Computed6 = SignalsModule.createComputed(function(p4)
		-- upvalues: Computed4 (copy), Computed5 (copy), Computed (copy), Computed3 (copy), PredictHeaderWidthsModule (upval)
		local ComputedResult = Computed4(p4)
		local ComputedResult1 = Computed5(p4)
		local ComputedResult2 = Computed(p4)
		local ComputedResult3 = Computed3(p4)
		local PredictHeaderWidthsModuleResult = PredictHeaderWidthsModule(ComputedResult, ComputedResult1, ComputedResult2, ComputedResult3)
		local Tbl = {}
		local Forms = {}
		local Leading = 0
		local Trailing = 0
		local Count = 0
		local Count1 = 0
		local Id = nil
		
		for i, item in ComputedResult.items do
			local Form = item.forms[ComputedResult.formAt(i, ComputedResult1)]
			
			if Form ~= nil and Form.isHidden ~= true then
				local PredictHeaderWidthsModuleResultEntry = PredictHeaderWidthsModuleResult[i]
				Tbl[item.id] = PredictHeaderWidthsModuleResultEntry
				Forms[item.id] = Form
				
				if Form.slot == "leading" then
					Leading += PredictHeaderWidthsModuleResultEntry + (if Count > 0 then ComputedResult3.gaps.leading else 0)
					Count += 1
				elseif Form.slot == "trailing" then
					Trailing += PredictHeaderWidthsModuleResultEntry + (if Count1 > 0 then ComputedResult3.gaps.trailing else 0)
					Count1 += 1
				elseif item.id ~= "title" and Id == nil then
					Id = item.id
				end
			end
		end
		return {
			widths = table.freeze(Tbl),
			forms = table.freeze(Forms),
			row = ComputedResult2,
			leading = Leading,
			trailing = Trailing,
			inline = Id
		}
	end, sameDrawn)
	local Computed7 = SignalsModule.createComputed(function(p5)
		-- upvalues: Computed4 (copy), Computed6 (copy), t1 (ref)
		local ComputedResult = Computed4(p5)
		local ComputedResult1 = Computed6(p5)
		local List = {}
		
		for _, item in ComputedResult.items do
			local Form = ComputedResult1.forms[item.id]
			
			if Form ~= nil then
				local Leading: string = if item.id == "leadingAction" then "leading" elseif item.id == "title" then "title" elseif t1[item.id] == nil then "action" else "custom"
				table.insert(List, {
					id = item.id,
					kind = Leading,
					slot = Form.slot,
					form = Form.name,
					min = Form.min,
					max = Form.max,
					width = ComputedResult1.widths[item.id],
					action = if Leading == "action" then item.id else nil,
					custom = t1[item.id]
				})
			end
		end
		return List
	end, function(List, p6): boolean
		if #List ~= #p6 then
			return false
		end
		for i, value in List do
			local v2 = p6[i]
			
			if value.id ~= v2.id or value.slot ~= v2.slot or value.form ~= v2.form or value.min ~= v2.min or value.max ~= v2.max or value.width ~= v2.width or value.custom ~= v2.custom then
				return false
			end
		end
		return true
	end)
	local Computed8 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed6 (copy)
		return Computed6(p7).widths
	end, TypedTutilsModule.shallowEqual)
	local Computed9 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed6 (copy)
		return Computed6(p7).inline
	end)
	local Computed10 = SignalsModule.createComputed(function(p7)
		-- upvalues: Computed6 (copy)
		local ComputedResult = Computed6(p7)
		
		return ComputedResult.inline and ComputedResult.widths[ComputedResult.inline] or 0
	end)
	local Computed11 = SignalsModule.createComputed(function(p7): number
		-- upvalues: Computed6 (copy), BarFunction (copy), Computed3 (copy)
		local ComputedResult = Computed6(p7)
		local Title = ComputedResult.forms.title
		
		if Title == nil or BarFunction(p7).titleWidget ~= nil then
			return 0
		else
			local Title1 = ComputedResult.widths.title or 0
			
			return if Title.slot == "center" then math.max(0, Title1) else math.max(0, (math.min(Title1, ComputedResult.row - Computed3(p7).required(math.max(0, ComputedResult.leading - Title1), 0, ComputedResult.trailing))))
		end
	end)
	local Frozen = table.freeze({})
	local Computed12 = SignalsModule.createComputed(function(p7)
		-- upvalues: AnchoredFunction (copy), Frozen (copy), Computed6 (copy)
		if AnchoredFunction == nil then
			return Frozen
		end
		local Tbl = nil
		local ComputedResult = Computed6(p7)
		
		for i in AnchoredFunction(p7) do
			local Width = ComputedResult.widths[i]
			
			if ComputedResult.inline ~= i and Width ~= nil then
				local Tbl1 = Tbl or {}
				Tbl1[i] = Width
				Tbl = Tbl1
			end
		end
		return if Tbl then table.freeze(Tbl) else Frozen
	end, TypedTutilsModule.shallowEqual)
	local Computed13 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Computed9 (copy), AnchoredFunction (copy)
		local ComputedResult = Computed9(p8)
		
		return AnchoredFunction ~= nil and (ComputedResult ~= nil and AnchoredFunction(p8)[ComputedResult] == true)
	end)
	local Signal, Signal2 = SignalsModule.createSignal((table.freeze({})))
	
	return table.freeze({
		fit = Computed4,
		step = Computed5,
		widths = Computed8,
		items = Computed7,
		actionAnchor = function(Inline, p8)
			-- upvalues: Computed6 (copy), Signal (copy), Computed3 (copy)
			local ComputedResult = Computed6(p8)
			local SignalResultEntry = Signal(p8)[Inline]
			
			if SignalResultEntry == nil or ComputedResult.widths[Inline] == nil then
				return nil
			else
				local IsInlineMatch = ComputedResult.inline == Inline
				
				return {
					frame = SignalResultEntry,
					isInline = IsInlineMatch,
					room = if IsInlineMatch then Computed3(p8).room(ComputedResult.row, ComputedResult.leading, ComputedResult.trailing) else 0
				}
			end
		end,
		formOf = function(p8, p9)
			-- upvalues: Computed6 (copy)
			local Form = Computed6(p9).forms[p8]
			
			return if Form == nil then "hidden" else Form.name
		end,
		inlineAction = Computed9,
		inlineWidth = Computed10,
		title = Computed2,
		titleCap = Computed11,
		isFieldHidden = Computed13,
		iconHeld = Computed12,
		setActionFrame = function(Key, p8)
			-- upvalues: Signal (copy), Signal2 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult[Key] ~= p8 then
				local Copy = table.clone(SignalResult)
				Copy[Key] = p8
				Signal2(table.freeze(Copy))
				
				return
			end
		end
	})
end