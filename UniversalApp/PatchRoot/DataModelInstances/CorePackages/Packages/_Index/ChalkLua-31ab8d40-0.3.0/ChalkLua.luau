local function stringReplaceAll(Text: string, Pattern, Open): string
	local FoundAt: number? = string.find(Text, Pattern, 1, true)
	
	if FoundAt == nil then
		return Text
	end
	local CountPattern = #Pattern
	local StartIndex = 1
	local Text1 = ""
	repeat
		Text1 ..= string.sub(Text, StartIndex, FoundAt - 1) .. Pattern .. Open
		StartIndex = FoundAt + CountPattern
		FoundAt = string.find(Text, Pattern, StartIndex, true)
	until FoundAt == nil
	return Text1 .. string.sub(Text, StartIndex)
end

local function stringEncaseCRLFWithFirstIndex(Text: string, Close, Open, FoundAt: number?): string
	local StartIndex = 1
	local Text1 = ""
	repeat
		local IsSegmentMatch = string.sub(Text, FoundAt - 1, FoundAt - 1) == "\r"
		Text1 ..= string.sub(Text, StartIndex, if IsSegmentMatch then FoundAt - 2 else FoundAt - 1) .. Close .. if IsSegmentMatch then "\r\n" else "\n" .. Open
		StartIndex = FoundAt + 1
		FoundAt = string.find(Text, "\n", StartIndex)
	until FoundAt == nil
	return Text1 .. string.sub(Text, StartIndex)
end

local t = {}

for _, value in pairs({
	modifier = {
		reset = { 0, 0 },
		bold = { 1, 22 },
		dim = { 2, 22 },
		italic = { 3, 23 },
		underline = { 4, 24 },
		overline = { 53, 55 },
		inverse = { 7, 27 },
		hidden = { 8, 28 },
		strikethrough = { 9, 29 }
	},
	color = {
		black = { 30, 39 },
		red = { 31, 39 },
		green = { 32, 39 },
		yellow = { 33, 39 },
		blue = { 34, 39 },
		magenta = { 35, 39 },
		cyan = { 36, 39 },
		white = { 37, 39 },
		blackBright = { 90, 39 },
		gray = { 90, 39 },
		grey = { 90, 39 },
		redBright = { 91, 39 },
		greenBright = { 92, 39 },
		yellowBright = { 93, 39 },
		blueBright = { 94, 39 },
		magentaBright = { 95, 39 },
		cyanBright = { 96, 39 },
		whiteBright = { 97, 39 }
	},
	bgColor = {
		bgBlack = { 40, 49 },
		bgRed = { 41, 49 },
		bgGreen = { 42, 49 },
		bgYellow = { 43, 49 },
		bgBlue = { 44, 49 },
		bgMagenta = { 45, 49 },
		bgCyan = { 46, 49 },
		bgWhite = { 47, 49 },
		bgBlackBright = { 100, 49 },
		bgGray = { 100, 49 },
		bgGrey = { 100, 49 },
		bgRedBright = { 101, 49 },
		bgGreenBright = { 102, 49 },
		bgYellowBright = { 103, 49 },
		bgBlueBright = { 104, 49 },
		bgMagentaBright = { 105, 49 },
		bgCyanBright = { 106, 49 },
		bgWhiteBright = { 107, 49 }
	}
}) do
	for i, value1 in pairs(value) do
		t[i] = {
			open = string.format("%c[%dm", 27, value1[1]),
			close = string.format("%c[%dm", 27, value1[2])
		}
	end
end
local Callback = nil
local Callback1 = nil

local function compositeStyler(p1, p2)
	-- upvalues: Callback (ref)
	return Callback(p1.open .. p2.open, p2.close .. p1.close)
end

local function environmentSupported(): boolean
	local Success, Result = pcall(function()
		return game:GetService("RunService")
	end)
	
	if Success then
		local Success1, Result1 = pcall(function()
			return game:GetService("ProcessService")
		end)
		
		return if Success1 and Result1 then true else Result:IsServer() and not Result:IsStudio() or false
	else
		return true
	end
end

local config = { level = 2 }

if _G.NOCOLOR or not environmentSupported() then
	config.level = 0
end
setmetatable(config, {
	__call = function(_, p1): string
		return if p1 == nil or type(p1) == "string" and #p1 == 0 then "" else tostring(p1)
	end
})

Callback = function(Formatted, Formatted1)
	-- upvalues: Callback1 (ref), compositeStyler (copy)
	local config = { open = Formatted, close = Formatted1 }
	setmetatable(config, {
		__call = function(p1, p2)
			-- upvalues: Callback1 (upval)
			return Callback1(p1, p2)
		end,
		__concat = function(p1, p2)
			-- upvalues: compositeStyler (upval)
			return compositeStyler(p1, p2)
		end
	})
	
	return config
end

