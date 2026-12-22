local Parent = script:FindFirstAncestor("SduiCollections").Parent
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local CollectionCarouselPlaceholderModule = require(Parent.SduiCollections.Components.CollectionCarouselPlaceholder)
local SignalsModule = require(Parent.Signals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local Definition = CollectionCarouselPlaceholderModule.definition
local ItemDefinition = {
	name = "Cell",
	viewModel = function(_)
		return {}
	end
}
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function renderView(p1)
	-- upvalues: Callback (copy), ConstantGetterModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), CollectionCarouselPlaceholderModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(800, 400) }, {
			Placeholder = TypedReactModule.createElement(CollectionCarouselPlaceholderModule.react(), {
				viewModel = {
					backgroundStyle = ConstantGetterModule(nil),
					cornerRadius = ConstantGetterModule(nil),
					anchorPoint = ConstantGetterModule(nil),
					position = ConstantGetterModule(nil),
					layoutOrder = ConstantGetterModule(nil),
					nodeZIndex = ConstantGetterModule(nil),
					hidesHeader = ConstantGetterModule(p1),
					headerWidthFraction = ConstantGetterModule(0.4),
					headerHeight = ConstantGetterModule(24),
					estimatedListHeight = ConstantGetterModule(0),
					headerToRowGap = ConstantGetterModule(12),
					itemsPerRow = ConstantGetterModule(3),
					itemPlaceholderNode = ConstantGetterModule(nil),
					layout = ConstantGetterModule(ConstantGetterModule({
						gutter = 12,
						isPeekItemVisible = false,
						itemSize = Vector2.new(100, 150)
					}))
				}
			})
		})
	}))
end

