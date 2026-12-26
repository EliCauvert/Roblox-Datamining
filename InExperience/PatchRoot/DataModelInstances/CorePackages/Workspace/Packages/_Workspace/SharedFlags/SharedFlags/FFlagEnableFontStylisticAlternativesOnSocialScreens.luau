-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetFFlagLuaAppEnableOpenTypeSupportModule = require(script.Parent.GetFFlagLuaAppEnableOpenTypeSupport)

return game:DefineFastFlag("FFlagEnableFontStylisticAlternativesOnSocialScreens", false) and GetFFlagLuaAppEnableOpenTypeSupportModule()