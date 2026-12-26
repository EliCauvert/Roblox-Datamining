-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local TModule = require(script:FindFirstAncestor("AvatarExperienceNavigation").Parent.t)
local RouteInfoModule = require(script.Parent.RouteInfo)
local _ = require(script.Parent.Types)
local Module = {}
Module.__index = Module
Module.maxPreviousCount = 2
Module.Interface = TModule.strictInterface({
	current = RouteInfoModule.Interface,
	previousPages = TModule.optional(TModule.array(RouteInfoModule.Interface)),
	opaque = RouteInfoModule.Interface,
	isVisible = TModule.boolean,
	isOverlayVisible = TModule.boolean
})

function Module.new(p1)
	-- upvalues: RouteInfoModule (copy), Module (copy)
	local Data = {
		current = p1.current or RouteInfoModule.EMPTY,
		previousPages = p1.previousPages or {},
		opaque = p1.opaque or RouteInfoModule.EMPTY,
		isVisible = p1.isVisible or false,
		isOverlayVisible = p1.isOverlayVisible or false
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:__tostring(): string
	local Current = self.current
	local Opaque = self.opaque
	local Text = (("AvatarRoute[" .. (if self.isVisible then "Visible" else "Not Visible")) .. (if self.isOverlayVisible then " *Overlay" else "")) .. ", " .. tostring(Current)
	
	if Current.name ~= Opaque.name then
		Text ..= ", opaque: " .. tostring(Opaque)
	end
	return Text .. "]"
end

function Module.__eq(p1, p2): boolean
	return if p1 and p2 then if rawequal(p1, p2) then true else p1.isVisible == p2.isVisible and (p1.isOverlayVisible == p2.isOverlayVisible and p1.current == p2.current) and p1.opaque == p2.opaque else false
end

return Module