DescribeFunction("CollectionCarouselPlaceholder", function()
	-- upvalues: ItFunction (copy), renderView (copy), ExpectFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), CreateViewModelParentModule (copy), ConstantGetterModule (copy), Definition (copy), CollectionItemSizeModule (copy), GetStoreModule (copy), HeightFunction (copy), GetCompositionLayoutModule (copy), CollectionCarouselModule (copy), ItemListOfModule (copy), ItemDefinition (copy), CountOwnNodesModule (copy)
	ItFunction("SHOULD render the header and the row skeletons", function()
		-- upvalues: renderView (upval), ExpectFunction (upval)
		local Container = renderView(false).container
		local Header = Container:FindFirstChild("Header", true)
		local Row = Container:FindFirstChild("Row", true)
		ExpectFunction(Header).never.toBeNil()
		ExpectFunction(Row).never.toBeNil()
		ExpectFunction(Header.Size.X.Scale).toBeCloseTo(0.4, 5)
		ExpectFunction(Row.Size.X.Scale).toBe(1)
		ExpectFunction(Row.Size.Y.Offset > 0).toBe(true)
	end)
	ItFunction("SHOULD drop the header with hideHeader", function()
		-- upvalues: renderView (upval), ExpectFunction (upval)
		local RenderViewResult = renderView(true)
		ExpectFunction(RenderViewResult.container:FindFirstChild("Header", true)).toBeNil()
		ExpectFunction(RenderViewResult.container:FindFirstChild("Row", true)).never.toBeNil()
	end)
	ItFunction("SHOULD count the items from the page canvas's layout store", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ConstantGetterModule (upval), Definition (upval), CollectionItemSizeModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ScopedCollectionLayoutStoreModule = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(800)))
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			page = {
				layoutStore = ScopedCollectionLayoutStoreModule,
				contentWidth = ConstantGetterModule(768),
				canvasPadding = ConstantGetterModule(32)
			}
		})
		ExpectFunction(ViewModelParentModule.createChild(Definition, SignalsModule.createComputed(function()
			-- upvalues: CollectionItemSizeModule (upval)
			return { collectionItemSize = CollectionItemSizeModule.Small }
		end))(false).itemsPerRow(false)).toBe(ScopedCollectionLayoutStoreModule.getItemsPerRow.Small(false))
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD reserve the real header's height and gap, so swapping in the content does not move the row", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), Definition (upval), SignalsModule (upval), GetStoreModule (upval), HeightFunction (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Child = ViewModelParentModule.createChild(Definition, SignalsModule.createComputed(function()
			return {}
		end))
		local Tokens = GetStoreModule().getTokens(false)
		local TextSizeOffset = CallbackResult.getDisplayStore().getTextSizeOffset(false)
		ExpectFunction(Child(false).headerHeight(false)).toBeGreaterThanOrEqual(HeightFunction(Tokens.Typography.HeadingSmall, 1, TextSizeOffset) + Tokens.Gap.XXSmall + HeightFunction(Tokens.Typography.BodyMedium, 1, TextSizeOffset))
		ExpectFunction(Child(false).headerToRowGap(false)).toBe(Tokens.Size.Size_400)
		ViewModelParentModule2()
	end)
	
	for _, value in {
		"a narrow container on a wide viewport",
		"the full viewport width"
	} do
		for _, CollectionItemSize in {
			CollectionItemSizeModule.Small,
			CollectionItemSizeModule.Medium,
			""
		} do
			ItFunction(`SHOULD size "{CollectionItemSize}" items as the loaded carousel does for any item count in {value}`, function()
				-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), value (copy), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), GetCompositionLayoutModule (upval), ConstantGetterModule (upval), CreateViewModelParentModule (upval), Definition (upval), CollectionItemSize (copy), CollectionCarouselModule (upval), ItemListOfModule (upval), ItemDefinition (upval), ExpectFunction (upval)
				local _Vector2 = Vector2.new(1280, 800)
				Callback({ viewport = _Vector2 })
				InstallTestEnvironmentModule()
				local X = if value == "the full viewport width" then _Vector2.X else _Vector2.X * 0.425
				local ScopedCollectionLayoutStoreModule = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(X)))
				local Margin = GetCompositionLayoutModule().getLayout(false).margin
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
					page = {
						layoutStore = ScopedCollectionLayoutStoreModule,
						contentWidth = ConstantGetterModule(X - Margin),
						canvasPadding = ConstantGetterModule(Margin)
					}
				})
				local Child = ViewModelParentModule.createChild(Definition, SignalsModule.createComputed(function()
					-- upvalues: CollectionItemSize (upval)
					return { collectionItemSize = CollectionItemSize }
				end))
				local ItemsPerRowResult: number = Child(false).itemsPerRow(false)
				
				for _, value1 in { 1, ItemsPerRowResult, ItemsPerRowResult + 3 } do
					local t = {}
					
					for i = 1, value1 do
						t[i] = i
					end
					ExpectFunction(Child(false).layout(false)(false).itemSize.X).toBeCloseTo(ViewModelParentModule.createChild(CollectionCarouselModule.definition(), SignalsModule.createComputed(function()
						-- upvalues: ItemListOfModule (upval), t (copy), ItemDefinition (upval), CollectionItemSize (upval)
						return {
							items = ItemListOfModule(t),
							itemIdentity = function(_, p1): string
								return (tostring(p1))
							end,
							itemDefinition = ItemDefinition,
							itemInputs = function()
								return {}
							end,
							getItemHeight = function(p1)
								return p1
							end,
							collectionItemSize = CollectionItemSize
						}
					end))(false).layout(false)(false).itemSize.X, 3)
				end
				ViewModelParentModule2()
			end)
		end
	end
	ItFunction("SHOULD build no computed and no effect in the ViewModel: the layout is plain readers the View's binding runs", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), Definition (upval)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			ViewModelParentModule.createChild(Definition, function()
				return {}
			end)(false).layout(false)(false)
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), p1 (copy), ViewModelParentModule2 (copy)
				local v1 = ViewModelParentModule.createChild(Copy, function()
					return {}
				end)(false)
				
				if not p1 then
					v1.layout(false)(false)
					v1.headerHeight(false)
					v1.headerToRowGap(false)
				end
				ViewModelParentModule2()
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(0)
	end)
end)