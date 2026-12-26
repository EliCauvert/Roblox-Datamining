-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

return {
	Dark = function()
		return {
			ActionAlert = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(253, 121, 104) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 24) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.6, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(235, 241, 255) }
			},
			ActionStandard = {
				Background = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 24) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(233, 226, 228) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			Common = {
				Backdrop = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(71, 6, 38) },
				Scrim = { Transparency = 0.25, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				}
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(233, 226, 228) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(200, 222, 254) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(196, 186, 189) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = { Transparency = 0.08, Color3 = Color3.fromRGB(113, 4, 55) },
				OverMedia_100 = { Transparency = 0.08, Color3 = Color3.fromRGB(123, 5, 59) },
				OverMedia_200 = { Transparency = 0.08, Color3 = Color3.fromRGB(137, 6, 65) },
				OverMedia_300 = { Transparency = 0.08, Color3 = Color3.fromRGB(151, 7, 72) }
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) }
			},
			Shift = {
				Shift_100 = {
					Transparency = 0.96,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Shift_200 = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Shift_300 = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Shift_400 = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(255, 227, 235)
				}
			},
			State = {
				Hover = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(255, 255, 255) },
				Press = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				}
			},
			Stroke = {
				Default = {
					Transparency = 0.88,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Emphasis = {
					Transparency = 0.84,
					Color3 = Color3.fromRGB(255, 227, 235)
				},
				Muted = {
					Transparency = 0.92,
					Color3 = Color3.fromRGB(255, 227, 235)
				}
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(113, 4, 55) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(123, 5, 59) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(137, 6, 65) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(151, 7, 72) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(188, 190, 200) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(242, 186, 42) }
			}
		}
	end,
	Light = function()
		return {
			ActionAlert = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(192, 24, 12) }
			},
			ActionEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(247, 247, 248) }
			},
			ActionLink = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 23) }
			},
			ActionOverMedia = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			ActionSoftEmphasis = {
				Background = { Transparency = 0.7, Color3 = Color3.fromRGB(51, 95, 255) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(0, 20, 92) }
			},
			ActionStandard = {
				Background = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 23) }
			},
			ActionSubEmphasis = {
				Background = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(248, 245, 246) }
			},
			ActionSubtle = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 0, Color3 = Color3.fromRGB(73, 83, 90) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 23) }
			},
			ActionUtility = {
				Background = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Border = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Foreground = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 23) }
			},
			Common = {
				Backdrop = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				HeavyDivider = { Transparency = 0.96, Color3 = Color3.fromRGB(76, 46, 53) },
				NavigationBar = { Transparency = 0, Color3 = Color3.fromRGB(251, 188, 208) },
				Scrim = { Transparency = 0.5, Color3 = Color3.fromRGB(10, 10, 14) },
				Shadow = { Transparency = 0.5, Color3 = Color3.fromRGB(0, 0, 0) },
				Shimmer = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) }
			},
			Content = {
				Default = { Transparency = 0, Color3 = Color3.fromRGB(93, 78, 81) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(29, 22, 23) },
				Link = { Transparency = 0, Color3 = Color3.fromRGB(15, 25, 138) },
				Muted = { Transparency = 0, Color3 = Color3.fromRGB(109, 95, 98) }
			},
			None = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
			OverMedia = {
				OverMedia_0 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(251, 227, 233)
				},
				OverMedia_100 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(250, 214, 225)
				},
				OverMedia_200 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(251, 227, 233)
				},
				OverMedia_300 = {
					Transparency = 0.08,
					Color3 = Color3.fromRGB(250, 214, 225)
				}
			},
			Selection = {
				End = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Start = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) }
			},
			Shift = {
				Shift_100 = { Transparency = 0.96, Color3 = Color3.fromRGB(76, 46, 53) },
				Shift_200 = { Transparency = 0.92, Color3 = Color3.fromRGB(76, 46, 53) },
				Shift_300 = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) },
				Shift_400 = { Transparency = 0.84, Color3 = Color3.fromRGB(76, 46, 53) }
			},
			State = {
				Hover = { Transparency = 0.92, Color3 = Color3.fromRGB(76, 46, 53) },
				Idle = { Transparency = 1, Color3 = Color3.fromRGB(0, 0, 0) },
				Press = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) }
			},
			Stroke = {
				Default = { Transparency = 0.88, Color3 = Color3.fromRGB(76, 46, 53) },
				Emphasis = { Transparency = 0.84, Color3 = Color3.fromRGB(76, 46, 53) },
				Muted = { Transparency = 0.92, Color3 = Color3.fromRGB(76, 46, 53) }
			},
			Surface = {
				Surface_0 = { Transparency = 0, Color3 = Color3.fromRGB(251, 227, 233) },
				Surface_100 = { Transparency = 0, Color3 = Color3.fromRGB(250, 214, 225) },
				Surface_200 = { Transparency = 0, Color3 = Color3.fromRGB(251, 227, 233) },
				Surface_300 = { Transparency = 0, Color3 = Color3.fromRGB(250, 214, 225) }
			},
			System = {
				Alert = { Transparency = 0, Color3 = Color3.fromRGB(223, 40, 31) },
				Contrast = { Transparency = 0, Color3 = Color3.fromRGB(18, 18, 21) },
				Emphasis = { Transparency = 0, Color3 = Color3.fromRGB(51, 95, 255) },
				Neutral = { Transparency = 0, Color3 = Color3.fromRGB(73, 77, 90) },
				Success = { Transparency = 0, Color3 = Color3.fromRGB(57, 197, 130) },
				Warning = { Transparency = 0, Color3 = Color3.fromRGB(140, 83, 3) }
			}
		}
	end
}