Callback1 = function(p1, Text): string
	-- upvalues: config (copy), stringReplaceAll (copy), stringEncaseCRLFWithFirstIndex (copy)
	if Text == nil or type(Text) == "string" and #Text == 0 then
		return ""
	end
	if config.level == 0 then
		return (tostring(Text))
	end
	local Open = p1.open
	local Close = p1.close
	
	if string.match(Text, "\27") then
		Text = stringReplaceAll(Text, p1.close, p1.open)
	end
	local FoundAt: number? = string.find(Text, "\n")
	
	if FoundAt ~= nil then
		Text = stringEncaseCRLFWithFirstIndex(Text, Close, Open, FoundAt)
	end
	return p1.open .. tostring(Text) .. p1.close
end

local function noStyle()
	-- upvalues: Callback (ref)
	return Callback("", "")
end

local Formatted = string.format("%c[%dm", 27, 39)
local Formatted1 = string.format("%c[%dm", 27, 49)
local Formatted2 = string.format("%c[%dm", 27, 0)

for i1, value2 in pairs(t) do
	config[i1] = Callback(value2.open, value2.close)
end
config.reset = Callback(Formatted2, Formatted2)

local function rgbToAnsi256(Number: number, Number1: number, Number2: number): number
	return if Number == Number1 and Number1 == Number2 then if Number < 8 then 16 elseif Number > 248 then 231 else math.round((Number - 8) / 247 * 24 + 232) else math.round(Number / 255 * 5) * 36 + 16 + math.round(Number1 / 255 * 5) * 6 + math.round(Number2 / 255 * 5)
end

function config.rgb(p1: number, p2: number, p3: number)
	-- upvalues: noStyle (copy), rgbToAnsi256 (copy), Callback (ref), Formatted (copy)
	return if type(p1) == "number" and type(p2) == "number" and type(p3) == "number" and p1 <= 255 and p1 >= 0 and p2 <= 255 and p2 >= 0 and p3 <= 255 and p3 >= 0 then Callback(string.format("%c[%d;5;%dm", 27, 38, (rgbToAnsi256(p1, p2, p3))), Formatted) else noStyle()
end

function config.bgRgb(p1: number, p2: number, p3: number)
	-- upvalues: noStyle (copy), rgbToAnsi256 (copy), Callback (ref), Formatted1 (copy)
	return if type(p1) == "number" and type(p2) == "number" and type(p3) == "number" and p1 <= 255 and p1 >= 0 and p2 <= 255 and p2 >= 0 and p3 <= 255 and p3 >= 0 then Callback(string.format("%c[%d;5;%dm", 27, 48, (rgbToAnsi256(p1, p2, p3))), Formatted1) else noStyle()
end

local function _(Text: string)
	-- upvalues: rgbToAnsi256 (copy)
	return (rgbToAnsi256(tonumber(string.sub(Text, 2, 3), 16), tonumber(string.sub(Text, 4, 5), 16), (tonumber(string.sub(Text, 6, 7), 16))))
end

function config.hex(Text: string)
	-- upvalues: noStyle (copy), rgbToAnsi256 (copy), Callback (ref), Formatted (copy)
	return if type(Text) == "string" and string.find(Text, "#%X") == nil and #Text == 7 then Callback(string.format("%c[%d;5;%dm", 27, 38, (rgbToAnsi256(tonumber(string.sub(Text, 2, 3), 16), tonumber(string.sub(Text, 4, 5), 16), (tonumber(string.sub(Text, 6, 7), 16))))), Formatted) else noStyle()
end

function config.bgHex(Text: string)
	-- upvalues: noStyle (copy), rgbToAnsi256 (copy), Callback (ref), Formatted1 (copy)
	return if type(Text) == "string" and string.find(Text, "#%X") == nil and #Text == 7 then Callback(string.format("%c[%d;5;%dm", 27, 48, (rgbToAnsi256(tonumber(string.sub(Text, 2, 3), 16), tonumber(string.sub(Text, 4, 5), 16), (tonumber(string.sub(Text, 6, 7), 16))))), Formatted1) else noStyle()
end

function config.ansi(p1: number)
	-- upvalues: noStyle (copy), Callback (ref), Formatted (copy)
	return if type(p1) == "number" and p1 >= 30 and (p1 <= 37 or p1 >= 90) and p1 <= 97 then Callback(string.format("%c[%dm", 27, p1), Formatted) else noStyle()
end

function config.bgAnsi(p1: number)
	-- upvalues: noStyle (copy), Callback (ref), Formatted1 (copy)
	return if type(p1) == "number" and p1 >= 40 and (p1 <= 47 or p1 >= 100) and p1 <= 107 then Callback(string.format("%c[%dm", 27, p1), Formatted1) else noStyle()
end

function config.ansi256(p1: number)
	-- upvalues: noStyle (copy), Callback (ref), Formatted (copy)
	return if type(p1) == "number" and p1 >= 0 and p1 <= 255 then Callback(string.format("%c[%d;5;%dm", 27, 38, p1), Formatted) else noStyle()
end

function config.bgAnsi256(p1: number)
	-- upvalues: noStyle (copy), Callback (ref), Formatted1 (copy)
	return if type(p1) == "number" and p1 >= 0 and p1 <= 255 then Callback(string.format("%c[%d;5;%dm", 27, 48, p1), Formatted1) else noStyle()
end

return config