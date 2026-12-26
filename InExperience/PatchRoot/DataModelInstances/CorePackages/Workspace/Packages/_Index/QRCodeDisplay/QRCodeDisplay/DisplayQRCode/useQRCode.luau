-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local QRCodeDisplay = script:FindFirstAncestor("QRCodeDisplay")
local Parent = QRCodeDisplay.Parent
local ReactModule = require(Parent.React)
local QRCodeModule = require(Parent.QRCode)
local EcToNumberModule = require(script.Parent.ecToNumber)
local _ = require(QRCodeDisplay.Common.ECLevels)

return function(p1)
	-- upvalues: ReactModule (copy), QRCodeModule (copy), EcToNumberModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: QRCodeModule (upval), p1 (copy), EcToNumberModule (upval)
		local _, QrcodeResult2 = QRCodeModule.qrcode(p1.toEncode, EcToNumberModule(p1.ecLevel))
		
		return QrcodeResult2
	end, { p1.toEncode, p1.ecLevel })
end