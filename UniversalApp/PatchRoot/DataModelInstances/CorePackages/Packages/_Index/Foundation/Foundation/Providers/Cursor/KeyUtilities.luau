-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local CursorTypeModule = require(Foundation.Enums.CursorType)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)

local function migrateCursorType(p1) --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CursorTypeModule (copy)
	local Text = tostring(p1)
	
	return CursorTypeModule[string.gsub(Text, if Text:find("Kind") then "CursorKind%." else "CursorType%.", "")]
end

return {
	encodeKey = function(p1, p2, p3, p4, p5): string
		-- upvalues: ColorNamespaceModule (copy)
		local p6 = p2 or UDim.new(0, 0)
		local Thicker = p1.Stroke.Thicker
		local p7 = p4 or Thicker
		
		return p6.Scale .. " " .. p6.Offset .. " " .. (p3 or p1.Size.Size_150) - p7 .. " " .. p7 .. " " .. (p5 or ColorNamespaceModule.Color)
	end,
	decodeKey = function(Text: string)
		local Parts = if typeof(Text) == "string" then string.split(Text, " ") else Text
		local Number: number? = tonumber(Parts[1])
		local Number1: number? = tonumber(Parts[2])
		local Number2: number? = tonumber(Parts[3])
		
		return UDim.new(Number, (math.max(0, Number1 + Number2))), Number2, tonumber(Parts[4]), Parts[5]
	end,
	encodeCursorTypeKey = function(Text, p1): string
		-- upvalues: ColorNamespaceModule (copy)
		return Text .. " " .. (p1 or ColorNamespaceModule.Color)
	end,
	decodeCursorTypeKey = function(Text: string)
		local Parts = if typeof(Text) == "string" then string.split(Text, " ") else Text
		
		return Parts[1], Parts[2]
	end,
	mapCursorToKey = function(Text, p1): string
		-- upvalues: ColorNamespaceModule (copy), CursorTypeModule (copy), migrateCursorType (copy)
		if typeof(Text) == "table" then
			local Offset = Text.offset
			local BorderWidth = Text.borderWidth
			local Radius = Text.radius or UDim.new(0, 0)
			local Thicker = p1.Stroke.Thicker
			local BorderWidth1 = BorderWidth or Thicker
			
			return Radius.Scale .. " " .. Radius.Offset .. " " .. (Offset or p1.Size.Size_150) - BorderWidth1 .. " " .. BorderWidth1 .. " " .. ColorNamespaceModule.Color
		elseif Text == nil then
			local _UDim = UDim.new(0, 0)
			local Thicker = p1.Stroke.Thicker
			
			return _UDim.Scale .. " " .. _UDim.Offset .. " " .. p1.Size.Size_150 - Thicker .. " " .. Thicker .. " " .. ColorNamespaceModule.Color
		elseif typeof(Text) == "userdata" then
			return migrateCursorType(Text) .. " " .. ColorNamespaceModule.Color
		else
			return Text .. " " .. ColorNamespaceModule.Color
		end
	end
}