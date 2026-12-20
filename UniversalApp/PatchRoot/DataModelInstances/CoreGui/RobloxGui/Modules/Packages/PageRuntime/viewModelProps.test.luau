local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ViewModelPropsModule = require(Parent.PageRuntime.viewModelProps)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(p1)
	-- upvalues: ViewModelPropsModule (copy)
	return (ViewModelPropsModule.createPropsReader(p1))
end

local function onTap() end

local function makeViewModel()
	-- upvalues: onTap (copy)
	return {
		label = function(_): string
			return "hi"
		end,
		online = function(_): boolean
			return true
		end,
		missing = function(_)
			return nil
		end,
		onTap = onTap,
		onEndReached = function() end,
		headerTitle = function(_): string
			return "title"
		end,
		listItems = function(_)
			return {}
		end
	}
end

DescribeFunction("createPropsReader", function()
	-- upvalues: ItFunction (copy), makeViewModel (copy), ViewModelPropsModule (copy), onTap (copy), ExpectFunction (copy)
	ItFunction("reads the props the one-shot viewModelProps reads", function()
		-- upvalues: makeViewModel (upval), ViewModelPropsModule (upval), onTap (upval), ExpectFunction (upval)
		local ViewModel = makeViewModel()
		local config = { label = "hi", online = true, onTap = onTap }
		ExpectFunction(ViewModelPropsModule.createPropsReader(ViewModel)(false)).toEqual(config)
		ExpectFunction(ViewModelPropsModule.viewModelProps(ViewModel, false)).toEqual(config)
	end)
	ItFunction("splits the keys once: a field added after the reader is built is never read", function()
		-- upvalues: makeViewModel (upval), ViewModelPropsModule (upval), ExpectFunction (upval)
		local ViewModel = makeViewModel()
		local Count = 0
		
		function ViewModel:label(): string
			-- upvalues: Count (ref)
			Count += 1
			
			return "hi"
		end
		
		local PropsReader = ViewModelPropsModule.createPropsReader(ViewModel)
		
		function ViewModel:late(): string
			return "late"
		end
		
		local PropsReaderResult = PropsReader(false)
		local PropsReaderResult1 = PropsReader(false)
		ExpectFunction(PropsReaderResult.late).toBeNil()
		ExpectFunction(Count).toBe(2)
		ExpectFunction(PropsReaderResult).never.toBe(PropsReaderResult1)
		ExpectFunction(PropsReaderResult).toEqual(PropsReaderResult1)
	end)
	ItFunction("passes the scope to every state getter", function()
		-- upvalues: onTap (upval), ViewModelPropsModule (upval), ExpectFunction (upval)
		local t = {}
		ExpectFunction(ViewModelPropsModule.createPropsReader({
			label = function(Label): string
				-- upvalues: t (copy)
				t.label = Label
				
				return "hi"
			end,
			online = function(Online): boolean
				-- upvalues: t (copy)
				t.online = Online
				
				return true
			end,
			onTap = onTap
		})("scope").label).toBe("hi")
		ExpectFunction(t).toEqual({ label = "scope", online = "scope" })
	end)
end)