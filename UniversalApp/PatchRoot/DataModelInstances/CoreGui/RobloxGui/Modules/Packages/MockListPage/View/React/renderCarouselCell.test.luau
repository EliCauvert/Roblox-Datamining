local MockListPage = script:FindFirstAncestor("MockListPage")
local Parent = MockListPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local PagedCarouselProblemsFunction = require(Parent.Dev.CollectionViewsDev.View.React.pagedCarouselProblems).pagedCarouselProblems
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CarouselCellModule = require(MockListPage.ViewModel.carouselCell)
local RenderCarouselCellModule = require(script.Parent.renderCarouselCell)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local InstallFunction = v1.install
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("draws every cell at its slot after every arrow page", function()
	-- upvalues: Callback (copy), InstallFunction (copy), PagedCarouselProblemsFunction (copy), ReactTestingLibraryModule (copy), RenderCarouselCellModule (copy), CarouselCellModule (copy), ExpectFunction (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	InstallFunction()
	local PagedCarouselProblemsResult = PagedCarouselProblemsFunction(ReactTestingLibraryModule, {
		renderItem = RenderCarouselCellModule,
		itemDefinition = CarouselCellModule,
		itemInputs = function(_, p1)
			return { label = `1.{p1}` }
		end
	})
	ExpectFunction(table.concat(PagedCarouselProblemsResult, "\n", 1, (math.min(#PagedCarouselProblemsResult, 40)))).toBe("")
end, 30000)