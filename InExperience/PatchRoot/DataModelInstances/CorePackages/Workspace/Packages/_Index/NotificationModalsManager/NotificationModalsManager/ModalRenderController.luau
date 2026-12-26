-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactModule = require(Parent.React)
local NotificationModalBaseModule = require(script.Parent.Components.NotificationModalBase)
local Root = nil
local T = {}

local function UpdateRoot(p1) --[[ Line: 13 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (ref), Root (ref), ReactModule (copy), NotificationModalBaseModule (copy)
	if T and T.ModalKey ~= p1.ModalKey and T.Params and T.Params.CloseCallback then
		T.Params.CloseCallback()
	end
	T = p1
	Root:render(ReactModule.createElement(NotificationModalBaseModule, p1))
end

return {
	OpenModal = function(ModalKey, Component, Params): boolean
		-- upvalues: Root (ref), ReactRobloxModule (copy), T (ref), ReactModule (copy), NotificationModalBaseModule (copy), UpdateRoot (copy)
		if not Root then
			local NotificationModals = Instance.new("Folder")
			NotificationModals.Name = "NotificationModals"
			NotificationModals.Parent = game:GetService("CoreGui")
			Root = ReactRobloxModule.createRoot(NotificationModals)
		end
		local Data = {
			ModalKey = ModalKey,
			Component = Component,
			Params = Params,
			CloseModal = function()
				-- upvalues: ModalKey (copy), Root (upval), T (upval), ReactModule (upval), NotificationModalBaseModule (upval), UpdateRoot (upval)
				if Root and ModalKey == T.ModalKey then
					local T1 = {}
					UpdateRoot(T1)
				end
			end
		}
		UpdateRoot(Data)
		return true
	end,
	CloseModal = function(ModalKey)
		-- upvalues: Root (ref), T (ref), ReactModule (copy), NotificationModalBaseModule (copy), UpdateRoot (copy)
		if Root and ModalKey == T.ModalKey then
			local T1 = {}
			UpdateRoot(T1)
		end
	end
}