local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FnResult = Jest.fn(function() end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: FnResult (copy)
	return { reportError = FnResult }
end)
local CreateBuilderConfigModule = require(SduiBuilder.createBuilderConfig)
local BuildStringPropModule = require(SduiBuilder.PropBuilder.buildStringProp)
local BuildInputsForNestedComponentModule = require(SduiBuilder.PropBuilder.buildInputsForNestedComponent)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function createResolver(Callback)
	-- upvalues: CreateBuilderConfigModule (copy)
	return CreateBuilderConfigModule({
		appPage = "TEST_APP_PAGE",
		debugName = "TEST_DEBUG_NAME",
		getTemplateForRobloxComponent = function()
			return nil
		end,
		resolveTranslation = function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1.map_key)
		end
	}).resolveLocalizedLiteral
end

local function _(Map_key)
	return {
		namespace = "Feature.Home",
		key = "Banner.Title",
		map_key = Map_key
	}
end

DescribeFunction("createBuilderConfig resolveLocalizedLiteral", function()
	-- upvalues: BeforeEachFunction (copy), FnResult (copy), ItFunction (copy), createResolver (copy), ExpectFunction (copy), CreateBuilderConfigModule (copy), BuildStringPropModule (copy), PropResultCategory (copy), BuildInputsForNestedComponentModule (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult (upval)
		FnResult.mockClear()
	end)
	ItFunction("SHOULD resolve through resolveTranslation at lookup time", function()
		-- upvalues: createResolver (upval), ExpectFunction (upval), FnResult (upval)
		local config = { def67890 = "New banner" }
		ExpectFunction(createResolver(function(p1)
			-- upvalues: config (copy)
			return config[p1]
		end)({
			namespace = "Feature.Home",
			key = "Banner.Title",
			map_key = "def67890"
		})).toBe("New banner")
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report a missing literal when resolveTranslation has no value", function()
		-- upvalues: createResolver (upval), ExpectFunction (upval), FnResult (upval)
		ExpectFunction(createResolver(function()
			return nil
		end)({
			namespace = "Feature.Home",
			key = "Banner.Title",
			map_key = "def67890"
		})).toBeNil()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	
	for _, value in {
		{ label = "invalid reference", reference = {} },
		{
			label = "missing literal",
			reference = {
				namespace = "Feature.Home",
				key = "Banner.Title",
				map_key = "missing"
			}
		}
	} do
		ItFunction(`SHOULD attribute {value.label} to each child using the shared resolver`, function()
			-- upvalues: createResolver (upval), CreateBuilderConfigModule (upval), BuildStringPropModule (upval), value (copy), ExpectFunction (upval), PropResultCategory (upval), FnResult (upval)
			local Resolver = createResolver(function()
				return nil
			end)
			
			for i, value1 in { "Title", "Subtitle" } do
				local BuilderConfigModule = CreateBuilderConfigModule({
					appPage = "Home",
					debugName = "Home",
					getTemplateForRobloxComponent = function()
						return nil
					end,
					resolveTranslation = function()
						return nil
					end
				})
				BuilderConfigModule.resolveLocalizedLiteral = Resolver
				BuilderConfigModule.errorContext = {
					fullName = `Home.Feed.{value1}`,
					rctPath = `Feed.{value1}`,
					templateId = `{value1}-template`
				}
				local Translation, Translation2 = BuildStringPropModule("translation", value.reference, function()
					return {}
				end, function()
					return {}
				end, BuilderConfigModule)
				ExpectFunction(Translation).toBeNil()
				ExpectFunction(Translation2).toBe(PropResultCategory.Failed)
				ExpectFunction(FnResult).toHaveBeenCalledTimes(i)
				local CallEntry = FnResult.mock.calls[i][2]
				
				for _, value2 in { "fullName", "rctPath", "templateId" } do
					ExpectFunction(CallEntry[value2]).toBe(BuilderConfigModule.errorContext[value2])
				end
			end
		end)
	end
	ItFunction("SHOULD attribute a missing translated nested input to its owning node", function()
		-- upvalues: CreateBuilderConfigModule (upval), BuildInputsForNestedComponentModule (upval), ExpectFunction (upval), FnResult (upval)
		local BuilderConfigModule = CreateBuilderConfigModule({
			appPage = "Home",
			debugName = "Home",
			getTemplateForRobloxComponent = function()
				return nil
			end,
			resolveTranslation = function()
				return nil
			end
		})
		BuilderConfigModule.errorContext = {
			fullName = "Home.Feed.Carousel[continuePlaying]",
			rctPath = "Feed.Carousel",
			templateId = "carousel-template"
		}
		local t = {}
		BuildInputsForNestedComponentModule(function()
			return {}
		end, {
			title = {
				kind = {
					type = "translation",
					value = {
						namespace = "Feature.Home",
						key = "Banner.Title",
						map_key = "missing"
					}
				}
			}
		}, function()
			return {}
		end, false, t, BuilderConfigModule)
		ExpectFunction(t.title).toBeNil()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		local CallEntry = FnResult.mock.calls[1][2]
		
		for _, value in { "fullName", "rctPath", "templateId" } do
			ExpectFunction(CallEntry[value]).toBe(BuilderConfigModule.errorContext[value])
		end
	end)
end)