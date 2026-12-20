local Parent = script.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TutilsModule = require(Parent.tutils)
local TypedTutilsModule = require(script.Parent.TypedTutils)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
DescribeFunction("TypedTutils.shallowEqual", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), TypedTutilsModule (copy), TutilsModule (copy)
	ItFunction("matches tutils", function()
		-- upvalues: ExpectFunction (upval), TypedTutilsModule (upval), TutilsModule (upval)
		local Beta = {}
		
		for _, value in {
			{ { alpha = 1, beta = Beta }, { alpha = 1, beta = Beta } },
			{ { alpha = 1 }, { alpha = 2 } },
			{ { alpha = 1 }, { alpha = 1, beta = 2 } },
			{ { alpha = 1, beta = 2 }, { alpha = 1 } },
			{ Beta, Beta },
			{ nil, {} }
		} do
			ExpectFunction(TypedTutilsModule.shallowEqual(value[1], value[2])).toBe(TutilsModule.shallowEqual(value[1], value[2]))
		end
		ExpectFunction(TypedTutilsModule.shallowEqual({ alpha = 1, beta = 2 }, { alpha = 1, beta = 3 }, { beta = true })).toBe(true)
		ExpectFunction(TypedTutilsModule.shallowEqual({ alpha = 1, beta = 2 }, { alpha = 2, beta = 3 }, { beta = true })).toBe(false)
	end)
end)
DescribeFunction("TypedTutils.shallowMemo", function()
	-- upvalues: ItFunction (copy), TypedTutilsModule (copy), ExpectFunction (copy)
	ItFunction("keeps the previous table while the next is shallow-equal, and returns a changed one", function()
		-- upvalues: TypedTutilsModule (upval), ExpectFunction (upval)
		local config = { alpha = 1, beta = 2 }
		local ShallowMemoResult = TypedTutilsModule.shallowMemo(function(_)
			-- upvalues: config (copy)
			return { alpha = config.alpha, beta = config.beta }
		end)
		local ShallowMemoResultResult = ShallowMemoResult(false)
		ExpectFunction(ShallowMemoResult(false)).toBe(ShallowMemoResultResult)
		config.beta = 3
		local ShallowMemoResultResult1 = ShallowMemoResult(false)
		ExpectFunction(ShallowMemoResultResult1).never.toBe(ShallowMemoResultResult)
		ExpectFunction(ShallowMemoResultResult1.beta).toBe(3)
		ExpectFunction(ShallowMemoResult(false)).toBe(ShallowMemoResultResult1)
	end)
end)