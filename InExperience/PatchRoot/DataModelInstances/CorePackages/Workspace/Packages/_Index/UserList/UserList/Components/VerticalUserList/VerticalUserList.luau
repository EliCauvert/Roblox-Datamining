-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local View = require(Parent.Foundation).View
local FlatList = require(Parent.VirtualizedList).FlatList
local _ = require(UserList.Common.Types)
local EnumsModule = require(UserList.Common.Enums)
local UseEntitiesModule = require(UserList.Hooks.useEntities)
local UseEntitySelectionHandlerModule = require(UserList.Hooks.useEntitySelectionHandler)
local UseRenderEntityModule = require(UserList.Hooks.useRenderEntity)
local UseFixedRowLayoutModule = require(UserList.Hooks.useFixedRowLayout)
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListRowSelectionOriginSourceModule = require(UserList.Flags.FFlagUserListRowSelectionOriginSource)
local FFlagUserListDisableVirtualizationConfigModule = require(UserList.Flags.FFlagUserListDisableVirtualizationConfig)
local FFlagUserListFixedRowHeightConfig = require(Parent.SharedFlags).FFlagUserListFixedRowHeightConfig
local CtaModule = if FFlagUserListCtaIntegrationEnabled then require(UserList.Cta) else nil
local Properties = {
	BackgroundTransparency = 1,
	ScrollBarThickness = 0,
	BorderSizePixel = 0
}
local JoinResult = CryoModule.Dictionary.join(Properties, { Selectable = false })
local Properties1 = { BackgroundTransparency = 1 }

local function keyExtractor(p1, _)
	return p1
end

local function VerticalUserList(p1)
	-- upvalues: UseEntitiesModule (copy), UseEntitySelectionHandlerModule (copy), FFlagUserListRowSelectionOriginSourceModule (copy), ReactModule (copy), UseRenderEntityModule (copy), EnumsModule (copy), FFlagUserListSurfaceExtensions (copy), FFlagUserListFixedRowHeightConfig (copy), UseFixedRowLayoutModule (copy), View (copy), FlatList (copy), keyExtractor (copy), FFlagUserListDisableVirtualizationConfigModule (copy), JoinResult (copy), Properties (copy), Properties1 (copy)
	local UseEntitiesModuleResult = UseEntitiesModule(p1.entities)
	local UseEntitySelectionHandlerModuleResult = UseEntitySelectionHandlerModule(p1.onRowSelected, if FFlagUserListRowSelectionOriginSourceModule then p1.rowSelectionConfig else nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		if not p1.initialRowCount or p1.initialRowCount >= #p1.entities then
			return p1.entities
		end
		local Entities = {}
		
		for i = 1, p1.initialRowCount do
			table.insert(Entities, p1.entities[i])
		end
		return Entities
	end, { p1.entities, p1.initialRowCount })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy)
		local Ids = {}
		
		for _, Value in UseMemoResult do
			table.insert(Ids, Value.id)
		end
		return Ids
	end, { UseMemoResult })
	local UseRenderEntityModuleResult = UseRenderEntityModule({
		entitiesMap = UseEntitiesModuleResult.entitiesMap,
		onActivated = UseEntitySelectionHandlerModuleResult,
		renderRow = p1.renderRow,
		configs = p1.configs,
		layoutMode = EnumsModule.LayoutMode.Vertical,
		firstRowRef = if FFlagUserListSurfaceExtensions then p1.firstRowRef else nil
	})
	local UseFixedRowLayoutModuleResult = if FFlagUserListFixedRowHeightConfig then UseFixedRowLayoutModule(p1.configs ~= nil and p1.configs.fixedRowHeight == true, if p1.ListHeaderComponent then true else false) else nil
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRenderEntityModuleResult (copy), FFlagUserListFixedRowHeightConfig (upval), UseFixedRowLayoutModuleResult (copy)
		return UseRenderEntityModuleResult(p2.item, p2.index, if FFlagUserListFixedRowHeightConfig and UseFixedRowLayoutModuleResult then UseFixedRowLayoutModuleResult.itemSize else nil)
	end, {
		UseRenderEntityModuleResult,
		if FFlagUserListFixedRowHeightConfig then UseFixedRowLayoutModuleResult else nil
	})
	
	if #p1.entities == 0 then
		return nil
	elseif p1.isScrollEnabled then
		return ReactModule.createElement(View, { tag = "size-full-0 fill", LayoutOrder = p1.layoutOrder }, {
			List = ReactModule.createElement(FlatList, {
				windowSize = 3,
				initialNumToRender = 10,
				onEndReachedThreshold = 2,
				data = UseMemoResult1,
				renderItem = UseResult,
				keyExtractor = keyExtractor,
				disableVirtualization = if FFlagUserListDisableVirtualizationConfigModule and p1.configs and p1.configs.disableVirtualization then true else nil,
				getItemLayout = if FFlagUserListFixedRowHeightConfig and UseFixedRowLayoutModuleResult then UseFixedRowLayoutModuleResult.getItemLayout else nil,
				onEndReached = if FFlagUserListSurfaceExtensions then p1.onEndReached else nil,
				style = if FFlagUserListSurfaceExtensions and p1.configs and p1.configs.disableRowActivation then JoinResult else Properties,
				contentContainerStyle = Properties1,
				ListHeaderComponent = if FFlagUserListFixedRowHeightConfig and UseFixedRowLayoutModuleResult and p1.ListHeaderComponent then ReactModule.createElement(View, {
					tag = "size-full-0 auto-y",
					onAbsoluteSizeChanged = UseFixedRowLayoutModuleResult.onHeaderSizeChanged
				}, { Header = p1.ListHeaderComponent }) else p1.ListHeaderComponent,
				ListFooterComponent = p1.ListFooterComponent
			})
		})
	else
		return ReactModule.createElement(View, {
			tag = "size-full-0 auto-y col gap-xxsmall",
			LayoutOrder = p1.layoutOrder
		}, {
			EntityRows = ReactModule.createElement(ReactModule.Fragment, {}, unpack(ReactModule.useMemo(function()
				-- upvalues: UseMemoResult1 (copy), ReactModule (upval), View (upval), UseRenderEntityModuleResult (copy)
				local Elements = {}
				
				for LayoutOrder, Key in ipairs(UseMemoResult1) do
					Elements[LayoutOrder] = ReactModule.createElement(View, {
						tag = "size-full-0 auto-y",
						key = Key,
						LayoutOrder = LayoutOrder
					}, { Content = UseRenderEntityModuleResult(Key, LayoutOrder) })
				end
				return Elements
			end, { UseMemoResult1, UseRenderEntityModuleResult })))
		})
	end
end

local function VerticalUserListWithCta(Tbl)
	-- upvalues: CtaModule (copy), ReactModule (copy), VerticalUserList (copy)
	if CtaModule ~= nil and Tbl.ctaConfig ~= nil then
		return ReactModule.createElement(CtaModule.CtaRenderRowBridge, {
			ctaConfig = Tbl.ctaConfig,
			renderRow = Tbl.renderRow,
			render = function(RenderRow)
				-- upvalues: Tbl (copy), ReactModule (upval), VerticalUserList (upval)
				local Copy = table.clone(Tbl)
				Copy.renderRow = RenderRow
				
				return ReactModule.createElement(VerticalUserList, Copy)
			end
		})
	else
		return ReactModule.createElement(VerticalUserList, Tbl)
	end
end

return if FFlagUserListCtaIntegrationEnabled then VerticalUserListWithCta else VerticalUserList