local CreateEngineLinkingModule = require(script.Parent.createEngineLinking)
local JestGlobalsModule = require(script:FindFirstAncestor("Host").Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local Config = nil

local function _(p1)
	-- upvalues: CreateEngineLinkingModule (copy)
	return CreateEngineLinkingModule(function(p2): boolean
		-- upvalues: p1 (copy)
		return p1 and p2 == "EnableDLICInternalIngressSeeding"
	end)
end

BeforeEachFunction(function()
	-- upvalues: List (copy), Config (ref)
	table.clear(List)
	Config = {
		IsUrlRegistered = function(_, p1): boolean
			-- upvalues: List (upval)
			table.insert(List, `registered {p1}`)
			
			return true
		end,
		CreateInternalDlic = function(_, p1, p2): string
			-- upvalues: List (upval)
			table.insert(List, `create {p1} {p2}`)
			
			return "id-1"
		end,
		DetectDlic = function(_, p1)
			-- upvalues: List (upval)
			table.insert(List, `dlic {p1}`)
		end,
		DetectUrl = function(_, p1)
			-- upvalues: List (upval)
			table.insert(List, `url {p1}`)
		end,
		OpenUrl = function(_, p1): boolean
			-- upvalues: List (upval)
			table.insert(List, `open {p1}`)
			
			return true
		end
	}
end)
local GetServiceFunction = game.GetService
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Config (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Config (upval), GetServiceFunction (upval)
		return if p1 == "LinkingService" then Config else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("routeUrl", function()
	-- upvalues: ItFunction (copy), CreateEngineLinkingModule (copy), ExpectFunction (copy), List (copy), Config (ref)
	ItFunction("seeds an intent record first when the engine has the feature", function()
		-- upvalues: CreateEngineLinkingModule (upval), ExpectFunction (upval), List (upval)
		local v1 = true
		ExpectFunction((CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).routeUrl("https://a"))).toEqual({ status = "sent", intent = "seeded" })
		ExpectFunction(List).toEqual({ "create https://a lua_internal", "dlic id-1" })
	end)
	ItFunction("detects the URL plainly when the engine lacks the feature", function()
		-- upvalues: CreateEngineLinkingModule (upval), ExpectFunction (upval), List (upval)
		local v1 = false
		ExpectFunction((CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).routeUrl("https://a"))).toEqual({ status = "sent", intent = "unavailable" })
		ExpectFunction(List).toEqual({ "url https://a" })
	end)
	ItFunction("falls back to plain detection when seeding returns no id", function()
		-- upvalues: Config (upval), CreateEngineLinkingModule (upval), ExpectFunction (upval), List (upval)
		function Config.CreateInternalDlic()
			return nil
		end
		
		local v1 = true
		ExpectFunction((CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).routeUrl("https://a"))).toEqual({ status = "sent", intent = "seedFailed" })
		ExpectFunction(List).toEqual({ "url https://a" })
	end)
	ItFunction("answers failed when the engine throws", function()
		-- upvalues: Config (upval), CreateEngineLinkingModule (upval), ExpectFunction (upval)
		function Config.DetectUrl()
			error("boom", 0)
		end
		
		local v1 = false
		ExpectFunction((CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).routeUrl("https://a"))).toEqual({ status = "failed", detail = "boom" })
	end)
end)
DescribeFunction("isRegistered", function()
	-- upvalues: ItFunction (copy), Config (ref), ExpectFunction (copy), CreateEngineLinkingModule (copy), List (copy)
	ItFunction("answers what the engine answers", function()
		-- upvalues: Config (upval), ExpectFunction (upval), CreateEngineLinkingModule (upval)
		function Config.IsUrlRegistered(): boolean
			return false
		end
		
		local v1 = false
		ExpectFunction(CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).isRegistered("https://a")).toEqual({ status = "checked", registered = false })
	end)
	ItFunction("answers true when the engine registers the link", function()
		-- upvalues: ExpectFunction (upval), CreateEngineLinkingModule (upval), List (upval)
		local v1 = false
		ExpectFunction(CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).isRegistered("https://a")).toEqual({ status = "checked", registered = true })
		ExpectFunction(List).toEqual({ "registered https://a" })
	end)
	ItFunction("answers failed with the error when the engine throws, not unregistered", function()
		-- upvalues: Config (upval), ExpectFunction (upval), CreateEngineLinkingModule (upval)
		function Config.IsUrlRegistered()
			error("boom", 0)
		end
		
		local v1 = false
		ExpectFunction(CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end).isRegistered("https://a")).toEqual({ status = "failed", detail = "boom" })
	end)
end)
DescribeFunction("openInBrowser", function()
	-- upvalues: ItFunction (copy), CreateEngineLinkingModule (copy), ExpectFunction (copy), Config (ref)
	ItFunction("reports opened, refused and failed", function()
		-- upvalues: CreateEngineLinkingModule (upval), ExpectFunction (upval), Config (upval)
		local v1 = false
		local EngineLinkingModule = CreateEngineLinkingModule(function(p1): boolean
			-- upvalues: v1 (copy)
			return v1 and p1 == "EnableDLICInternalIngressSeeding"
		end)
		ExpectFunction(EngineLinkingModule.openInBrowser("https://a")).toBe("opened")
		
		function Config.OpenUrl(): boolean
			return false
		end
		
		ExpectFunction(EngineLinkingModule.openInBrowser("https://a")).toBe("refused")
		
		function Config.OpenUrl()
			error("boom", 0)
		end
		
		ExpectFunction(EngineLinkingModule.openInBrowser("https://a")).toBe("failed")
	end)
end)