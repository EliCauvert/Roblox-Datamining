-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	
	return T
end

local function isRbxAssetId(Str: string): number
	return Str:find("rbxassetid://")
end

function Module:addPlay(Text: string, Playtime, Loopcount)
	if not Text:find("rbxassetid://") then return end
	local Segment: string = Text:sub(14)
	
	if self[Segment] == nil then
		self[Segment] = { playtime = Playtime, loopcount = Loopcount }
	else
		local v1 = self[Segment]
		v1.playtime += Playtime
		local v2 = self[Segment]
		v2.loopcount += Loopcount
	end
end

return Module