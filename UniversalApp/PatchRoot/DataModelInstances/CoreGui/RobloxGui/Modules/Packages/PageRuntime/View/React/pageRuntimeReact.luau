local Parent = script:FindFirstAncestor("PageRuntime").Parent
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageContainerModule = require(Parent.PageRuntime.View.React.pageContainer)
local UseEntryViewModelModule = require(Parent.PageRuntime.View.React.useEntryViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")

local function _(p1, p2)
	-- upvalues: PageRuntime (copy), TypedReactModule (copy)
	local t = {}
	
	return function(p3)
		-- upvalues: p2 (copy), p1 (copy), t (copy), PageRuntime (upval), TypedReactModule (upval)
		local Kind = p3.item.kind
		local Kind1 = if Kind == nil or p2 == nil then Kind else p2[Kind] or Kind
		local Callback = if Kind1 == nil then nil else p1[Kind1]
		
		if Callback ~= nil then
			return TypedReactModule.createElement(Callback(), p3)
		end
		local Text = tostring(Kind1)
		
		if not t[Text] then
			t[Text] = true
			PageRuntime.warning(`no row view for kind {Text} (lplat.json layout.rows)`, { kind = Text })
		end
		return nil
	end
end

return (table.freeze({
	routeView = function(p3)
		-- upvalues: PageContainerModule (copy), PageRuntime (copy), TypedReactModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy), UseEntryViewModelModule (copy), PageFrameModule (copy)
		local Definition = p3.definition
		local FieldReaders = p3.fieldReaders
		local PageContainerModuleResult = PageContainerModule(p3.view)
		local StickyHeader = p3.stickyHeader
		local PageContainerModuleResult1 = if StickyHeader == nil then nil else PageContainerModule(StickyHeader)
		local Rows = p3.rows
		local Layout = Definition.layout
		
		if Rows == nil then
			local Rows1: ((any) -> any)? = nil
		else
			local RowViews = if Layout then Layout.rowViews else nil
			local t = {}
			
			local function Rows1(p4)
				-- upvalues: RowViews (copy), Rows (copy), t (copy), PageRuntime (upval), TypedReactModule (upval)
				local Kind = p4.item.kind
				local Kind1 = if Kind == nil or RowViews == nil then Kind else RowViews[Kind] or Kind
				local Callback = if Kind1 == nil then nil else Rows[Kind1]
				
				if Callback ~= nil then
					return TypedReactModule.createElement(Callback(), p4)
				end
				local Text = tostring(Kind1)
				
				if not t[Text] then
					t[Text] = true
					PageRuntime.warning(`no row view for kind {Text} (lplat.json layout.rows)`, { kind = Text })
				end
				return nil
			end
		end
		local function frame(Entry)
			-- upvalues: CreatePageFunction (upval), Definition (copy), JsonAdapterModule (upval), UseEntryViewModelModule (upval), TypedReactModule (upval), PageFrameModule (upval), PageContainerModuleResult (copy), FieldReaders (copy), PageContainerModuleResult1 (copy), Rows1 (copy)
			return TypedReactModule.createElement(PageFrameModule, {
				resource = CreatePageFunction({ definition = Definition, adapter = JsonAdapterModule }),
				body = PageContainerModuleResult,
				viewModel = UseEntryViewModelModule(Entry),
				fieldReaders = FieldReaders,
				entry = Entry,
				stickyHeader = PageContainerModuleResult1,
				row = Rows1
			})
		end
		
		return TypedReactModule.memo(function(p4)
			-- upvalues: frame (copy)
			return frame(p4.entry)
		end)
	end,
	footer = function(Callback)
		-- upvalues: UseEntryViewModelModule (copy), TypedReactModule (copy)
		return TypedReactModule.memo(function(p4)
			-- upvalues: UseEntryViewModelModule (upval), TypedReactModule (upval), Callback (copy)
			local UseEntryViewModelModuleResult = UseEntryViewModelModule(p4.entry)
			
			return TypedReactModule.createElement(Callback(), (TypedReactModule.useMemo(function()
				-- upvalues: UseEntryViewModelModuleResult (copy)
				return { viewModel = UseEntryViewModelModuleResult }
			end, { UseEntryViewModelModuleResult })))
		end)
	end,
	subtabRow = function(Callback)
		-- upvalues: TypedReactModule (copy)
		return TypedReactModule.memo(function(p4)
			-- upvalues: Callback (copy), TypedReactModule (upval)
			local CallbackResult = Callback(p4.headerKey)
			
			return if CallbackResult == nil then nil else TypedReactModule.createElement(CallbackResult.react(), {})
		end)
	end
}))