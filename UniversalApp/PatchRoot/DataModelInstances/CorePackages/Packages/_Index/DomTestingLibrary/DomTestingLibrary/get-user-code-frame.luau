local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local ChalkModule = require(Parent.Chalk)
local FsModule = require(script.Parent.jsHelpers.fs)
local CodeFrameColumnsFunction = require(script.Parent.jsHelpers["babel-code-frame"]).codeFrameColumns

local function getCodeFrame(Text: string): string
	-- upvalues: FsModule (copy), CodeFrameColumnsFunction (copy), ChalkModule (copy)
	local StartIndex1, EndIndex = string.find(Text, "%s+")
	local StartIndex: number = if StartIndex1 then EndIndex + 1 else 1
	local Segment = string.sub(Text, StartIndex, (string.find(Text:sub(StartIndex), " ") or #Text + 1) - 1)
	local v1 = Segment:split(":")
	local v2 = v1[1]
	local Number: number? = tonumber(v1[2], 10)
	local Number1: number? = tonumber(v1[3], 10)
	local FileSync = ""
	
	return if pcall(function()
		-- upvalues: FileSync (ref), FsModule (upval), v2 (copy)
		FileSync = FsModule.readFileSync(v2)
	end) then ("%s\n%s\n"):format(ChalkModule.dim(Segment), (CodeFrameColumnsFunction(FileSync, { start = { line = Number, column = Number1 } }, { highlightCode = true, linesBelow = 0 }))) else ""
end

return {
	getUserCodeFrame = function()
		-- upvalues: FsModule (copy), Boolean (copy), CodeFrameColumnsFunction (copy), LuauPolyfillModule (copy), Array (copy), getCodeFrame (copy)
		return if FsModule.readFileSync and Boolean.toJSBoolean(CodeFrameColumnsFunction) then getCodeFrame((Array.find(Array.slice((LuauPolyfillModule.Error.new().stack or ""):split("\n"), 2), function(p1: string): boolean
			return not p1:find("Packages%._Index")
		end))) else ""
	end
}