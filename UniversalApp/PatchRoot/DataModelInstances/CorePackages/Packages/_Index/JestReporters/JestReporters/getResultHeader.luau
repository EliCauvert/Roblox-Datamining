local Parent = script.Parent
local Parent1 = Parent.Parent
local Boolean = require(Parent1.LuauPolyfill).Boolean
local ChalkLuaModule = require(Parent1.ChalkLua)
local _ = require(Parent1.JestTestResult)
local _ = require(Parent1.JestTypes)
local FormatTimeFunction = require(Parent1.JestUtil).formatTime
local UtilsModule = require(Parent.utils)
local FormatTestPathFunction = UtilsModule.formatTestPath
local PrintDisplayNameFunction = UtilsModule.printDisplayName

local function v7(...)
	-- upvalues: ChalkLuaModule (copy)
	return ChalkLuaModule.reset(ChalkLuaModule.bold(ChalkLuaModule.bgRed(...)))
end

local ResetResult = if ChalkLuaModule.supportsColor == nil or ChalkLuaModule.supportsColor == true then ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.bold(ChalkLuaModule.red(string.format(" %s ", "FAIL"))))) else "FAIL"
local ResetResult1 = if ChalkLuaModule.supportsColor == nil or ChalkLuaModule.supportsColor == true then ChalkLuaModule.reset(ChalkLuaModule.inverse(ChalkLuaModule.bold(ChalkLuaModule.green(string.format(" %s ", "PASS"))))) else "PASS"

return {
	default = function(p1, p2, p3): string
		-- upvalues: FormatTestPathFunction (copy), ResetResult (copy), ResetResult1 (copy), Boolean (copy), v7 (copy), FormatTimeFunction (copy), PrintDisplayNameFunction (copy)
		local FormatTestPathResult = FormatTestPathFunction(p3 or p2, p1.testFilePath)
		
		if p1.numFailingTests == nil then
			p1.numFailingTests = 0
		end
		local ResetResult2 = if p1.numFailingTests > 0 or p1.testExecError ~= nil then ResetResult else ResetResult1
		local List = {}
		
		if p1.perfStats ~= nil and Boolean.toJSBoolean(p1.perfStats.slow) then
			table.insert(List, v7(FormatTimeFunction(p1.perfStats.runtime / 1000, 0)))
		end
		if p1.memoryUsage ~= nil then
			local function _(p4: number): number
				return (math.floor(p4 / 1024 / 1024))
			end
			
			table.insert(List, (" %sMB heap size"):format((tostring((math.floor(p1.memoryUsage / 1024 / 1024))))))
		end
		return string.format("%s %s%s %s", ResetResult2, if p3 == nil or not Boolean.toJSBoolean(p3.displayName) then "" else PrintDisplayNameFunction(p3) .. " ", FormatTestPathResult, table.concat(List, " "))
	end
}