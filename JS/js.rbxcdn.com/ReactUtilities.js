! function() {
    try {
        var r = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        r.SENTRY_RELEASE = {
            id: "8f4b8d862d54ef275efb16215e6fb0c897a0b63d"
        };
        var e = (new r.Error).stack;
        e && (r._sentryDebugIds = r._sentryDebugIds || {}, r._sentryDebugIds[e] = "2ff1efd4-f2ab-4b25-afe0-749c769be10b", r._sentryDebugIdIdentifier = "sentry-dbid-2ff1efd4-f2ab-4b25-afe0-749c769be10b")
    } catch (r) {}
}(),
function() {
    var r = {
            982: function(r, e, t) {
                "use strict";
                var n = this && this.__createBinding || (Object.create ? function(r, e, t, n) {
                        void 0 === n && (n = t), Object.defineProperty(r, n, {
                            enumerable: !0,
                            get: function() {
                                return e[t]
                            }
                        })
                    } : function(r, e, t, n) {
                        void 0 === n && (n = t), r[n] = e[t]
                    }),
                    i = this && this.__exportStar || function(r, e) {
                        for (var t in r) "default" === t || Object.prototype.hasOwnProperty.call(e, t) || n(e, r, t)
                    };
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), i(t(922), e), i(t(896), e), i(t(32), e), i(t(230), e)
            },
            922: function(r, e) {
                "use strict";
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), e.FoundationDark = void 0, e.FoundationDark = {
                    Color: {
                        Extended: {
                            Black: {
                                Black_0: "rgba(0, 0, 0, 0)",
                                Black_03: "rgba(0, 0, 0, 0.03)",
                                Black_05: "rgba(0, 0, 0, 0.05)",
                                Black_10: "rgba(0, 0, 0, 0.1)",
                                Black_15: "rgba(0, 0, 0, 0.15)",
                                Black_20: "rgba(0, 0, 0, 0.2)",
                                Black_30: "rgba(0, 0, 0, 0.3)",
                                Black_40: "rgba(0, 0, 0, 0.4)",
                                Black_50: "rgba(0, 0, 0, 0.5)",
                                Black_60: "rgba(0, 0, 0, 0.6)",
                                Black_70: "rgba(0, 0, 0, 0.7)",
                                Black_80: "rgba(0, 0, 0, 0.8)",
                                Black_85: "rgba(0, 0, 0, 0.85)",
                                Black_90: "rgba(0, 0, 0, 0.9)",
                                Black_95: "rgba(0, 0, 0, 0.95)",
                                Black_97: "rgba(0, 0, 0, 0.97)",
                                Black_100: "rgb(0, 0, 0)"
                            },
                            White: {
                                White_0: "rgba(255, 255, 255, 0)",
                                White_03: "rgba(255, 255, 255, 0.03)",
                                White_05: "rgba(255, 255, 255, 0.05)",
                                White_10: "rgba(255, 255, 255, 0.1)",
                                White_15: "rgba(255, 255, 255, 0.15)",
                                White_20: "rgba(255, 255, 255, 0.2)",
                                White_30: "rgba(255, 255, 255, 0.3)",
                                White_40: "rgba(255, 255, 255, 0.4)",
                                White_50: "rgba(255, 255, 255, 0.5)",
                                White_60: "rgba(255, 255, 255, 0.6)",
                                White_70: "rgba(255, 255, 255, 0.7)",
                                White_80: "rgba(255, 255, 255, 0.8)",
                                White_85: "rgba(255, 255, 255, 0.85)",
                                White_90: "rgba(255, 255, 255, 0.9)",
                                White_95: "rgba(255, 255, 255, 0.95)",
                                White_97: "rgba(255, 255, 255, 0.97)",
                                White_100: "rgb(255, 255, 255)"
                            },
                            Red: {
                                Red_100: "rgb(255, 234, 233)",
                                Red_200: "rgb(255, 223, 222)",
                                Red_300: "rgb(247, 205, 203)",
                                Red_400: "rgb(243, 178, 174)",
                                Red_500: "rgb(238, 151, 145)",
                                Red_600: "rgb(235, 121, 115)",
                                Red_700: "rgb(231, 87, 80)",
                                Red_800: "rgb(223, 40, 31)",
                                Red_900: "rgb(197, 18, 10)",
                                Red_1000: "rgb(164, 17, 9)",
                                Red_1100: "rgb(131, 15, 7)",
                                Red_1200: "rgb(100, 12, 5)",
                                Red_1300: "rgb(71, 8, 4)",
                                Red_1400: "rgb(40, 6, 3)"
                            },
                            Orange: {
                                Orange_100: "rgb(253, 232, 216)",
                                Orange_200: "rgb(252, 222, 199)",
                                Orange_300: "rgb(251, 206, 174)",
                                Orange_400: "rgb(251, 178, 134)",
                                Orange_500: "rgb(250, 148, 90)",
                                Orange_600: "rgb(245, 118, 48)",
                                Orange_700: "rgb(220, 100, 35)",
                                Orange_800: "rgb(192, 80, 20)",
                                Orange_900: "rgb(169, 67, 11)",
                                Orange_1000: "rgb(144, 51, 0)",
                                Orange_1100: "rgb(115, 40, 0)",
                                Orange_1200: "rgb(87, 30, 0)",
                                Orange_1300: "rgb(60, 21, 0)",
                                Orange_1400: "rgb(33, 13, 1)"
                            },
                            Yellow: {
                                Yellow_100: "rgb(253, 236, 193)",
                                Yellow_200: "rgb(250, 228, 170)",
                                Yellow_300: "rgb(247, 210, 115)",
                                Yellow_400: "rgb(242, 186, 42)",
                                Yellow_500: "rgb(219, 166, 31)",
                                Yellow_600: "rgb(196, 147, 21)",
                                Yellow_700: "rgb(174, 128, 11)",
                                Yellow_800: "rgb(151, 108, 0)",
                                Yellow_900: "rgb(129, 93, 0)",
                                Yellow_1000: "rgb(107, 76, 0)",
                                Yellow_1100: "rgb(83, 61, 2)",
                                Yellow_1200: "rgb(63, 45, 1)",
                                Yellow_1300: "rgb(44, 31, 0)",
                                Yellow_1400: "rgb(24, 17, 0)"
                            },
                            Green: {
                                Green_100: "rgb(208, 251, 227)",
                                Green_200: "rgb(176, 246, 208)",
                                Green_300: "rgb(142, 233, 182)",
                                Green_400: "rgb(101, 215, 157)",
                                Green_500: "rgb(57, 197, 130)",
                                Green_600: "rgb(29, 177, 106)",
                                Green_700: "rgb(12, 155, 90)",
                                Green_800: "rgb(1, 133, 75)",
                                Green_900: "rgb(2, 114, 64)",
                                Green_1000: "rgb(1, 95, 53)",
                                Green_1100: "rgb(0, 74, 41)",
                                Green_1200: "rgb(1, 56, 31)",
                                Green_1300: "rgb(10, 38, 18)",
                                Green_1400: "rgb(0, 22, 12)"
                            },
                            Turquoise: {
                                Turquoise_100: "rgb(200, 246, 255)",
                                Turquoise_200: "rgb(163, 239, 254)",
                                Turquoise_300: "rgb(126, 229, 248)",
                                Turquoise_400: "rgb(92, 210, 232)",
                                Turquoise_500: "rgb(57, 189, 216)",
                                Turquoise_600: "rgb(22, 169, 199)",
                                Turquoise_700: "rgb(4, 148, 178)",
                                Turquoise_800: "rgb(18, 125, 152)",
                                Turquoise_900: "rgb(5, 108, 130)",
                                Turquoise_1000: "rgb(5, 90, 106)",
                                Turquoise_1100: "rgb(4, 71, 84)",
                                Turquoise_1200: "rgb(2, 53, 63)",
                                Turquoise_1300: "rgb(2, 37, 44)",
                                Turquoise_1400: "rgb(2, 20, 24)"
                            },
                            Blue: {
                                Blue_100: "rgb(235, 241, 255)",
                                Blue_200: "rgb(204, 221, 255)",
                                Blue_300: "rgb(173, 201, 255)",
                                Blue_400: "rgb(143, 180, 255)",
                                Blue_500: "rgb(112, 160, 255)",
                                Blue_600: "rgb(82, 139, 255)",
                                Blue_700: "rgb(51, 95, 255)",
                                Blue_800: "rgb(20, 70, 255)",
                                Blue_900: "rgb(0, 53, 245)",
                                Blue_1000: "rgb(0, 45, 214)",
                                Blue_1100: "rgb(0, 39, 184)",
                                Blue_1200: "rgb(0, 34, 153)",
                                Blue_1300: "rgb(0, 27, 122)",
                                Blue_1400: "rgb(0, 20, 92)"
                            },
                            Purple: {
                                Purple_100: "rgb(241, 231, 255)",
                                Purple_200: "rgb(233, 222, 251)",
                                Purple_300: "rgb(226, 206, 253)",
                                Purple_400: "rgb(212, 181, 252)",
                                Purple_500: "rgb(197, 156, 249)",
                                Purple_600: "rgb(182, 130, 247)",
                                Purple_700: "rgb(167, 102, 245)",
                                Purple_800: "rgb(147, 72, 240)",
                                Purple_900: "rgb(130, 46, 231)",
                                Purple_1000: "rgb(108, 33, 198)",
                                Purple_1100: "rgb(86, 20, 165)",
                                Purple_1200: "rgb(65, 8, 134)",
                                Purple_1300: "rgb(45, 4, 96)",
                                Purple_1400: "rgb(28, 2, 59)"
                            },
                            Magenta: {
                                Magenta_100: "rgb(253, 232, 249)",
                                Magenta_200: "rgb(253, 221, 253)",
                                Magenta_300: "rgb(245, 200, 252)",
                                Magenta_400: "rgb(239, 170, 250)",
                                Magenta_500: "rgb(232, 139, 248)",
                                Magenta_600: "rgb(223, 106, 247)",
                                Magenta_700: "rgb(213, 64, 245)",
                                Magenta_800: "rgb(192, 10, 232)",
                                Magenta_900: "rgb(165, 14, 200)",
                                Magenta_1000: "rgb(138, 12, 167)",
                                Magenta_1100: "rgb(110, 7, 133)",
                                Magenta_1200: "rgb(84, 4, 103)",
                                Magenta_1300: "rgb(60, 2, 74)",
                                Magenta_1400: "rgb(35, 4, 42)"
                            },
                            Pink: {
                                Pink_100: "rgb(255, 230, 242)",
                                Pink_200: "rgb(254, 220, 236)",
                                Pink_300: "rgb(250, 202, 224)",
                                Pink_400: "rgb(247, 173, 207)",
                                Pink_500: "rgb(243, 143, 184)",
                                Pink_600: "rgb(238, 114, 161)",
                                Pink_700: "rgb(231, 78, 144)",
                                Pink_800: "rgb(205, 55, 123)",
                                Pink_900: "rgb(180, 43, 106)",
                                Pink_1000: "rgb(153, 29, 88)",
                                Pink_1100: "rgb(99, 3, 53)",
                                Pink_1200: "rgb(99, 3, 53)",
                                Pink_1300: "rgb(70, 4, 36)",
                                Pink_1400: "rgb(43, 2, 21)"
                            },
                            Gray: {
                                Gray_100: "rgb(247, 247, 248)",
                                Gray_200: "rgb(238, 239, 241)",
                                Gray_300: "rgb(230, 231, 234)",
                                Gray_400: "rgb(213, 215, 221)",
                                Gray_500: "rgb(188, 190, 200)",
                                Gray_600: "rgb(106, 111, 129)",
                                Gray_700: "rgb(73, 77, 90)",
                                Gray_800: "rgb(53, 55, 65)",
                                Gray_900: "rgb(39, 41, 48)",
                                Gray_1000: "rgb(32, 34, 39)",
                                Gray_1100: "rgb(25, 26, 31)",
                                Gray_1200: "rgb(18, 18, 21)"
                            }
                        },
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(18, 18, 21)",
                            Surface_100: "rgb(25, 26, 31)",
                            Surface_200: "rgb(32, 34, 39)",
                            Surface_300: "rgb(39, 41, 48)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(18, 18, 21, 0.92)",
                            OverMedia_100: "rgba(25, 26, 31, 0.92)",
                            OverMedia_200: "rgba(32, 34, 39, 0.92)",
                            OverMedia_300: "rgba(39, 41, 48, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(208, 217, 251, 0.04)",
                            Shift_200: "rgba(208, 217, 251, 0.08)",
                            Shift_300: "rgba(208, 217, 251, 0.12)",
                            Shift_400: "rgba(208, 217, 251, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(247, 247, 248)",
                            Default: "rgb(213, 215, 221)",
                            Muted: "rgb(188, 190, 200)",
                            Link: "rgb(82, 139, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(208, 217, 251, 0.16)",
                            Default: "rgba(208, 217, 251, 0.12)",
                            Muted: "rgba(208, 217, 251, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(247, 247, 248)",
                            Neutral: "rgb(188, 190, 200)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(208, 217, 251, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.75)",
                            Backdrop: "rgba(10, 10, 14, 0.75)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(18, 18, 21)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(255, 255, 255)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(208, 217, 251, 0.08)",
                            Press: "rgba(208, 217, 251, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.4)",
                            Foreground: "rgb(235, 241, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgb(213, 215, 221)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(240, 68, 51)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Config: {
                        Theme: {
                            Name: "Foundation",
                            IsFoundation: "true",
                            IsUIBlox: "false"
                        },
                        ColorMode: {
                            Name: "Dark",
                            IsDark: "true",
                            IsLight: "false"
                        },
                        UI: {
                            Interval: 4,
                            Scale: 1,
                            StrokeBase: 1
                        },
                        Text: {
                            Interval: 4,
                            Scale: 1,
                            Font: '"Builder Sans"',
                            NominalScale: 1,
                            InverseScale: 1
                        }
                    },
                    DarkMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(18, 18, 21)",
                            Surface_100: "rgb(25, 26, 31)",
                            Surface_200: "rgb(32, 34, 39)",
                            Surface_300: "rgb(39, 41, 48)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(18, 18, 21, 0.92)",
                            OverMedia_100: "rgba(25, 26, 31, 0.92)",
                            OverMedia_200: "rgba(32, 34, 39, 0.92)",
                            OverMedia_300: "rgba(39, 41, 48, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(208, 217, 251, 0.04)",
                            Shift_200: "rgba(208, 217, 251, 0.08)",
                            Shift_300: "rgba(208, 217, 251, 0.12)",
                            Shift_400: "rgba(208, 217, 251, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(247, 247, 248)",
                            Default: "rgb(213, 215, 221)",
                            Muted: "rgb(188, 190, 200)",
                            Link: "rgb(82, 139, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(208, 217, 251, 0.16)",
                            Default: "rgba(208, 217, 251, 0.12)",
                            Muted: "rgba(208, 217, 251, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(247, 247, 248)",
                            Neutral: "rgb(188, 190, 200)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(208, 217, 251, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.75)",
                            Backdrop: "rgba(10, 10, 14, 0.75)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(18, 18, 21)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(255, 255, 255)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(208, 217, 251, 0.08)",
                            Press: "rgba(208, 217, 251, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.4)",
                            Foreground: "rgb(235, 241, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgb(213, 215, 221)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(240, 68, 51)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    LightMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(255, 255, 255)",
                            Surface_100: "rgb(247, 247, 248)",
                            Surface_200: "rgb(255, 255, 255)",
                            Surface_300: "rgb(247, 247, 248)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.92)",
                            OverMedia_100: "rgba(247, 247, 248, 0.92)",
                            OverMedia_200: "rgba(255, 255, 255, 0.92)",
                            OverMedia_300: "rgba(247, 247, 248, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(27, 37, 75, 0.04)",
                            Shift_200: "rgba(27, 37, 75, 0.08)",
                            Shift_300: "rgba(27, 37, 75, 0.12)",
                            Shift_400: "rgba(27, 37, 75, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(32, 34, 39)",
                            Default: "rgb(73, 77, 90)",
                            Muted: "rgb(106, 111, 129)",
                            Link: "rgb(20, 70, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(27, 37, 75, 0.16)",
                            Default: "rgba(27, 37, 75, 0.12)",
                            Muted: "rgba(27, 37, 75, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(32, 34, 39)",
                            Neutral: "rgb(73, 77, 90)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(27, 37, 75, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.5)",
                            Backdrop: "rgba(10, 10, 14, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(27, 37, 75, 0.04)"
                        },
                        Selection: {
                            Start: "rgb(51, 95, 255)",
                            End: "rgb(51, 95, 255)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(27, 37, 75, 0.08)",
                            Press: "rgba(27, 37, 75, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.3)",
                            Foreground: "rgb(0, 20, 92)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgb(73, 77, 90)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(217, 28, 21)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Inverse: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(255, 255, 255)",
                            Surface_100: "rgb(247, 247, 248)",
                            Surface_200: "rgb(255, 255, 255)",
                            Surface_300: "rgb(247, 247, 248)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.92)",
                            OverMedia_100: "rgba(247, 247, 248, 0.92)",
                            OverMedia_200: "rgba(255, 255, 255, 0.92)",
                            OverMedia_300: "rgba(247, 247, 248, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(27, 37, 75, 0.04)",
                            Shift_200: "rgba(27, 37, 75, 0.08)",
                            Shift_300: "rgba(27, 37, 75, 0.12)",
                            Shift_400: "rgba(27, 37, 75, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(32, 34, 39)",
                            Default: "rgb(73, 77, 90)",
                            Muted: "rgb(106, 111, 129)",
                            Link: "rgb(20, 70, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(27, 37, 75, 0.16)",
                            Default: "rgba(27, 37, 75, 0.12)",
                            Muted: "rgba(27, 37, 75, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(32, 34, 39)",
                            Neutral: "rgb(73, 77, 90)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(27, 37, 75, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.5)",
                            Backdrop: "rgba(10, 10, 14, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(27, 37, 75, 0.04)"
                        },
                        Selection: {
                            Start: "rgb(51, 95, 255)",
                            End: "rgb(51, 95, 255)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(27, 37, 75, 0.08)",
                            Press: "rgba(27, 37, 75, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.3)",
                            Foreground: "rgb(0, 20, 92)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgb(73, 77, 90)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(217, 28, 21)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Size: {
                        Size_0: 0,
                        Size_50: 2,
                        Size_100: 4,
                        Size_150: 6,
                        Size_200: 8,
                        Size_250: 10,
                        Size_300: 12,
                        Size_350: 14,
                        Size_400: 16,
                        Size_500: 20,
                        Size_600: 24,
                        Size_700: 28,
                        Size_800: 32,
                        Size_900: 36,
                        Size_1000: 40,
                        Size_1100: 44,
                        Size_1200: 48,
                        Size_1300: 52,
                        Size_1400: 56,
                        Size_1500: 60,
                        Size_1600: 64,
                        Size_1700: 68,
                        Size_1800: 72,
                        Size_1900: 76,
                        Size_2000: 80,
                        Size_2100: 84,
                        Size_2200: 88,
                        Size_2300: 92,
                        Size_2400: 96,
                        Size_2500: 100,
                        Size_2600: 104,
                        Size_2700: 108,
                        Size_2800: 112,
                        Size_2900: 116,
                        Size_3000: 120
                    },
                    Padding: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Margin: {
                        None: 0,
                        Small: 20,
                        Medium: 24,
                        Large: 48
                    },
                    Gap: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Gutter: {
                        None: 0,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Radius: {
                        None: 0,
                        XSmall: 2,
                        Small: 4,
                        Medium: 8,
                        Large: 16,
                        Circle: 9999
                    },
                    Stroke: {
                        None: 0,
                        Thin: .5,
                        Standard: 1,
                        Thick: 1.5,
                        Thicker: 3
                    },
                    InputSize: {
                        XSmall: 24,
                        Small: 32,
                        Medium: 40,
                        Large: 48
                    },
                    IconSize: {
                        XSmall: 12,
                        Small: 16,
                        Medium: 20,
                        Large: 24,
                        XLarge: 28
                    },
                    ToggleSize: {
                        XSmall: 16,
                        Small: 20,
                        Medium: 24,
                        Large: 28
                    },
                    LineHeight: {
                        LineHeight_100: 1,
                        LineHeight_120: 1.2,
                        LineHeight_130: 1.3,
                        LineHeight_140: 1.4
                    },
                    LetterSpacing: {
                        Tight: -.01,
                        Default: 0,
                        Loose: .01
                    },
                    FontSize: {
                        FontSize_200: 8,
                        FontSize_250: 10,
                        FontSize_300: 12,
                        FontSize_350: 14,
                        FontSize_400: 16,
                        FontSize_500: 20,
                        FontSize_600: 24,
                        FontSize_700: 28,
                        FontSize_800: 32,
                        FontSize_900: 36,
                        FontSize_1000: 40,
                        FontSize_1100: 44,
                        FontSize_1200: 48,
                        FontSize_1300: 52,
                        FontSize_1400: 56,
                        FontSize_1500: 60,
                        FontSize_1600: 64,
                        FontSize_1700: 68,
                        FontSize_1800: 72,
                        FontSize_1900: 76,
                        FontSize_2000: 80,
                        FontSize_2100: 84,
                        FontSize_2200: 88,
                        FontSize_2300: 92,
                        FontSize_2400: 96,
                        FontSize_2500: 100,
                        FontSize_2600: 104,
                        FontSize_2700: 108,
                        FontSize_2800: 112,
                        FontSize_2900: 116,
                        FontSize_3000: 120
                    },
                    FontWeight: {
                        FontWeight_300: "300",
                        FontWeight_400: "400",
                        FontWeight_500: "500",
                        FontWeight_600: "600",
                        FontWeight_700: "700",
                        FontWeight_800: "800"
                    },
                    Typography: {
                        DisplayLarge: {
                            Font: '700 80/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 80,
                            LineHeight: 1.2
                        },
                        DisplayMedium: {
                            Font: '700 56/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 56,
                            LineHeight: 1.2
                        },
                        DisplaySmall: {
                            Font: '700 40/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 40,
                            LineHeight: 1.2
                        },
                        HeadingLarge: {
                            Font: '700 28/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 28,
                            LineHeight: 1.2
                        },
                        HeadingMedium: {
                            Font: '700 24/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 24,
                            LineHeight: 1.2
                        },
                        HeadingSmall: {
                            Font: '700 20/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 20,
                            LineHeight: 1.2
                        },
                        TitleLarge: {
                            Font: '700 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        TitleMedium: {
                            Font: '700 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        TitleSmall: {
                            Font: '700 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        LabelLarge: {
                            Font: '600 16/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 16,
                            LineHeight: 1
                        },
                        LabelMedium: {
                            Font: '600 14/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1
                        },
                        LabelSmall: {
                            Font: '600 12/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1
                        },
                        BodyLarge: {
                            Font: '400 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        BodyMedium: {
                            Font: '400 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        BodySmall: {
                            Font: '400 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionLarge: {
                            Font: '600 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        CaptionMedium: {
                            Font: '600 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionSmall: {
                            Font: '600 10/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 10,
                            LineHeight: 1.4
                        }
                    },
                    Time: {
                        Time_50: .05,
                        Time_100: .1,
                        Time_200: .2,
                        Time_300: .3,
                        Time_400: .4,
                        Time_500: .5,
                        Time_600: .6,
                        Time_700: .7,
                        Time_800: .8,
                        Time_900: .9,
                        Time_1000: 1
                    },
                    Ease: {
                        StandardIn: {
                            Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                            Raw: [.8, 0, .4, 1]
                        },
                        StandardOut: {
                            Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                            Raw: [.2, 0, 0, 1]
                        },
                        ExpressiveIn: {
                            Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                            Raw: [.25, 0, .5, -1]
                        },
                        ExpressiveOut: {
                            Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                            Raw: [.25, 1.5, .5, 1]
                        },
                        Linear: {
                            Bezier: "cubic-bezier(0, 0, 1, 1)",
                            Raw: [0, 0, 1, 1]
                        }
                    }
                }
            },
            896: function(r, e) {
                "use strict";
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), e.FoundationLight = void 0, e.FoundationLight = {
                    Color: {
                        Extended: {
                            Black: {
                                Black_0: "rgba(0, 0, 0, 0)",
                                Black_03: "rgba(0, 0, 0, 0.03)",
                                Black_05: "rgba(0, 0, 0, 0.05)",
                                Black_10: "rgba(0, 0, 0, 0.1)",
                                Black_15: "rgba(0, 0, 0, 0.15)",
                                Black_20: "rgba(0, 0, 0, 0.2)",
                                Black_30: "rgba(0, 0, 0, 0.3)",
                                Black_40: "rgba(0, 0, 0, 0.4)",
                                Black_50: "rgba(0, 0, 0, 0.5)",
                                Black_60: "rgba(0, 0, 0, 0.6)",
                                Black_70: "rgba(0, 0, 0, 0.7)",
                                Black_80: "rgba(0, 0, 0, 0.8)",
                                Black_85: "rgba(0, 0, 0, 0.85)",
                                Black_90: "rgba(0, 0, 0, 0.9)",
                                Black_95: "rgba(0, 0, 0, 0.95)",
                                Black_97: "rgba(0, 0, 0, 0.97)",
                                Black_100: "rgb(0, 0, 0)"
                            },
                            White: {
                                White_0: "rgba(255, 255, 255, 0)",
                                White_03: "rgba(255, 255, 255, 0.03)",
                                White_05: "rgba(255, 255, 255, 0.05)",
                                White_10: "rgba(255, 255, 255, 0.1)",
                                White_15: "rgba(255, 255, 255, 0.15)",
                                White_20: "rgba(255, 255, 255, 0.2)",
                                White_30: "rgba(255, 255, 255, 0.3)",
                                White_40: "rgba(255, 255, 255, 0.4)",
                                White_50: "rgba(255, 255, 255, 0.5)",
                                White_60: "rgba(255, 255, 255, 0.6)",
                                White_70: "rgba(255, 255, 255, 0.7)",
                                White_80: "rgba(255, 255, 255, 0.8)",
                                White_85: "rgba(255, 255, 255, 0.85)",
                                White_90: "rgba(255, 255, 255, 0.9)",
                                White_95: "rgba(255, 255, 255, 0.95)",
                                White_97: "rgba(255, 255, 255, 0.97)",
                                White_100: "rgb(255, 255, 255)"
                            },
                            Red: {
                                Red_100: "rgb(255, 234, 233)",
                                Red_200: "rgb(255, 223, 222)",
                                Red_300: "rgb(247, 205, 203)",
                                Red_400: "rgb(243, 178, 174)",
                                Red_500: "rgb(238, 151, 145)",
                                Red_600: "rgb(235, 121, 115)",
                                Red_700: "rgb(231, 87, 80)",
                                Red_800: "rgb(223, 40, 31)",
                                Red_900: "rgb(197, 18, 10)",
                                Red_1000: "rgb(164, 17, 9)",
                                Red_1100: "rgb(131, 15, 7)",
                                Red_1200: "rgb(100, 12, 5)",
                                Red_1300: "rgb(71, 8, 4)",
                                Red_1400: "rgb(40, 6, 3)"
                            },
                            Orange: {
                                Orange_100: "rgb(253, 232, 216)",
                                Orange_200: "rgb(252, 222, 199)",
                                Orange_300: "rgb(251, 206, 174)",
                                Orange_400: "rgb(251, 178, 134)",
                                Orange_500: "rgb(250, 148, 90)",
                                Orange_600: "rgb(245, 118, 48)",
                                Orange_700: "rgb(220, 100, 35)",
                                Orange_800: "rgb(192, 80, 20)",
                                Orange_900: "rgb(169, 67, 11)",
                                Orange_1000: "rgb(144, 51, 0)",
                                Orange_1100: "rgb(115, 40, 0)",
                                Orange_1200: "rgb(87, 30, 0)",
                                Orange_1300: "rgb(60, 21, 0)",
                                Orange_1400: "rgb(33, 13, 1)"
                            },
                            Yellow: {
                                Yellow_100: "rgb(253, 236, 193)",
                                Yellow_200: "rgb(250, 228, 170)",
                                Yellow_300: "rgb(247, 210, 115)",
                                Yellow_400: "rgb(242, 186, 42)",
                                Yellow_500: "rgb(219, 166, 31)",
                                Yellow_600: "rgb(196, 147, 21)",
                                Yellow_700: "rgb(174, 128, 11)",
                                Yellow_800: "rgb(151, 108, 0)",
                                Yellow_900: "rgb(129, 93, 0)",
                                Yellow_1000: "rgb(107, 76, 0)",
                                Yellow_1100: "rgb(83, 61, 2)",
                                Yellow_1200: "rgb(63, 45, 1)",
                                Yellow_1300: "rgb(44, 31, 0)",
                                Yellow_1400: "rgb(24, 17, 0)"
                            },
                            Green: {
                                Green_100: "rgb(208, 251, 227)",
                                Green_200: "rgb(176, 246, 208)",
                                Green_300: "rgb(142, 233, 182)",
                                Green_400: "rgb(101, 215, 157)",
                                Green_500: "rgb(57, 197, 130)",
                                Green_600: "rgb(29, 177, 106)",
                                Green_700: "rgb(12, 155, 90)",
                                Green_800: "rgb(1, 133, 75)",
                                Green_900: "rgb(2, 114, 64)",
                                Green_1000: "rgb(1, 95, 53)",
                                Green_1100: "rgb(0, 74, 41)",
                                Green_1200: "rgb(1, 56, 31)",
                                Green_1300: "rgb(10, 38, 18)",
                                Green_1400: "rgb(0, 22, 12)"
                            },
                            Turquoise: {
                                Turquoise_100: "rgb(200, 246, 255)",
                                Turquoise_200: "rgb(163, 239, 254)",
                                Turquoise_300: "rgb(126, 229, 248)",
                                Turquoise_400: "rgb(92, 210, 232)",
                                Turquoise_500: "rgb(57, 189, 216)",
                                Turquoise_600: "rgb(22, 169, 199)",
                                Turquoise_700: "rgb(4, 148, 178)",
                                Turquoise_800: "rgb(18, 125, 152)",
                                Turquoise_900: "rgb(5, 108, 130)",
                                Turquoise_1000: "rgb(5, 90, 106)",
                                Turquoise_1100: "rgb(4, 71, 84)",
                                Turquoise_1200: "rgb(2, 53, 63)",
                                Turquoise_1300: "rgb(2, 37, 44)",
                                Turquoise_1400: "rgb(2, 20, 24)"
                            },
                            Blue: {
                                Blue_100: "rgb(235, 241, 255)",
                                Blue_200: "rgb(204, 221, 255)",
                                Blue_300: "rgb(173, 201, 255)",
                                Blue_400: "rgb(143, 180, 255)",
                                Blue_500: "rgb(112, 160, 255)",
                                Blue_600: "rgb(82, 139, 255)",
                                Blue_700: "rgb(51, 95, 255)",
                                Blue_800: "rgb(20, 70, 255)",
                                Blue_900: "rgb(0, 53, 245)",
                                Blue_1000: "rgb(0, 45, 214)",
                                Blue_1100: "rgb(0, 39, 184)",
                                Blue_1200: "rgb(0, 34, 153)",
                                Blue_1300: "rgb(0, 27, 122)",
                                Blue_1400: "rgb(0, 20, 92)"
                            },
                            Purple: {
                                Purple_100: "rgb(241, 231, 255)",
                                Purple_200: "rgb(233, 222, 251)",
                                Purple_300: "rgb(226, 206, 253)",
                                Purple_400: "rgb(212, 181, 252)",
                                Purple_500: "rgb(197, 156, 249)",
                                Purple_600: "rgb(182, 130, 247)",
                                Purple_700: "rgb(167, 102, 245)",
                                Purple_800: "rgb(147, 72, 240)",
                                Purple_900: "rgb(130, 46, 231)",
                                Purple_1000: "rgb(108, 33, 198)",
                                Purple_1100: "rgb(86, 20, 165)",
                                Purple_1200: "rgb(65, 8, 134)",
                                Purple_1300: "rgb(45, 4, 96)",
                                Purple_1400: "rgb(28, 2, 59)"
                            },
                            Magenta: {
                                Magenta_100: "rgb(253, 232, 249)",
                                Magenta_200: "rgb(253, 221, 253)",
                                Magenta_300: "rgb(245, 200, 252)",
                                Magenta_400: "rgb(239, 170, 250)",
                                Magenta_500: "rgb(232, 139, 248)",
                                Magenta_600: "rgb(223, 106, 247)",
                                Magenta_700: "rgb(213, 64, 245)",
                                Magenta_800: "rgb(192, 10, 232)",
                                Magenta_900: "rgb(165, 14, 200)",
                                Magenta_1000: "rgb(138, 12, 167)",
                                Magenta_1100: "rgb(110, 7, 133)",
                                Magenta_1200: "rgb(84, 4, 103)",
                                Magenta_1300: "rgb(60, 2, 74)",
                                Magenta_1400: "rgb(35, 4, 42)"
                            },
                            Pink: {
                                Pink_100: "rgb(255, 230, 242)",
                                Pink_200: "rgb(254, 220, 236)",
                                Pink_300: "rgb(250, 202, 224)",
                                Pink_400: "rgb(247, 173, 207)",
                                Pink_500: "rgb(243, 143, 184)",
                                Pink_600: "rgb(238, 114, 161)",
                                Pink_700: "rgb(231, 78, 144)",
                                Pink_800: "rgb(205, 55, 123)",
                                Pink_900: "rgb(180, 43, 106)",
                                Pink_1000: "rgb(153, 29, 88)",
                                Pink_1100: "rgb(99, 3, 53)",
                                Pink_1200: "rgb(99, 3, 53)",
                                Pink_1300: "rgb(70, 4, 36)",
                                Pink_1400: "rgb(43, 2, 21)"
                            },
                            Gray: {
                                Gray_100: "rgb(247, 247, 248)",
                                Gray_200: "rgb(238, 239, 241)",
                                Gray_300: "rgb(230, 231, 234)",
                                Gray_400: "rgb(213, 215, 221)",
                                Gray_500: "rgb(188, 190, 200)",
                                Gray_600: "rgb(106, 111, 129)",
                                Gray_700: "rgb(73, 77, 90)",
                                Gray_800: "rgb(53, 55, 65)",
                                Gray_900: "rgb(39, 41, 48)",
                                Gray_1000: "rgb(32, 34, 39)",
                                Gray_1100: "rgb(25, 26, 31)",
                                Gray_1200: "rgb(18, 18, 21)"
                            }
                        },
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(255, 255, 255)",
                            Surface_100: "rgb(247, 247, 248)",
                            Surface_200: "rgb(255, 255, 255)",
                            Surface_300: "rgb(247, 247, 248)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.92)",
                            OverMedia_100: "rgba(247, 247, 248, 0.92)",
                            OverMedia_200: "rgba(255, 255, 255, 0.92)",
                            OverMedia_300: "rgba(247, 247, 248, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(27, 37, 75, 0.04)",
                            Shift_200: "rgba(27, 37, 75, 0.08)",
                            Shift_300: "rgba(27, 37, 75, 0.12)",
                            Shift_400: "rgba(27, 37, 75, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(32, 34, 39)",
                            Default: "rgb(73, 77, 90)",
                            Muted: "rgb(106, 111, 129)",
                            Link: "rgb(20, 70, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(27, 37, 75, 0.16)",
                            Default: "rgba(27, 37, 75, 0.12)",
                            Muted: "rgba(27, 37, 75, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(32, 34, 39)",
                            Neutral: "rgb(73, 77, 90)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(27, 37, 75, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.5)",
                            Backdrop: "rgba(10, 10, 14, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(27, 37, 75, 0.04)"
                        },
                        Selection: {
                            Start: "rgb(51, 95, 255)",
                            End: "rgb(51, 95, 255)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(27, 37, 75, 0.08)",
                            Press: "rgba(27, 37, 75, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.3)",
                            Foreground: "rgb(0, 20, 92)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgb(73, 77, 90)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(217, 28, 21)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Config: {
                        Theme: {
                            Name: "Foundation",
                            IsFoundation: "true",
                            IsUIBlox: "false"
                        },
                        ColorMode: {
                            Name: "Light",
                            IsDark: "false",
                            IsLight: "true"
                        },
                        UI: {
                            Interval: 4,
                            Scale: 1,
                            StrokeBase: 1
                        },
                        Text: {
                            Interval: 4,
                            Scale: 1,
                            Font: '"Builder Sans"',
                            NominalScale: 1,
                            InverseScale: 1
                        }
                    },
                    DarkMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(18, 18, 21)",
                            Surface_100: "rgb(25, 26, 31)",
                            Surface_200: "rgb(32, 34, 39)",
                            Surface_300: "rgb(39, 41, 48)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(18, 18, 21, 0.92)",
                            OverMedia_100: "rgba(25, 26, 31, 0.92)",
                            OverMedia_200: "rgba(32, 34, 39, 0.92)",
                            OverMedia_300: "rgba(39, 41, 48, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(208, 217, 251, 0.04)",
                            Shift_200: "rgba(208, 217, 251, 0.08)",
                            Shift_300: "rgba(208, 217, 251, 0.12)",
                            Shift_400: "rgba(208, 217, 251, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(247, 247, 248)",
                            Default: "rgb(213, 215, 221)",
                            Muted: "rgb(188, 190, 200)",
                            Link: "rgb(82, 139, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(208, 217, 251, 0.16)",
                            Default: "rgba(208, 217, 251, 0.12)",
                            Muted: "rgba(208, 217, 251, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(247, 247, 248)",
                            Neutral: "rgb(188, 190, 200)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(208, 217, 251, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.75)",
                            Backdrop: "rgba(10, 10, 14, 0.75)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(18, 18, 21)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(255, 255, 255)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(208, 217, 251, 0.08)",
                            Press: "rgba(208, 217, 251, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.4)",
                            Foreground: "rgb(235, 241, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgb(213, 215, 221)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(240, 68, 51)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    LightMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(255, 255, 255)",
                            Surface_100: "rgb(247, 247, 248)",
                            Surface_200: "rgb(255, 255, 255)",
                            Surface_300: "rgb(247, 247, 248)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.92)",
                            OverMedia_100: "rgba(247, 247, 248, 0.92)",
                            OverMedia_200: "rgba(255, 255, 255, 0.92)",
                            OverMedia_300: "rgba(247, 247, 248, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(27, 37, 75, 0.04)",
                            Shift_200: "rgba(27, 37, 75, 0.08)",
                            Shift_300: "rgba(27, 37, 75, 0.12)",
                            Shift_400: "rgba(27, 37, 75, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(32, 34, 39)",
                            Default: "rgb(73, 77, 90)",
                            Muted: "rgb(106, 111, 129)",
                            Link: "rgb(20, 70, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(27, 37, 75, 0.16)",
                            Default: "rgba(27, 37, 75, 0.12)",
                            Muted: "rgba(27, 37, 75, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(32, 34, 39)",
                            Neutral: "rgb(73, 77, 90)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(27, 37, 75, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.5)",
                            Backdrop: "rgba(10, 10, 14, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(27, 37, 75, 0.04)"
                        },
                        Selection: {
                            Start: "rgb(51, 95, 255)",
                            End: "rgb(51, 95, 255)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(27, 37, 75, 0.08)",
                            Press: "rgba(27, 37, 75, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.3)",
                            Foreground: "rgb(0, 20, 92)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(32, 34, 39)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgb(73, 77, 90)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(27, 37, 75, 0.12)",
                            Foreground: "rgb(217, 28, 21)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Inverse: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(18, 18, 21)",
                            Surface_100: "rgb(25, 26, 31)",
                            Surface_200: "rgb(32, 34, 39)",
                            Surface_300: "rgb(39, 41, 48)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(18, 18, 21, 0.92)",
                            OverMedia_100: "rgba(25, 26, 31, 0.92)",
                            OverMedia_200: "rgba(32, 34, 39, 0.92)",
                            OverMedia_300: "rgba(39, 41, 48, 0.92)"
                        },
                        Shift: {
                            Shift_100: "rgba(208, 217, 251, 0.04)",
                            Shift_200: "rgba(208, 217, 251, 0.08)",
                            Shift_300: "rgba(208, 217, 251, 0.12)",
                            Shift_400: "rgba(208, 217, 251, 0.16)"
                        },
                        Content: {
                            Emphasis: "rgb(247, 247, 248)",
                            Default: "rgb(213, 215, 221)",
                            Muted: "rgb(188, 190, 200)",
                            Link: "rgb(82, 139, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(208, 217, 251, 0.16)",
                            Default: "rgba(208, 217, 251, 0.12)",
                            Muted: "rgba(208, 217, 251, 0.08)"
                        },
                        System: {
                            Contrast: "rgb(247, 247, 248)",
                            Neutral: "rgb(188, 190, 200)",
                            Emphasis: "rgb(51, 95, 255)",
                            Success: "rgb(57, 197, 130)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(223, 40, 31)"
                        },
                        Common: {
                            Shimmer: "rgba(208, 217, 251, 0.12)",
                            Scrim: "rgba(10, 10, 14, 0.75)",
                            Backdrop: "rgba(10, 10, 14, 0.75)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(18, 18, 21)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(255, 255, 255)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(208, 217, 251, 0.08)",
                            Press: "rgba(208, 217, 251, 0.12)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(51, 95, 255)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgba(51, 95, 255, 0.4)",
                            Foreground: "rgb(235, 241, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(247, 247, 248)",
                            Foreground: "rgb(32, 34, 39)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgb(213, 215, 221)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 247, 248)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(208, 217, 251, 0.12)",
                            Foreground: "rgb(240, 68, 51)",
                            Border: "rgba(0, 0, 0, 0)"
                        }
                    },
                    Size: {
                        Size_0: 0,
                        Size_50: 2,
                        Size_100: 4,
                        Size_150: 6,
                        Size_200: 8,
                        Size_250: 10,
                        Size_300: 12,
                        Size_350: 14,
                        Size_400: 16,
                        Size_500: 20,
                        Size_600: 24,
                        Size_700: 28,
                        Size_800: 32,
                        Size_900: 36,
                        Size_1000: 40,
                        Size_1100: 44,
                        Size_1200: 48,
                        Size_1300: 52,
                        Size_1400: 56,
                        Size_1500: 60,
                        Size_1600: 64,
                        Size_1700: 68,
                        Size_1800: 72,
                        Size_1900: 76,
                        Size_2000: 80,
                        Size_2100: 84,
                        Size_2200: 88,
                        Size_2300: 92,
                        Size_2400: 96,
                        Size_2500: 100,
                        Size_2600: 104,
                        Size_2700: 108,
                        Size_2800: 112,
                        Size_2900: 116,
                        Size_3000: 120
                    },
                    Padding: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Margin: {
                        None: 0,
                        Small: 20,
                        Medium: 24,
                        Large: 48
                    },
                    Gap: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Gutter: {
                        None: 0,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Radius: {
                        None: 0,
                        XSmall: 2,
                        Small: 4,
                        Medium: 8,
                        Large: 16,
                        Circle: 9999
                    },
                    Stroke: {
                        None: 0,
                        Thin: .5,
                        Standard: 1,
                        Thick: 1.5,
                        Thicker: 3
                    },
                    InputSize: {
                        XSmall: 24,
                        Small: 32,
                        Medium: 40,
                        Large: 48
                    },
                    IconSize: {
                        XSmall: 12,
                        Small: 16,
                        Medium: 20,
                        Large: 24,
                        XLarge: 28
                    },
                    ToggleSize: {
                        XSmall: 16,
                        Small: 20,
                        Medium: 24,
                        Large: 28
                    },
                    LineHeight: {
                        LineHeight_100: 1,
                        LineHeight_120: 1.2,
                        LineHeight_130: 1.3,
                        LineHeight_140: 1.4
                    },
                    LetterSpacing: {
                        Tight: -.01,
                        Default: 0,
                        Loose: .01
                    },
                    FontSize: {
                        FontSize_200: 8,
                        FontSize_250: 10,
                        FontSize_300: 12,
                        FontSize_350: 14,
                        FontSize_400: 16,
                        FontSize_500: 20,
                        FontSize_600: 24,
                        FontSize_700: 28,
                        FontSize_800: 32,
                        FontSize_900: 36,
                        FontSize_1000: 40,
                        FontSize_1100: 44,
                        FontSize_1200: 48,
                        FontSize_1300: 52,
                        FontSize_1400: 56,
                        FontSize_1500: 60,
                        FontSize_1600: 64,
                        FontSize_1700: 68,
                        FontSize_1800: 72,
                        FontSize_1900: 76,
                        FontSize_2000: 80,
                        FontSize_2100: 84,
                        FontSize_2200: 88,
                        FontSize_2300: 92,
                        FontSize_2400: 96,
                        FontSize_2500: 100,
                        FontSize_2600: 104,
                        FontSize_2700: 108,
                        FontSize_2800: 112,
                        FontSize_2900: 116,
                        FontSize_3000: 120
                    },
                    FontWeight: {
                        FontWeight_300: "300",
                        FontWeight_400: "400",
                        FontWeight_500: "500",
                        FontWeight_600: "600",
                        FontWeight_700: "700",
                        FontWeight_800: "800"
                    },
                    Typography: {
                        DisplayLarge: {
                            Font: '700 80/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 80,
                            LineHeight: 1.2
                        },
                        DisplayMedium: {
                            Font: '700 56/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 56,
                            LineHeight: 1.2
                        },
                        DisplaySmall: {
                            Font: '700 40/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 40,
                            LineHeight: 1.2
                        },
                        HeadingLarge: {
                            Font: '700 28/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 28,
                            LineHeight: 1.2
                        },
                        HeadingMedium: {
                            Font: '700 24/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 24,
                            LineHeight: 1.2
                        },
                        HeadingSmall: {
                            Font: '700 20/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 20,
                            LineHeight: 1.2
                        },
                        TitleLarge: {
                            Font: '700 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        TitleMedium: {
                            Font: '700 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        TitleSmall: {
                            Font: '700 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        LabelLarge: {
                            Font: '600 16/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 16,
                            LineHeight: 1
                        },
                        LabelMedium: {
                            Font: '600 14/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1
                        },
                        LabelSmall: {
                            Font: '600 12/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1
                        },
                        BodyLarge: {
                            Font: '400 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        BodyMedium: {
                            Font: '400 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        BodySmall: {
                            Font: '400 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionLarge: {
                            Font: '600 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        CaptionMedium: {
                            Font: '600 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionSmall: {
                            Font: '600 10/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 10,
                            LineHeight: 1.4
                        }
                    },
                    Time: {
                        Time_50: .05,
                        Time_100: .1,
                        Time_200: .2,
                        Time_300: .3,
                        Time_400: .4,
                        Time_500: .5,
                        Time_600: .6,
                        Time_700: .7,
                        Time_800: .8,
                        Time_900: .9,
                        Time_1000: 1
                    },
                    Ease: {
                        StandardIn: {
                            Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                            Raw: [.8, 0, .4, 1]
                        },
                        StandardOut: {
                            Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                            Raw: [.2, 0, 0, 1]
                        },
                        ExpressiveIn: {
                            Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                            Raw: [.25, 0, .5, -1]
                        },
                        ExpressiveOut: {
                            Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                            Raw: [.25, 1.5, .5, 1]
                        },
                        Linear: {
                            Bezier: "cubic-bezier(0, 0, 1, 1)",
                            Raw: [0, 0, 1, 1]
                        }
                    }
                }
            },
            32: function(r, e) {
                "use strict";
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), e.UIBloxDark = void 0, e.UIBloxDark = {
                    Color: {
                        Extended: {
                            Black: {
                                Black_0: "rgba(0, 0, 0, 0)",
                                Black_03: "rgba(0, 0, 0, 0.03)",
                                Black_05: "rgba(0, 0, 0, 0.05)",
                                Black_10: "rgba(0, 0, 0, 0.1)",
                                Black_15: "rgba(0, 0, 0, 0.15)",
                                Black_20: "rgba(0, 0, 0, 0.2)",
                                Black_30: "rgba(0, 0, 0, 0.3)",
                                Black_40: "rgba(0, 0, 0, 0.4)",
                                Black_50: "rgba(0, 0, 0, 0.5)",
                                Black_60: "rgba(0, 0, 0, 0.6)",
                                Black_70: "rgba(0, 0, 0, 0.7)",
                                Black_80: "rgba(0, 0, 0, 0.8)",
                                Black_85: "rgba(0, 0, 0, 0.85)",
                                Black_90: "rgba(0, 0, 0, 0.9)",
                                Black_95: "rgba(0, 0, 0, 0.95)",
                                Black_97: "rgba(0, 0, 0, 0.97)",
                                Black_100: "rgb(0, 0, 0)"
                            },
                            White: {
                                White_0: "rgba(255, 255, 255, 0)",
                                White_03: "rgba(255, 255, 255, 0.03)",
                                White_05: "rgba(255, 255, 255, 0.05)",
                                White_10: "rgba(255, 255, 255, 0.1)",
                                White_15: "rgba(255, 255, 255, 0.15)",
                                White_20: "rgba(255, 255, 255, 0.2)",
                                White_30: "rgba(255, 255, 255, 0.3)",
                                White_40: "rgba(255, 255, 255, 0.4)",
                                White_50: "rgba(255, 255, 255, 0.5)",
                                White_60: "rgba(255, 255, 255, 0.6)",
                                White_70: "rgba(255, 255, 255, 0.7)",
                                White_80: "rgba(255, 255, 255, 0.8)",
                                White_85: "rgba(255, 255, 255, 0.85)",
                                White_90: "rgba(255, 255, 255, 0.9)",
                                White_95: "rgba(255, 255, 255, 0.95)",
                                White_97: "rgba(255, 255, 255, 0.97)",
                                White_100: "rgb(255, 255, 255)"
                            },
                            Red: {
                                Red_100: "rgb(255, 234, 233)",
                                Red_200: "rgb(255, 223, 222)",
                                Red_300: "rgb(247, 205, 203)",
                                Red_400: "rgb(243, 178, 174)",
                                Red_500: "rgb(238, 151, 145)",
                                Red_600: "rgb(235, 121, 115)",
                                Red_700: "rgb(231, 87, 80)",
                                Red_800: "rgb(223, 40, 31)",
                                Red_900: "rgb(197, 18, 10)",
                                Red_1000: "rgb(164, 17, 9)",
                                Red_1100: "rgb(131, 15, 7)",
                                Red_1200: "rgb(100, 12, 5)",
                                Red_1300: "rgb(71, 8, 4)",
                                Red_1400: "rgb(40, 6, 3)"
                            },
                            Orange: {
                                Orange_100: "rgb(253, 232, 216)",
                                Orange_200: "rgb(252, 222, 199)",
                                Orange_300: "rgb(251, 206, 174)",
                                Orange_400: "rgb(251, 178, 134)",
                                Orange_500: "rgb(250, 148, 90)",
                                Orange_600: "rgb(245, 118, 48)",
                                Orange_700: "rgb(220, 100, 35)",
                                Orange_800: "rgb(192, 80, 20)",
                                Orange_900: "rgb(169, 67, 11)",
                                Orange_1000: "rgb(144, 51, 0)",
                                Orange_1100: "rgb(115, 40, 0)",
                                Orange_1200: "rgb(87, 30, 0)",
                                Orange_1300: "rgb(60, 21, 0)",
                                Orange_1400: "rgb(33, 13, 1)"
                            },
                            Yellow: {
                                Yellow_100: "rgb(253, 236, 193)",
                                Yellow_200: "rgb(250, 228, 170)",
                                Yellow_300: "rgb(247, 210, 115)",
                                Yellow_400: "rgb(242, 186, 42)",
                                Yellow_500: "rgb(219, 166, 31)",
                                Yellow_600: "rgb(196, 147, 21)",
                                Yellow_700: "rgb(174, 128, 11)",
                                Yellow_800: "rgb(151, 108, 0)",
                                Yellow_900: "rgb(129, 93, 0)",
                                Yellow_1000: "rgb(107, 76, 0)",
                                Yellow_1100: "rgb(83, 61, 2)",
                                Yellow_1200: "rgb(63, 45, 1)",
                                Yellow_1300: "rgb(44, 31, 0)",
                                Yellow_1400: "rgb(24, 17, 0)"
                            },
                            Green: {
                                Green_100: "rgb(208, 251, 227)",
                                Green_200: "rgb(176, 246, 208)",
                                Green_300: "rgb(142, 233, 182)",
                                Green_400: "rgb(101, 215, 157)",
                                Green_500: "rgb(57, 197, 130)",
                                Green_600: "rgb(29, 177, 106)",
                                Green_700: "rgb(12, 155, 90)",
                                Green_800: "rgb(1, 133, 75)",
                                Green_900: "rgb(2, 114, 64)",
                                Green_1000: "rgb(1, 95, 53)",
                                Green_1100: "rgb(0, 74, 41)",
                                Green_1200: "rgb(1, 56, 31)",
                                Green_1300: "rgb(10, 38, 18)",
                                Green_1400: "rgb(0, 22, 12)"
                            },
                            Turquoise: {
                                Turquoise_100: "rgb(200, 246, 255)",
                                Turquoise_200: "rgb(163, 239, 254)",
                                Turquoise_300: "rgb(126, 229, 248)",
                                Turquoise_400: "rgb(92, 210, 232)",
                                Turquoise_500: "rgb(57, 189, 216)",
                                Turquoise_600: "rgb(22, 169, 199)",
                                Turquoise_700: "rgb(4, 148, 178)",
                                Turquoise_800: "rgb(18, 125, 152)",
                                Turquoise_900: "rgb(5, 108, 130)",
                                Turquoise_1000: "rgb(5, 90, 106)",
                                Turquoise_1100: "rgb(4, 71, 84)",
                                Turquoise_1200: "rgb(2, 53, 63)",
                                Turquoise_1300: "rgb(2, 37, 44)",
                                Turquoise_1400: "rgb(2, 20, 24)"
                            },
                            Blue: {
                                Blue_100: "rgb(235, 241, 255)",
                                Blue_200: "rgb(204, 221, 255)",
                                Blue_300: "rgb(173, 201, 255)",
                                Blue_400: "rgb(143, 180, 255)",
                                Blue_500: "rgb(112, 160, 255)",
                                Blue_600: "rgb(82, 139, 255)",
                                Blue_700: "rgb(51, 95, 255)",
                                Blue_800: "rgb(20, 70, 255)",
                                Blue_900: "rgb(0, 53, 245)",
                                Blue_1000: "rgb(0, 45, 214)",
                                Blue_1100: "rgb(0, 39, 184)",
                                Blue_1200: "rgb(0, 34, 153)",
                                Blue_1300: "rgb(0, 27, 122)",
                                Blue_1400: "rgb(0, 20, 92)"
                            },
                            Purple: {
                                Purple_100: "rgb(241, 231, 255)",
                                Purple_200: "rgb(233, 222, 251)",
                                Purple_300: "rgb(226, 206, 253)",
                                Purple_400: "rgb(212, 181, 252)",
                                Purple_500: "rgb(197, 156, 249)",
                                Purple_600: "rgb(182, 130, 247)",
                                Purple_700: "rgb(167, 102, 245)",
                                Purple_800: "rgb(147, 72, 240)",
                                Purple_900: "rgb(130, 46, 231)",
                                Purple_1000: "rgb(108, 33, 198)",
                                Purple_1100: "rgb(86, 20, 165)",
                                Purple_1200: "rgb(65, 8, 134)",
                                Purple_1300: "rgb(45, 4, 96)",
                                Purple_1400: "rgb(28, 2, 59)"
                            },
                            Magenta: {
                                Magenta_100: "rgb(253, 232, 249)",
                                Magenta_200: "rgb(253, 221, 253)",
                                Magenta_300: "rgb(245, 200, 252)",
                                Magenta_400: "rgb(239, 170, 250)",
                                Magenta_500: "rgb(232, 139, 248)",
                                Magenta_600: "rgb(223, 106, 247)",
                                Magenta_700: "rgb(213, 64, 245)",
                                Magenta_800: "rgb(192, 10, 232)",
                                Magenta_900: "rgb(165, 14, 200)",
                                Magenta_1000: "rgb(138, 12, 167)",
                                Magenta_1100: "rgb(110, 7, 133)",
                                Magenta_1200: "rgb(84, 4, 103)",
                                Magenta_1300: "rgb(60, 2, 74)",
                                Magenta_1400: "rgb(35, 4, 42)"
                            },
                            Pink: {
                                Pink_100: "rgb(255, 230, 242)",
                                Pink_200: "rgb(254, 220, 236)",
                                Pink_300: "rgb(250, 202, 224)",
                                Pink_400: "rgb(247, 173, 207)",
                                Pink_500: "rgb(243, 143, 184)",
                                Pink_600: "rgb(238, 114, 161)",
                                Pink_700: "rgb(231, 78, 144)",
                                Pink_800: "rgb(205, 55, 123)",
                                Pink_900: "rgb(180, 43, 106)",
                                Pink_1000: "rgb(153, 29, 88)",
                                Pink_1100: "rgb(99, 3, 53)",
                                Pink_1200: "rgb(99, 3, 53)",
                                Pink_1300: "rgb(70, 4, 36)",
                                Pink_1400: "rgb(43, 2, 21)"
                            },
                            Gray: {
                                Gray_100: "rgb(242, 244, 245)",
                                Gray_200: "rgb(232, 235, 236)",
                                Gray_300: "rgb(222, 225, 227)",
                                Gray_400: "rgb(199, 203, 206)",
                                Gray_500: "rgb(189, 190, 190)",
                                Gray_600: "rgb(145, 146, 147)",
                                Gray_700: "rgb(101, 102, 104)",
                                Gray_800: "rgb(96, 97, 98)",
                                Gray_900: "rgb(57, 59, 61)",
                                Gray_1000: "rgb(35, 37, 39)",
                                Gray_1100: "rgb(25, 27, 29)",
                                Gray_1200: "rgb(17, 18, 20)"
                            }
                        },
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(35, 37, 39)",
                            Surface_100: "rgb(25, 27, 29)",
                            Surface_200: "rgb(17, 18, 20)",
                            Surface_300: "rgb(57, 59, 61)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(0, 0, 0, 0.7)",
                            OverMedia_100: "rgba(17, 18, 20, 0.7)",
                            OverMedia_200: "rgba(25, 27, 29, 0.7)",
                            OverMedia_300: "rgba(57, 59, 61, 0.7)"
                        },
                        Shift: {
                            Shift_100: "rgba(17, 18, 20, 0.8)",
                            Shift_200: "rgb(101, 102, 104)",
                            Shift_300: "rgba(255, 255, 255, 0.2)",
                            Shift_400: "rgba(255, 255, 255, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(255, 255, 255)",
                            Default: "rgb(189, 190, 190)",
                            Muted: "rgba(255, 255, 255, 0.7)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(255, 255, 255, 0.2)",
                            Default: "rgba(255, 255, 255, 0.15)",
                            Muted: "rgba(255, 255, 255, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(255, 255, 255)",
                            Neutral: "rgb(189, 190, 190)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(57, 59, 61, 0.5)",
                            Scrim: "rgba(0, 0, 0, 0.5)",
                            Backdrop: "rgba(0, 0, 0, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(25, 27, 29)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(101, 102, 104)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(255, 255, 255, 0.1)",
                            Press: "rgba(0, 0, 0, 0.3)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(255, 255, 255, 0.2)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgb(255, 255, 255)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Config: {
                        Theme: {
                            Name: "UIBlox",
                            IsFoundation: "false",
                            IsUIBlox: "true"
                        },
                        ColorMode: {
                            Name: "Dark",
                            IsDark: "true",
                            IsLight: "false"
                        },
                        UI: {
                            Interval: 4,
                            Scale: 1,
                            StrokeBase: 1
                        },
                        Text: {
                            Interval: 4,
                            Scale: 1,
                            Font: '"Builder Sans"',
                            NominalScale: 1,
                            InverseScale: 1
                        }
                    },
                    DarkMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(35, 37, 39)",
                            Surface_100: "rgb(25, 27, 29)",
                            Surface_200: "rgb(17, 18, 20)",
                            Surface_300: "rgb(57, 59, 61)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(0, 0, 0, 0.7)",
                            OverMedia_100: "rgba(17, 18, 20, 0.7)",
                            OverMedia_200: "rgba(25, 27, 29, 0.7)",
                            OverMedia_300: "rgba(57, 59, 61, 0.7)"
                        },
                        Shift: {
                            Shift_100: "rgba(17, 18, 20, 0.8)",
                            Shift_200: "rgb(101, 102, 104)",
                            Shift_300: "rgba(255, 255, 255, 0.2)",
                            Shift_400: "rgba(255, 255, 255, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(255, 255, 255)",
                            Default: "rgb(189, 190, 190)",
                            Muted: "rgba(255, 255, 255, 0.7)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(255, 255, 255, 0.2)",
                            Default: "rgba(255, 255, 255, 0.15)",
                            Muted: "rgba(255, 255, 255, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(255, 255, 255)",
                            Neutral: "rgb(189, 190, 190)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(57, 59, 61, 0.5)",
                            Scrim: "rgba(0, 0, 0, 0.5)",
                            Backdrop: "rgba(0, 0, 0, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(25, 27, 29)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(101, 102, 104)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(255, 255, 255, 0.1)",
                            Press: "rgba(0, 0, 0, 0.3)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(255, 255, 255, 0.2)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgb(255, 255, 255)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    LightMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(242, 244, 245)",
                            Surface_100: "rgb(222, 225, 227)",
                            Surface_200: "rgb(199, 203, 206)",
                            Surface_300: "rgb(255, 255, 255)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.9)",
                            OverMedia_100: "rgba(222, 225, 227, 0.9)",
                            OverMedia_200: "rgba(255, 255, 255, 0.9)",
                            OverMedia_300: "rgba(222, 225, 227, 0.9)"
                        },
                        Shift: {
                            Shift_100: "rgba(0, 0, 0, 0.1)",
                            Shift_200: "rgb(189, 190, 190)",
                            Shift_300: "rgba(0, 0, 0, 0.2)",
                            Shift_400: "rgba(0, 0, 0, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(57, 59, 61)",
                            Default: "rgb(96, 97, 98)",
                            Muted: "rgba(0, 0, 0, 0.6)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(57, 59, 61, 0.2)",
                            Default: "rgba(57, 59, 61, 0.15)",
                            Muted: "rgba(57, 59, 61, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(57, 59, 61)",
                            Neutral: "rgb(96, 97, 98)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(0, 0, 0, 0.1)",
                            Scrim: "rgba(0, 0, 0, 0.3)",
                            Shadow: "rgba(0, 0, 0, 0.3)",
                            Backdrop: "rgba(0, 0, 0, 0.3)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(0, 0, 0, 0.1)"
                        },
                        Selection: {
                            Start: "rgb(189, 190, 190)",
                            End: "rgb(189, 190, 190)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(0, 0, 0, 0.1)",
                            Press: "rgba(0, 0, 0, 0.2)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(0, 0, 0, 0.2)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgb(96, 97, 98)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Inverse: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(242, 244, 245)",
                            Surface_100: "rgb(222, 225, 227)",
                            Surface_200: "rgb(199, 203, 206)",
                            Surface_300: "rgb(255, 255, 255)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.9)",
                            OverMedia_100: "rgba(222, 225, 227, 0.9)",
                            OverMedia_200: "rgba(255, 255, 255, 0.9)",
                            OverMedia_300: "rgba(222, 225, 227, 0.9)"
                        },
                        Shift: {
                            Shift_100: "rgba(0, 0, 0, 0.1)",
                            Shift_200: "rgb(189, 190, 190)",
                            Shift_300: "rgba(0, 0, 0, 0.2)",
                            Shift_400: "rgba(0, 0, 0, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(57, 59, 61)",
                            Default: "rgb(96, 97, 98)",
                            Muted: "rgba(0, 0, 0, 0.6)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(57, 59, 61, 0.2)",
                            Default: "rgba(57, 59, 61, 0.15)",
                            Muted: "rgba(57, 59, 61, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(57, 59, 61)",
                            Neutral: "rgb(96, 97, 98)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(0, 0, 0, 0.1)",
                            Scrim: "rgba(0, 0, 0, 0.3)",
                            Backdrop: "rgba(0, 0, 0, 0.3)",
                            Shadow: "rgba(0, 0, 0, 0.3)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(0, 0, 0, 0.1)"
                        },
                        Selection: {
                            Start: "rgb(189, 190, 190)",
                            End: "rgb(189, 190, 190)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(0, 0, 0, 0.1)",
                            Press: "rgba(0, 0, 0, 0.2)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(0, 0, 0, 0.2)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgb(96, 97, 98)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Size: {
                        Size_0: 0,
                        Size_50: 2,
                        Size_100: 4,
                        Size_150: 6,
                        Size_200: 8,
                        Size_250: 10,
                        Size_300: 12,
                        Size_350: 14,
                        Size_400: 16,
                        Size_500: 20,
                        Size_600: 24,
                        Size_700: 28,
                        Size_800: 32,
                        Size_900: 36,
                        Size_1000: 40,
                        Size_1100: 44,
                        Size_1200: 48,
                        Size_1300: 52,
                        Size_1400: 56,
                        Size_1500: 60,
                        Size_1600: 64,
                        Size_1700: 68,
                        Size_1800: 72,
                        Size_1900: 76,
                        Size_2000: 80,
                        Size_2100: 84,
                        Size_2200: 88,
                        Size_2300: 92,
                        Size_2400: 96,
                        Size_2500: 100,
                        Size_2600: 104,
                        Size_2700: 108,
                        Size_2800: 112,
                        Size_2900: 116,
                        Size_3000: 120
                    },
                    Padding: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Margin: {
                        None: 0,
                        Small: 20,
                        Medium: 24,
                        Large: 48
                    },
                    Gap: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Gutter: {
                        None: 0,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Radius: {
                        None: 0,
                        XSmall: 2,
                        Small: 4,
                        Medium: 8,
                        Large: 16,
                        Circle: 9999
                    },
                    Stroke: {
                        None: 0,
                        Thin: .5,
                        Standard: 1,
                        Thick: 1.5,
                        Thicker: 3
                    },
                    InputSize: {
                        XSmall: 24,
                        Small: 32,
                        Medium: 40,
                        Large: 48
                    },
                    IconSize: {
                        XSmall: 12,
                        Small: 16,
                        Medium: 20,
                        Large: 24,
                        XLarge: 28
                    },
                    ToggleSize: {
                        XSmall: 16,
                        Small: 20,
                        Medium: 24,
                        Large: 28
                    },
                    LineHeight: {
                        LineHeight_100: 1,
                        LineHeight_120: 1.2,
                        LineHeight_130: 1.3,
                        LineHeight_140: 1.4
                    },
                    LetterSpacing: {
                        Tight: -.01,
                        Default: 0,
                        Loose: .01
                    },
                    FontSize: {
                        FontSize_200: 8,
                        FontSize_250: 10,
                        FontSize_300: 12,
                        FontSize_350: 14,
                        FontSize_400: 16,
                        FontSize_500: 20,
                        FontSize_600: 24,
                        FontSize_700: 28,
                        FontSize_800: 32,
                        FontSize_900: 36,
                        FontSize_1000: 40,
                        FontSize_1100: 44,
                        FontSize_1200: 48,
                        FontSize_1300: 52,
                        FontSize_1400: 56,
                        FontSize_1500: 60,
                        FontSize_1600: 64,
                        FontSize_1700: 68,
                        FontSize_1800: 72,
                        FontSize_1900: 76,
                        FontSize_2000: 80,
                        FontSize_2100: 84,
                        FontSize_2200: 88,
                        FontSize_2300: 92,
                        FontSize_2400: 96,
                        FontSize_2500: 100,
                        FontSize_2600: 104,
                        FontSize_2700: 108,
                        FontSize_2800: 112,
                        FontSize_2900: 116,
                        FontSize_3000: 120
                    },
                    FontWeight: {
                        FontWeight_300: "300",
                        FontWeight_400: "400",
                        FontWeight_500: "500",
                        FontWeight_600: "600",
                        FontWeight_700: "700",
                        FontWeight_800: "800"
                    },
                    Typography: {
                        DisplayLarge: {
                            Font: '700 80/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 80,
                            LineHeight: 1.2
                        },
                        DisplayMedium: {
                            Font: '700 56/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 56,
                            LineHeight: 1.2
                        },
                        DisplaySmall: {
                            Font: '700 40/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 40,
                            LineHeight: 1.2
                        },
                        HeadingLarge: {
                            Font: '700 28/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 28,
                            LineHeight: 1.2
                        },
                        HeadingMedium: {
                            Font: '700 24/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 24,
                            LineHeight: 1.2
                        },
                        HeadingSmall: {
                            Font: '700 20/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 20,
                            LineHeight: 1.2
                        },
                        TitleLarge: {
                            Font: '700 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        TitleMedium: {
                            Font: '700 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        TitleSmall: {
                            Font: '700 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        LabelLarge: {
                            Font: '600 16/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 16,
                            LineHeight: 1
                        },
                        LabelMedium: {
                            Font: '600 14/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1
                        },
                        LabelSmall: {
                            Font: '600 12/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1
                        },
                        BodyLarge: {
                            Font: '400 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        BodyMedium: {
                            Font: '400 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        BodySmall: {
                            Font: '400 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionLarge: {
                            Font: '600 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        CaptionMedium: {
                            Font: '600 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionSmall: {
                            Font: '600 10/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 10,
                            LineHeight: 1.4
                        }
                    },
                    Time: {
                        Time_50: .05,
                        Time_100: .1,
                        Time_200: .2,
                        Time_300: .3,
                        Time_400: .4,
                        Time_500: .5,
                        Time_600: .6,
                        Time_700: .7,
                        Time_800: .8,
                        Time_900: .9,
                        Time_1000: 1
                    },
                    Ease: {
                        StandardIn: {
                            Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                            Raw: [.8, 0, .4, 1]
                        },
                        StandardOut: {
                            Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                            Raw: [.2, 0, 0, 1]
                        },
                        ExpressiveIn: {
                            Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                            Raw: [.25, 0, .5, -1]
                        },
                        ExpressiveOut: {
                            Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                            Raw: [.25, 1.5, .5, 1]
                        },
                        Linear: {
                            Bezier: "cubic-bezier(0, 0, 1, 1)",
                            Raw: [0, 0, 1, 1]
                        }
                    }
                }
            },
            230: function(r, e) {
                "use strict";
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), e.UIBloxLight = void 0, e.UIBloxLight = {
                    Color: {
                        Extended: {
                            Black: {
                                Black_0: "rgba(0, 0, 0, 0)",
                                Black_03: "rgba(0, 0, 0, 0.03)",
                                Black_05: "rgba(0, 0, 0, 0.05)",
                                Black_10: "rgba(0, 0, 0, 0.1)",
                                Black_15: "rgba(0, 0, 0, 0.15)",
                                Black_20: "rgba(0, 0, 0, 0.2)",
                                Black_30: "rgba(0, 0, 0, 0.3)",
                                Black_40: "rgba(0, 0, 0, 0.4)",
                                Black_50: "rgba(0, 0, 0, 0.5)",
                                Black_60: "rgba(0, 0, 0, 0.6)",
                                Black_70: "rgba(0, 0, 0, 0.7)",
                                Black_80: "rgba(0, 0, 0, 0.8)",
                                Black_85: "rgba(0, 0, 0, 0.85)",
                                Black_90: "rgba(0, 0, 0, 0.9)",
                                Black_95: "rgba(0, 0, 0, 0.95)",
                                Black_97: "rgba(0, 0, 0, 0.97)",
                                Black_100: "rgb(0, 0, 0)"
                            },
                            White: {
                                White_0: "rgba(255, 255, 255, 0)",
                                White_03: "rgba(255, 255, 255, 0.03)",
                                White_05: "rgba(255, 255, 255, 0.05)",
                                White_10: "rgba(255, 255, 255, 0.1)",
                                White_15: "rgba(255, 255, 255, 0.15)",
                                White_20: "rgba(255, 255, 255, 0.2)",
                                White_30: "rgba(255, 255, 255, 0.3)",
                                White_40: "rgba(255, 255, 255, 0.4)",
                                White_50: "rgba(255, 255, 255, 0.5)",
                                White_60: "rgba(255, 255, 255, 0.6)",
                                White_70: "rgba(255, 255, 255, 0.7)",
                                White_80: "rgba(255, 255, 255, 0.8)",
                                White_85: "rgba(255, 255, 255, 0.85)",
                                White_90: "rgba(255, 255, 255, 0.9)",
                                White_95: "rgba(255, 255, 255, 0.95)",
                                White_97: "rgba(255, 255, 255, 0.97)",
                                White_100: "rgb(255, 255, 255)"
                            },
                            Red: {
                                Red_100: "rgb(255, 234, 233)",
                                Red_200: "rgb(255, 223, 222)",
                                Red_300: "rgb(247, 205, 203)",
                                Red_400: "rgb(243, 178, 174)",
                                Red_500: "rgb(238, 151, 145)",
                                Red_600: "rgb(235, 121, 115)",
                                Red_700: "rgb(231, 87, 80)",
                                Red_800: "rgb(223, 40, 31)",
                                Red_900: "rgb(197, 18, 10)",
                                Red_1000: "rgb(164, 17, 9)",
                                Red_1100: "rgb(131, 15, 7)",
                                Red_1200: "rgb(100, 12, 5)",
                                Red_1300: "rgb(71, 8, 4)",
                                Red_1400: "rgb(40, 6, 3)"
                            },
                            Orange: {
                                Orange_100: "rgb(253, 232, 216)",
                                Orange_200: "rgb(252, 222, 199)",
                                Orange_300: "rgb(251, 206, 174)",
                                Orange_400: "rgb(251, 178, 134)",
                                Orange_500: "rgb(250, 148, 90)",
                                Orange_600: "rgb(245, 118, 48)",
                                Orange_700: "rgb(220, 100, 35)",
                                Orange_800: "rgb(192, 80, 20)",
                                Orange_900: "rgb(169, 67, 11)",
                                Orange_1000: "rgb(144, 51, 0)",
                                Orange_1100: "rgb(115, 40, 0)",
                                Orange_1200: "rgb(87, 30, 0)",
                                Orange_1300: "rgb(60, 21, 0)",
                                Orange_1400: "rgb(33, 13, 1)"
                            },
                            Yellow: {
                                Yellow_100: "rgb(253, 236, 193)",
                                Yellow_200: "rgb(250, 228, 170)",
                                Yellow_300: "rgb(247, 210, 115)",
                                Yellow_400: "rgb(242, 186, 42)",
                                Yellow_500: "rgb(219, 166, 31)",
                                Yellow_600: "rgb(196, 147, 21)",
                                Yellow_700: "rgb(174, 128, 11)",
                                Yellow_800: "rgb(151, 108, 0)",
                                Yellow_900: "rgb(129, 93, 0)",
                                Yellow_1000: "rgb(107, 76, 0)",
                                Yellow_1100: "rgb(83, 61, 2)",
                                Yellow_1200: "rgb(63, 45, 1)",
                                Yellow_1300: "rgb(44, 31, 0)",
                                Yellow_1400: "rgb(24, 17, 0)"
                            },
                            Green: {
                                Green_100: "rgb(208, 251, 227)",
                                Green_200: "rgb(176, 246, 208)",
                                Green_300: "rgb(142, 233, 182)",
                                Green_400: "rgb(101, 215, 157)",
                                Green_500: "rgb(57, 197, 130)",
                                Green_600: "rgb(29, 177, 106)",
                                Green_700: "rgb(12, 155, 90)",
                                Green_800: "rgb(1, 133, 75)",
                                Green_900: "rgb(2, 114, 64)",
                                Green_1000: "rgb(1, 95, 53)",
                                Green_1100: "rgb(0, 74, 41)",
                                Green_1200: "rgb(1, 56, 31)",
                                Green_1300: "rgb(10, 38, 18)",
                                Green_1400: "rgb(0, 22, 12)"
                            },
                            Turquoise: {
                                Turquoise_100: "rgb(200, 246, 255)",
                                Turquoise_200: "rgb(163, 239, 254)",
                                Turquoise_300: "rgb(126, 229, 248)",
                                Turquoise_400: "rgb(92, 210, 232)",
                                Turquoise_500: "rgb(57, 189, 216)",
                                Turquoise_600: "rgb(22, 169, 199)",
                                Turquoise_700: "rgb(4, 148, 178)",
                                Turquoise_800: "rgb(18, 125, 152)",
                                Turquoise_900: "rgb(5, 108, 130)",
                                Turquoise_1000: "rgb(5, 90, 106)",
                                Turquoise_1100: "rgb(4, 71, 84)",
                                Turquoise_1200: "rgb(2, 53, 63)",
                                Turquoise_1300: "rgb(2, 37, 44)",
                                Turquoise_1400: "rgb(2, 20, 24)"
                            },
                            Blue: {
                                Blue_100: "rgb(235, 241, 255)",
                                Blue_200: "rgb(204, 221, 255)",
                                Blue_300: "rgb(173, 201, 255)",
                                Blue_400: "rgb(143, 180, 255)",
                                Blue_500: "rgb(112, 160, 255)",
                                Blue_600: "rgb(82, 139, 255)",
                                Blue_700: "rgb(51, 95, 255)",
                                Blue_800: "rgb(20, 70, 255)",
                                Blue_900: "rgb(0, 53, 245)",
                                Blue_1000: "rgb(0, 45, 214)",
                                Blue_1100: "rgb(0, 39, 184)",
                                Blue_1200: "rgb(0, 34, 153)",
                                Blue_1300: "rgb(0, 27, 122)",
                                Blue_1400: "rgb(0, 20, 92)"
                            },
                            Purple: {
                                Purple_100: "rgb(241, 231, 255)",
                                Purple_200: "rgb(233, 222, 251)",
                                Purple_300: "rgb(226, 206, 253)",
                                Purple_400: "rgb(212, 181, 252)",
                                Purple_500: "rgb(197, 156, 249)",
                                Purple_600: "rgb(182, 130, 247)",
                                Purple_700: "rgb(167, 102, 245)",
                                Purple_800: "rgb(147, 72, 240)",
                                Purple_900: "rgb(130, 46, 231)",
                                Purple_1000: "rgb(108, 33, 198)",
                                Purple_1100: "rgb(86, 20, 165)",
                                Purple_1200: "rgb(65, 8, 134)",
                                Purple_1300: "rgb(45, 4, 96)",
                                Purple_1400: "rgb(28, 2, 59)"
                            },
                            Magenta: {
                                Magenta_100: "rgb(253, 232, 249)",
                                Magenta_200: "rgb(253, 221, 253)",
                                Magenta_300: "rgb(245, 200, 252)",
                                Magenta_400: "rgb(239, 170, 250)",
                                Magenta_500: "rgb(232, 139, 248)",
                                Magenta_600: "rgb(223, 106, 247)",
                                Magenta_700: "rgb(213, 64, 245)",
                                Magenta_800: "rgb(192, 10, 232)",
                                Magenta_900: "rgb(165, 14, 200)",
                                Magenta_1000: "rgb(138, 12, 167)",
                                Magenta_1100: "rgb(110, 7, 133)",
                                Magenta_1200: "rgb(84, 4, 103)",
                                Magenta_1300: "rgb(60, 2, 74)",
                                Magenta_1400: "rgb(35, 4, 42)"
                            },
                            Pink: {
                                Pink_100: "rgb(255, 230, 242)",
                                Pink_200: "rgb(254, 220, 236)",
                                Pink_300: "rgb(250, 202, 224)",
                                Pink_400: "rgb(247, 173, 207)",
                                Pink_500: "rgb(243, 143, 184)",
                                Pink_600: "rgb(238, 114, 161)",
                                Pink_700: "rgb(231, 78, 144)",
                                Pink_800: "rgb(205, 55, 123)",
                                Pink_900: "rgb(180, 43, 106)",
                                Pink_1000: "rgb(153, 29, 88)",
                                Pink_1100: "rgb(99, 3, 53)",
                                Pink_1200: "rgb(99, 3, 53)",
                                Pink_1300: "rgb(70, 4, 36)",
                                Pink_1400: "rgb(43, 2, 21)"
                            },
                            Gray: {
                                Gray_100: "rgb(242, 244, 245)",
                                Gray_200: "rgb(232, 235, 236)",
                                Gray_300: "rgb(222, 225, 227)",
                                Gray_400: "rgb(199, 203, 206)",
                                Gray_500: "rgb(189, 190, 190)",
                                Gray_600: "rgb(145, 146, 147)",
                                Gray_700: "rgb(101, 102, 104)",
                                Gray_800: "rgb(96, 97, 98)",
                                Gray_900: "rgb(57, 59, 61)",
                                Gray_1000: "rgb(35, 37, 39)",
                                Gray_1100: "rgb(25, 27, 29)",
                                Gray_1200: "rgb(17, 18, 20)"
                            }
                        },
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(242, 244, 245)",
                            Surface_100: "rgb(222, 225, 227)",
                            Surface_200: "rgb(199, 203, 206)",
                            Surface_300: "rgb(255, 255, 255)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.9)",
                            OverMedia_100: "rgba(222, 225, 227, 0.9)",
                            OverMedia_200: "rgba(255, 255, 255, 0.9)",
                            OverMedia_300: "rgba(222, 225, 227, 0.9)"
                        },
                        Shift: {
                            Shift_100: "rgba(0, 0, 0, 0.1)",
                            Shift_200: "rgb(189, 190, 190)",
                            Shift_300: "rgba(0, 0, 0, 0.2)",
                            Shift_400: "rgba(0, 0, 0, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(57, 59, 61)",
                            Default: "rgb(96, 97, 98)",
                            Muted: "rgba(0, 0, 0, 0.6)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(57, 59, 61, 0.2)",
                            Default: "rgba(57, 59, 61, 0.15)",
                            Muted: "rgba(57, 59, 61, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(57, 59, 61)",
                            Neutral: "rgb(96, 97, 98)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(0, 0, 0, 0.1)",
                            Scrim: "rgba(0, 0, 0, 0.3)",
                            Backdrop: "rgba(0, 0, 0, 0.3)",
                            Shadow: "rgba(0, 0, 0, 0.3)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(0, 0, 0, 0.1)"
                        },
                        Selection: {
                            Start: "rgb(189, 190, 190)",
                            End: "rgb(189, 190, 190)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(0, 0, 0, 0.1)",
                            Press: "rgba(0, 0, 0, 0.2)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(0, 0, 0, 0.2)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgb(96, 97, 98)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Config: {
                        Theme: {
                            Name: "UIBlox",
                            IsFoundation: "false",
                            IsUIBlox: "true"
                        },
                        ColorMode: {
                            Name: "Light",
                            IsDark: "false",
                            IsLight: "true"
                        },
                        UI: {
                            Interval: 4,
                            Scale: 1,
                            StrokeBase: 1
                        },
                        Text: {
                            Interval: 4,
                            Scale: 1,
                            Font: '"Builder Sans"',
                            NominalScale: 1,
                            InverseScale: 1
                        }
                    },
                    DarkMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(35, 37, 39)",
                            Surface_100: "rgb(25, 27, 29)",
                            Surface_200: "rgb(17, 18, 20)",
                            Surface_300: "rgb(57, 59, 61)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(0, 0, 0, 0.7)",
                            OverMedia_100: "rgba(17, 18, 20, 0.7)",
                            OverMedia_200: "rgba(25, 27, 29, 0.7)",
                            OverMedia_300: "rgba(57, 59, 61, 0.7)"
                        },
                        Shift: {
                            Shift_100: "rgba(17, 18, 20, 0.8)",
                            Shift_200: "rgb(101, 102, 104)",
                            Shift_300: "rgba(255, 255, 255, 0.2)",
                            Shift_400: "rgba(255, 255, 255, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(255, 255, 255)",
                            Default: "rgb(189, 190, 190)",
                            Muted: "rgba(255, 255, 255, 0.7)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(255, 255, 255, 0.2)",
                            Default: "rgba(255, 255, 255, 0.15)",
                            Muted: "rgba(255, 255, 255, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(255, 255, 255)",
                            Neutral: "rgb(189, 190, 190)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(57, 59, 61, 0.5)",
                            Scrim: "rgba(0, 0, 0, 0.5)",
                            Backdrop: "rgba(0, 0, 0, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(25, 27, 29)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(101, 102, 104)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(255, 255, 255, 0.1)",
                            Press: "rgba(0, 0, 0, 0.3)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(255, 255, 255, 0.2)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgb(255, 255, 255)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    LightMode: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(242, 244, 245)",
                            Surface_100: "rgb(222, 225, 227)",
                            Surface_200: "rgb(199, 203, 206)",
                            Surface_300: "rgb(255, 255, 255)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(255, 255, 255, 0.9)",
                            OverMedia_100: "rgba(222, 225, 227, 0.9)",
                            OverMedia_200: "rgba(255, 255, 255, 0.9)",
                            OverMedia_300: "rgba(222, 225, 227, 0.9)"
                        },
                        Shift: {
                            Shift_100: "rgba(0, 0, 0, 0.1)",
                            Shift_200: "rgb(189, 190, 190)",
                            Shift_300: "rgba(0, 0, 0, 0.2)",
                            Shift_400: "rgba(0, 0, 0, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(57, 59, 61)",
                            Default: "rgb(96, 97, 98)",
                            Muted: "rgba(0, 0, 0, 0.6)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(57, 59, 61, 0.2)",
                            Default: "rgba(57, 59, 61, 0.15)",
                            Muted: "rgba(57, 59, 61, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(57, 59, 61)",
                            Neutral: "rgb(96, 97, 98)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(0, 0, 0, 0.1)",
                            Scrim: "rgba(0, 0, 0, 0.3)",
                            Shadow: "rgba(0, 0, 0, 0.3)",
                            Backdrop: "rgba(0, 0, 0, 0.3)",
                            NavigationBar: "rgb(255, 255, 255)",
                            HeavyDivider: "rgba(0, 0, 0, 0.1)"
                        },
                        Selection: {
                            Start: "rgb(189, 190, 190)",
                            End: "rgb(189, 190, 190)"
                        },
                        State: {
                            Idle: "rgba(0, 0, 0, 0)",
                            Hover: "rgba(0, 0, 0, 0.1)",
                            Press: "rgba(0, 0, 0, 0.2)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(57, 59, 61)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(0, 0, 0, 0.2)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgb(96, 97, 98)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Inverse: {
                        None: "rgba(0, 0, 0, 0)",
                        Surface: {
                            Surface_0: "rgb(35, 37, 39)",
                            Surface_100: "rgb(25, 27, 29)",
                            Surface_200: "rgb(17, 18, 20)",
                            Surface_300: "rgb(57, 59, 61)"
                        },
                        OverMedia: {
                            OverMedia_0: "rgba(0, 0, 0, 0.7)",
                            OverMedia_100: "rgba(17, 18, 20, 0.7)",
                            OverMedia_200: "rgba(25, 27, 29, 0.7)",
                            OverMedia_300: "rgba(57, 59, 61, 0.7)"
                        },
                        Shift: {
                            Shift_100: "rgba(17, 18, 20, 0.8)",
                            Shift_200: "rgb(101, 102, 104)",
                            Shift_300: "rgba(255, 255, 255, 0.2)",
                            Shift_400: "rgba(255, 255, 255, 0.3)"
                        },
                        Content: {
                            Emphasis: "rgb(255, 255, 255)",
                            Default: "rgb(189, 190, 190)",
                            Muted: "rgba(255, 255, 255, 0.7)",
                            Link: "rgb(112, 160, 255)"
                        },
                        Stroke: {
                            Emphasis: "rgba(255, 255, 255, 0.2)",
                            Default: "rgba(255, 255, 255, 0.15)",
                            Muted: "rgba(255, 255, 255, 0.1)"
                        },
                        System: {
                            Contrast: "rgb(255, 255, 255)",
                            Neutral: "rgb(189, 190, 190)",
                            Emphasis: "rgb(0, 180, 109)",
                            Success: "rgb(0, 180, 109)",
                            Warning: "rgb(242, 186, 42)",
                            Alert: "rgb(247, 75, 82)"
                        },
                        Common: {
                            Shimmer: "rgba(57, 59, 61, 0.5)",
                            Scrim: "rgba(0, 0, 0, 0.5)",
                            Backdrop: "rgba(0, 0, 0, 0.5)",
                            Shadow: "rgba(0, 0, 0, 0.5)",
                            NavigationBar: "rgb(25, 27, 29)",
                            HeavyDivider: "rgba(0, 0, 0, 0.5)"
                        },
                        Selection: {
                            Start: "rgb(255, 255, 255)",
                            End: "rgb(101, 102, 104)"
                        },
                        State: {
                            Idle: "rgba(255, 255, 255, 0)",
                            Hover: "rgba(255, 255, 255, 0.1)",
                            Press: "rgba(0, 0, 0, 0.3)"
                        },
                        ActionEmphasis: {
                            Background: "rgb(0, 180, 109)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSoftEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubEmphasis: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionOverMedia: {
                            Background: "rgb(255, 255, 255)",
                            Foreground: "rgb(57, 59, 61)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionStandard: {
                            Background: "rgba(255, 255, 255, 0.2)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionSubtle: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgb(255, 255, 255)"
                        },
                        ActionLink: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionUtility: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(255, 255, 255)",
                            Border: "rgba(0, 0, 0, 0)"
                        },
                        ActionAlert: {
                            Background: "rgba(0, 0, 0, 0)",
                            Foreground: "rgb(247, 75, 82)",
                            Border: "rgb(247, 75, 82)"
                        }
                    },
                    Size: {
                        Size_0: 0,
                        Size_50: 2,
                        Size_100: 4,
                        Size_150: 6,
                        Size_200: 8,
                        Size_250: 10,
                        Size_300: 12,
                        Size_350: 14,
                        Size_400: 16,
                        Size_500: 20,
                        Size_600: 24,
                        Size_700: 28,
                        Size_800: 32,
                        Size_900: 36,
                        Size_1000: 40,
                        Size_1100: 44,
                        Size_1200: 48,
                        Size_1300: 52,
                        Size_1400: 56,
                        Size_1500: 60,
                        Size_1600: 64,
                        Size_1700: 68,
                        Size_1800: 72,
                        Size_1900: 76,
                        Size_2000: 80,
                        Size_2100: 84,
                        Size_2200: 88,
                        Size_2300: 92,
                        Size_2400: 96,
                        Size_2500: 100,
                        Size_2600: 104,
                        Size_2700: 108,
                        Size_2800: 112,
                        Size_2900: 116,
                        Size_3000: 120
                    },
                    Padding: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Margin: {
                        None: 0,
                        Small: 20,
                        Medium: 24,
                        Large: 48
                    },
                    Gap: {
                        None: 0,
                        XXSmall: 2,
                        XSmall: 4,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Gutter: {
                        None: 0,
                        Small: 8,
                        Medium: 12,
                        Large: 16,
                        XLarge: 20,
                        XXLarge: 24
                    },
                    Radius: {
                        None: 0,
                        XSmall: 2,
                        Small: 4,
                        Medium: 8,
                        Large: 16,
                        Circle: 9999
                    },
                    Stroke: {
                        None: 0,
                        Thin: .5,
                        Standard: 1,
                        Thick: 1.5,
                        Thicker: 3
                    },
                    InputSize: {
                        XSmall: 24,
                        Small: 32,
                        Medium: 40,
                        Large: 48
                    },
                    IconSize: {
                        XSmall: 12,
                        Small: 16,
                        Medium: 20,
                        Large: 24,
                        XLarge: 28
                    },
                    ToggleSize: {
                        XSmall: 16,
                        Small: 20,
                        Medium: 24,
                        Large: 28
                    },
                    LineHeight: {
                        LineHeight_100: 1,
                        LineHeight_120: 1.2,
                        LineHeight_130: 1.3,
                        LineHeight_140: 1.4
                    },
                    LetterSpacing: {
                        Tight: -.01,
                        Default: 0,
                        Loose: .01
                    },
                    FontSize: {
                        FontSize_200: 8,
                        FontSize_250: 10,
                        FontSize_300: 12,
                        FontSize_350: 14,
                        FontSize_400: 16,
                        FontSize_500: 20,
                        FontSize_600: 24,
                        FontSize_700: 28,
                        FontSize_800: 32,
                        FontSize_900: 36,
                        FontSize_1000: 40,
                        FontSize_1100: 44,
                        FontSize_1200: 48,
                        FontSize_1300: 52,
                        FontSize_1400: 56,
                        FontSize_1500: 60,
                        FontSize_1600: 64,
                        FontSize_1700: 68,
                        FontSize_1800: 72,
                        FontSize_1900: 76,
                        FontSize_2000: 80,
                        FontSize_2100: 84,
                        FontSize_2200: 88,
                        FontSize_2300: 92,
                        FontSize_2400: 96,
                        FontSize_2500: 100,
                        FontSize_2600: 104,
                        FontSize_2700: 108,
                        FontSize_2800: 112,
                        FontSize_2900: 116,
                        FontSize_3000: 120
                    },
                    FontWeight: {
                        FontWeight_300: "300",
                        FontWeight_400: "400",
                        FontWeight_500: "500",
                        FontWeight_600: "600",
                        FontWeight_700: "700",
                        FontWeight_800: "800"
                    },
                    Typography: {
                        DisplayLarge: {
                            Font: '700 80/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 80,
                            LineHeight: 1.2
                        },
                        DisplayMedium: {
                            Font: '700 56/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 56,
                            LineHeight: 1.2
                        },
                        DisplaySmall: {
                            Font: '700 40/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 40,
                            LineHeight: 1.2
                        },
                        HeadingLarge: {
                            Font: '700 28/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 28,
                            LineHeight: 1.2
                        },
                        HeadingMedium: {
                            Font: '700 24/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 24,
                            LineHeight: 1.2
                        },
                        HeadingSmall: {
                            Font: '700 20/1.2 "Builder Sans"',
                            LetterSpacing: -.01,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 20,
                            LineHeight: 1.2
                        },
                        TitleLarge: {
                            Font: '700 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        TitleMedium: {
                            Font: '700 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        TitleSmall: {
                            Font: '700 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "700",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        LabelLarge: {
                            Font: '600 16/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 16,
                            LineHeight: 1
                        },
                        LabelMedium: {
                            Font: '600 14/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1
                        },
                        LabelSmall: {
                            Font: '600 12/1 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1
                        },
                        BodyLarge: {
                            Font: '400 16/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 16,
                            LineHeight: 1.4
                        },
                        BodyMedium: {
                            Font: '400 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        BodySmall: {
                            Font: '400 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "400",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionLarge: {
                            Font: '600 14/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 14,
                            LineHeight: 1.4
                        },
                        CaptionMedium: {
                            Font: '600 12/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 12,
                            LineHeight: 1.4
                        },
                        CaptionSmall: {
                            Font: '600 10/1.4 "Builder Sans"',
                            LetterSpacing: 0,
                            FontFamily: '"Builder Sans"',
                            FontWeight: "600",
                            FontSize: 10,
                            LineHeight: 1.4
                        }
                    },
                    Time: {
                        Time_50: .05,
                        Time_100: .1,
                        Time_200: .2,
                        Time_300: .3,
                        Time_400: .4,
                        Time_500: .5,
                        Time_600: .6,
                        Time_700: .7,
                        Time_800: .8,
                        Time_900: .9,
                        Time_1000: 1
                    },
                    Ease: {
                        StandardIn: {
                            Bezier: "cubic-bezier(0.8, 0, 0.4, 1)",
                            Raw: [.8, 0, .4, 1]
                        },
                        StandardOut: {
                            Bezier: "cubic-bezier(0.2, 0, 0, 1)",
                            Raw: [.2, 0, 0, 1]
                        },
                        ExpressiveIn: {
                            Bezier: "cubic-bezier(0.25, 0, 0.5, -1)",
                            Raw: [.25, 0, .5, -1]
                        },
                        ExpressiveOut: {
                            Bezier: "cubic-bezier(0.25, 1.5, 0.5, 1)",
                            Raw: [.25, 1.5, .5, 1]
                        },
                        Linear: {
                            Bezier: "cubic-bezier(0, 0, 1, 1)",
                            Raw: [0, 0, 1, 1]
                        }
                    }
                }
            },
            844: function(r, e, t) {
                "use strict";

                function n(r) {
                    return r && "u" > typeof Symbol && r.constructor === Symbol ? "symbol" : typeof r
                }
                t.r(e), t.d(e, {
                    _: function() {
                        return n
                    }
                })
            },
            611: function(r, e, t) {
                var n = t(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var e = {}.hasOwnProperty;

                    function t() {
                        for (var r = "", a = 0; a < arguments.length; a++) {
                            var o = arguments[a];
                            o && (r = i(r, function(r) {
                                if ("string" == typeof r || "number" == typeof r) return r;
                                if ((void 0 === r ? "undefined" : n._(r)) !== "object") return "";
                                if (Array.isArray(r)) return t.apply(null, r);
                                if (r.toString !== Object.prototype.toString && !r.toString.toString().includes("[native code]")) return r.toString();
                                var a = "";
                                for (var o in r) e.call(r, o) && r[o] && (a = i(a, o));
                                return a
                            }(o)))
                        }
                        return r
                    }

                    function i(r, e) {
                        return e ? r ? r + " " + e : r + e : r
                    }
                    r.exports ? (t.default = t, r.exports = t) : "function" == typeof define && "object" === n._(define.amd) && define.amd ? define("classnames", [], function() {
                        return t
                    }) : window.classNames = t
                }()
            }
        },
        e = {};

    function t(n) {
        var i = e[n];
        if (void 0 !== i) return i.exports;
        var a = e[n] = {
            exports: {}
        };
        return r[n].call(a.exports, a, a.exports, t), a.exports
    }
    t.n = function(r) {
            var e = r && r.__esModule ? function() {
                return r.default
            } : function() {
                return r
            };
            return t.d(e, {
                a: e
            }), e
        }, t.d = function(r, e) {
            for (var n in e) t.o(e, n) && !t.o(r, n) && Object.defineProperty(r, n, {
                enumerable: !0,
                get: e[n]
            })
        }, t.o = function(r, e) {
            return Object.prototype.hasOwnProperty.call(r, e)
        }, t.r = function(r) {
            "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(r, Symbol.toStringTag, {
                value: "Module"
            }), Object.defineProperty(r, "__esModule", {
                value: !0
            })
        }, t.rv = function() {
            return "1.7.12"
        }, t.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var r, e, n, i, a, o = {};
            t.r(o), t.d(o, {
                Branch: function() {
                    return D
                },
                DismissableLayer: function() {
                    return T
                },
                DismissableLayerBranch: function() {
                    return W
                },
                Root: function() {
                    return R
                }
            });
            var g = {};
            t.r(g), t.d(g, {
                FocusGuards: function() {
                    return H
                },
                Root: function() {
                    return j
                },
                useFocusGuards: function() {
                    return N
                }
            });
            var u = {};
            t.r(u), t.d(u, {
                FocusScope: function() {
                    return K
                },
                Root: function() {
                    return rr
                }
            });
            var b = {};
            t.r(b), t.d(b, {
                TranslationProvider: function() {
                    return rd
                },
                makeActionCreator: function() {
                    return rT
                },
                queryClient: function() {
                    return ek
                },
                renderWithErrorBoundary: function() {
                    return ey
                },
                useDebounce: function() {
                    return rW
                },
                useInterval: function() {
                    return rI
                },
                useLocalStorage: function() {
                    return rC
                },
                useOnClickOutside: function() {
                    return rR
                },
                usePrevious: function() {
                    return rD
                },
                useTheme: function() {
                    return rG
                },
                useTokens: function() {
                    return rX
                },
                useTranslation: function() {
                    return r_
                },
                useWindowActiveState: function() {
                    return rN
                },
                withComponentStatus: function() {
                    return rP
                },
                withTranslations: function() {
                    return rz
                }
            });
            var c = {};

            function s(r, e, t) {
                return e in r ? Object.defineProperty(r, e, {
                    value: t,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : r[e] = t, r
            }

            function l(r) {
                for (var e = 1; e < arguments.length; e++) {
                    var t = null != arguments[e] ? arguments[e] : {},
                        n = Object.keys(t);
                    "function" == typeof Object.getOwnPropertySymbols && (n = n.concat(Object.getOwnPropertySymbols(t).filter(function(r) {
                        return Object.getOwnPropertyDescriptor(t, r).enumerable
                    }))), n.forEach(function(e) {
                        s(r, e, t[e])
                    })
                }
                return r
            }

            function d(r, e) {
                return e = null != e ? e : {}, Object.getOwnPropertyDescriptors ? Object.defineProperties(r, Object.getOwnPropertyDescriptors(e)) : (function(r) {
                    var e = Object.keys(r);
                    if (Object.getOwnPropertySymbols) {
                        var t = Object.getOwnPropertySymbols(r);
                        e.push.apply(e, t)
                    }
                    return e
                })(Object(e)).forEach(function(t) {
                    Object.defineProperty(r, t, Object.getOwnPropertyDescriptor(e, t))
                }), r
            }

            function _(r, e) {
                if (null == r) return {};
                var t, n, i, a = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (i = 0, t = Reflect.ownKeys(Object(r)); i < t.length; i++) n = t[i], !(e.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(r, n) && (a[n] = r[n]);
                    return a
                }
                if (a = function(r, e) {
                        if (null == r) return {};
                        var t, n, i = {},
                            a = Object.getOwnPropertyNames(r);
                        for (n = 0; n < a.length; n++) t = a[n], !(e.indexOf(t) >= 0) && Object.prototype.propertyIsEnumerable.call(r, t) && (i[t] = r[t]);
                        return i
                    }(r, e), Object.getOwnPropertySymbols)
                    for (i = 0, t = Object.getOwnPropertySymbols(r); i < t.length; i++) n = t[i], !(e.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(r, n) && (a[n] = r[n]);
                return a
            }

            function S(r, e) {
                (null == e || e > r.length) && (e = r.length);
                for (var t = 0, n = Array(e); t < e; t++) n[t] = r[t];
                return n
            }

            function f(r, e) {
                if (r) {
                    if ("string" == typeof r) return S(r, e);
                    var t = Object.prototype.toString.call(r).slice(8, -1);
                    if ("Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t) return Array.from(t);
                    if ("Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t)) return S(r, e)
                }
            }

            function h(r, e) {
                return function(r) {
                    if (Array.isArray(r)) return r
                }(r) || function(r, e) {
                    var t, n, i = null == r ? null : "u" > typeof Symbol && r[Symbol.iterator] || r["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            g = !1;
                        try {
                            for (i = i.call(r); !(o = (t = i.next()).done) && (a.push(t.value), !e || a.length !== e); o = !0);
                        } catch (r) {
                            g = !0, n = r
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (g) throw n
                            }
                        }
                        return a
                    }
                }(r, e) || f(r, e) || function() {
                    throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function p(r) {
                return function(r) {
                    if (Array.isArray(r)) return S(r)
                }(r) || function(r) {
                    if ("u" > typeof Symbol && null != r[Symbol.iterator] || null != r["@@iterator"]) return Array.from(r)
                }(r) || f(r) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            t.r(c), t.d(c, {
                TranslationProvider: function() {
                    return rd
                },
                makeActionCreator: function() {
                    return rT
                },
                queryClient: function() {
                    return ek
                },
                renderWithErrorBoundary: function() {
                    return ey
                },
                useDebounce: function() {
                    return rW
                },
                useInterval: function() {
                    return rI
                },
                useLocalStorage: function() {
                    return rC
                },
                useOnClickOutside: function() {
                    return rR
                },
                usePrevious: function() {
                    return rD
                },
                useTheme: function() {
                    return rG
                },
                useTokens: function() {
                    return rX
                },
                useTranslation: function() {
                    return r_
                },
                useWindowActiveState: function() {
                    return rN
                },
                withComponentStatus: function() {
                    return rP
                },
                withTranslations: function() {
                    return rz
                }
            });
            var m = window.React,
                v = t.n(m);

            function F(r, e) {
                var t = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    n = t.checkForDefaultPrevented,
                    i = void 0 === n || n;
                return function(t) {
                    if (null == r || r(t), !1 === i || !t.defaultPrevented) return null == e ? void 0 : e(t)
                }
            }
            var B = window.ReactDOM;

            function y(r, e) {
                if ("function" == typeof r) return r(e);
                null != r && (r.current = e)
            }

            function k() {
                for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                return function(r) {
                    var t = !1,
                        n = e.map(function(e) {
                            var n = y(e, r);
                            return t || "function" != typeof n || (t = !0), n
                        });
                    if (t) return function() {
                        for (var r = 0; r < n.length; r++) {
                            var t = n[r];
                            "function" == typeof t ? t() : y(e[r], null)
                        }
                    }
                }
            }

            function L() {
                for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                return m.useCallback(k.apply(void 0, p(e)), e)
            }
            var z = window.ReactJSX,
                E = Symbol("radix.slottable");

            function M(r) {
                return m.isValidElement(r) && "function" == typeof r.type && "__radixId" in r.type && r.type.__radixId === E
            }
            var w = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(r, e) {
                var t, n, i, a, o, g = (t = i = "Primitive.".concat(e), (n = m.forwardRef(function(r, e) {
                        var t = r.children,
                            n = _(r, ["children"]);
                        if (m.isValidElement(t)) {
                            var i, a, o, g, u, b = (u = (g = null == (a = Object.getOwnPropertyDescriptor((i = t).props, "ref")) ? void 0 : a.get) && "isReactWarning" in g && g.isReactWarning) ? i.ref : (u = (g = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in g && g.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(r, e) {
                                    var t = l({}, e);
                                    for (var n in e) ! function(n) {
                                        var i = r[n],
                                            a = e[n];
                                        /^on[A-Z]/.test(n) ? i && a ? t[n] = function() {
                                            for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                                            a.apply(void 0, p(e)), i.apply(void 0, p(e))
                                        } : i && (t[n] = i) : "style" === n ? t[n] = l({}, i, a) : "className" === n && (t[n] = [i, a].filter(Boolean).join(" "))
                                    }(n);
                                    return l({}, r, t)
                                }(n, t.props);
                            return t.type !== m.Fragment && (c.ref = e ? k(e, b) : b), m.cloneElement(t, c)
                        }
                        return m.Children.count(t) > 1 ? m.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), a = n, (o = m.forwardRef(function(r, e) {
                        var t = r.children,
                            n = _(r, ["children"]),
                            i = m.Children.toArray(t),
                            o = i.find(M);
                        if (o) {
                            var g = o.props.children,
                                u = i.map(function(r) {
                                    return r !== o ? r : m.Children.count(g) > 1 ? m.Children.only(null) : m.isValidElement(g) ? g.props.children : null
                                });
                            return (0, z.jsx)(a, d(l({}, n), {
                                ref: e,
                                children: m.isValidElement(g) ? m.cloneElement(g, void 0, u) : null
                            }))
                        }
                        return (0, z.jsx)(a, d(l({}, n), {
                            ref: e,
                            children: t
                        }))
                    })).displayName = "".concat(i, ".Slot"), o),
                    u = m.forwardRef(function(r, t) {
                        var n = r.asChild,
                            i = _(r, ["asChild"]),
                            a = n ? g : e;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, z.jsx)(a, d(l({}, i), {
                            ref: t
                        }))
                    });
                return u.displayName = "Primitive.".concat(e), d(l({}, r), s({}, e, u))
            }, {});

            function O(r) {
                var e = m.useRef(r);
                return m.useEffect(function() {
                    e.current = r
                }), m.useMemo(function() {
                    return function() {
                        for (var r, t = arguments.length, n = Array(t), i = 0; i < t; i++) n[i] = arguments[i];
                        return null == (r = e.current) ? void 0 : r.call.apply(r, [e].concat(p(n)))
                    }
                }, [])
            }
            var A = "dismissableLayer.update",
                P = m.createContext({
                    layers: new Set,
                    layersWithOutsidePointerEventsDisabled: new Set,
                    branches: new Set
                }),
                T = m.forwardRef(function(r, t) {
                    var n, i, a = r.disableOutsidePointerEvents,
                        o = void 0 !== a && a,
                        g = r.onEscapeKeyDown,
                        u = r.onPointerDownOutside,
                        b = r.onFocusOutside,
                        c = r.onInteractOutside,
                        s = r.onDismiss,
                        S = _(r, ["disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside", "onDismiss"]),
                        f = m.useContext(P),
                        v = h(m.useState(null), 2),
                        B = v[0],
                        y = v[1],
                        k = null != (n = null == B ? void 0 : B.ownerDocument) ? n : null == (i = globalThis) ? void 0 : i.document,
                        E = h(m.useState({}), 2)[1],
                        M = L(t, function(r) {
                            return y(r)
                        }),
                        T = Array.from(f.layers),
                        W = h(p(f.layersWithOutsidePointerEventsDisabled).slice(-1), 1)[0],
                        R = T.indexOf(W),
                        D = B ? T.indexOf(B) : -1,
                        x = f.layersWithOutsidePointerEventsDisabled.size > 0,
                        H = D >= R,
                        N = function(r) {
                            var e, t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (e = globalThis) ? void 0 : e.document,
                                n = O(r),
                                i = m.useRef(!1),
                                a = m.useRef(function() {});
                            return m.useEffect(function() {
                                var r = function(r) {
                                        if (r.target && !i.current) {
                                            var e = function() {
                                                    C("dismissableLayer.pointerDownOutside", n, o, {
                                                        discrete: !0
                                                    })
                                                },
                                                o = {
                                                    originalEvent: r
                                                };
                                            "touch" === r.pointerType ? (t.removeEventListener("click", a.current), a.current = e, t.addEventListener("click", a.current, {
                                                once: !0
                                            })) : e()
                                        } else t.removeEventListener("click", a.current);
                                        i.current = !1
                                    },
                                    e = window.setTimeout(function() {
                                        t.addEventListener("pointerdown", r)
                                    }, 0);
                                return function() {
                                    window.clearTimeout(e), t.removeEventListener("pointerdown", r), t.removeEventListener("click", a.current)
                                }
                            }, [t, n]), {
                                onPointerDownCapture: function() {
                                    return i.current = !0
                                }
                            }
                        }(function(r) {
                            var e = r.target,
                                t = p(f.branches).some(function(r) {
                                    return r.contains(e)
                                });
                            H && !t && (null == u || u(r), null == c || c(r), r.defaultPrevented || null == s || s())
                        }, k),
                        G = function(r) {
                            var e, t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (e = globalThis) ? void 0 : e.document,
                                n = O(r),
                                i = m.useRef(!1);
                            return m.useEffect(function() {
                                var r = function(r) {
                                    r.target && !i.current && C("dismissableLayer.focusOutside", n, {
                                        originalEvent: r
                                    }, {
                                        discrete: !1
                                    })
                                };
                                return t.addEventListener("focusin", r),
                                    function() {
                                        return t.removeEventListener("focusin", r)
                                    }
                            }, [t, n]), {
                                onFocusCapture: function() {
                                    return i.current = !0
                                },
                                onBlurCapture: function() {
                                    return i.current = !1
                                }
                            }
                        }(function(r) {
                            var e = r.target;
                            !p(f.branches).some(function(r) {
                                return r.contains(e)
                            }) && (null == b || b(r), null == c || c(r), r.defaultPrevented || null == s || s())
                        }, k);
                    return ! function(r) {
                        var e, t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (e = globalThis) ? void 0 : e.document,
                            n = O(r);
                        m.useEffect(function() {
                            var r = function(r) {
                                "Escape" === r.key && n(r)
                            };
                            return t.addEventListener("keydown", r, {
                                    capture: !0
                                }),
                                function() {
                                    return t.removeEventListener("keydown", r, {
                                        capture: !0
                                    })
                                }
                        }, [n, t])
                    }(function(r) {
                        D === f.layers.size - 1 && (null == g || g(r), !r.defaultPrevented && s && (r.preventDefault(), s()))
                    }, k), m.useEffect(function() {
                        if (B) return o && (0 === f.layersWithOutsidePointerEventsDisabled.size && (e = k.body.style.pointerEvents, k.body.style.pointerEvents = "none"), f.layersWithOutsidePointerEventsDisabled.add(B)), f.layers.add(B), I(),
                            function() {
                                o && 1 === f.layersWithOutsidePointerEventsDisabled.size && (k.body.style.pointerEvents = e)
                            }
                    }, [B, k, o, f]), m.useEffect(function() {
                        return function() {
                            B && (f.layers.delete(B), f.layersWithOutsidePointerEventsDisabled.delete(B), I())
                        }
                    }, [B, f]), m.useEffect(function() {
                        var r = function() {
                            return E({})
                        };
                        return document.addEventListener(A, r),
                            function() {
                                return document.removeEventListener(A, r)
                            }
                    }, []), (0, z.jsx)(w.div, d(l({}, S), {
                        ref: M,
                        style: l({
                            pointerEvents: x ? H ? "auto" : "none" : void 0
                        }, r.style),
                        onFocusCapture: F(r.onFocusCapture, G.onFocusCapture),
                        onBlurCapture: F(r.onBlurCapture, G.onBlurCapture),
                        onPointerDownCapture: F(r.onPointerDownCapture, N.onPointerDownCapture)
                    }))
                });
            T.displayName = "DismissableLayer";
            var W = m.forwardRef(function(r, e) {
                var t = m.useContext(P),
                    n = m.useRef(null),
                    i = L(e, n);
                return m.useEffect(function() {
                    var r = n.current;
                    if (r) return t.branches.add(r),
                        function() {
                            t.branches.delete(r)
                        }
                }, [t.branches]), (0, z.jsx)(w.div, d(l({}, r), {
                    ref: i
                }))
            });

            function I() {
                var r = new CustomEvent(A);
                document.dispatchEvent(r)
            }

            function C(r, e, t, n) {
                var i = n.discrete,
                    a = t.originalEvent.target,
                    o = new CustomEvent(r, {
                        bubbles: !1,
                        cancelable: !0,
                        detail: t
                    });
                (e && a.addEventListener(r, e, {
                    once: !0
                }), i) ? a && B.flushSync(function() {
                    return a.dispatchEvent(o)
                }): a.dispatchEvent(o)
            }
            W.displayName = "DismissableLayerBranch";
            var R = T,
                D = W,
                x = 0;

            function H(r) {
                return N(), r.children
            }

            function N() {
                m.useEffect(function() {
                    var r, e, t = document.querySelectorAll("[data-radix-focus-guard]");
                    return document.body.insertAdjacentElement("afterbegin", null != (r = t[0]) ? r : G()), document.body.insertAdjacentElement("beforeend", null != (e = t[1]) ? e : G()), x++,
                        function() {
                            1 === x && document.querySelectorAll("[data-radix-focus-guard]").forEach(function(r) {
                                return r.remove()
                            }), x--
                        }
                }, [])
            }

            function G() {
                var r = document.createElement("span");
                return r.setAttribute("data-radix-focus-guard", ""), r.tabIndex = 0, r.style.outline = "none", r.style.opacity = "0", r.style.position = "fixed", r.style.pointerEvents = "none", r
            }
            var j = H;

            function X(r, e) {
                return null != e && "u" > typeof Symbol && e[Symbol.hasInstance] ? !!e[Symbol.hasInstance](r) : r instanceof e
            }
            var Y = "focusScope.autoFocusOnMount",
                q = "focusScope.autoFocusOnUnmount",
                U = {
                    bubbles: !1,
                    cancelable: !0
                },
                K = m.forwardRef(function(r, e) {
                    var t = r.loop,
                        n = void 0 !== t && t,
                        i = r.trapped,
                        a = void 0 !== i && i,
                        o = r.onMountAutoFocus,
                        g = r.onUnmountAutoFocus,
                        u = _(r, ["loop", "trapped", "onMountAutoFocus", "onUnmountAutoFocus"]),
                        b = h(m.useState(null), 2),
                        c = b[0],
                        s = b[1],
                        S = O(o),
                        f = O(g),
                        p = m.useRef(null),
                        v = L(e, function(r) {
                            return s(r)
                        }),
                        F = m.useRef({
                            paused: !1,
                            pause: function() {
                                this.paused = !0
                            },
                            resume: function() {
                                this.paused = !1
                            }
                        }).current;
                    m.useEffect(function() {
                        if (a) {
                            var r = function(r) {
                                    if (!F.paused && c) {
                                        var e = r.target;
                                        c.contains(e) ? p.current = e : Q(p.current, {
                                            select: !0
                                        })
                                    }
                                },
                                e = function(r) {
                                    if (!F.paused && c) {
                                        var e = r.relatedTarget;
                                        null !== e && (c.contains(e) || Q(p.current, {
                                            select: !0
                                        }))
                                    }
                                };
                            document.addEventListener("focusin", r), document.addEventListener("focusout", e);
                            var t = new MutationObserver(function(r) {
                                if (document.activeElement === document.body) {
                                    var e = !0,
                                        t = !1,
                                        n = void 0;
                                    try {
                                        for (var i, a = r[Symbol.iterator](); !(e = (i = a.next()).done); e = !0) i.value.removedNodes.length > 0 && Q(c)
                                    } catch (r) {
                                        t = !0, n = r
                                    } finally {
                                        try {
                                            e || null == a.return || a.return()
                                        } finally {
                                            if (t) throw n
                                        }
                                    }
                                }
                            });
                            return c && t.observe(c, {
                                    childList: !0,
                                    subtree: !0
                                }),
                                function() {
                                    document.removeEventListener("focusin", r), document.removeEventListener("focusout", e), t.disconnect()
                                }
                        }
                    }, [a, c, F.paused]), m.useEffect(function() {
                        if (c) {
                            $.add(F);
                            var r = document.activeElement;
                            if (!c.contains(r)) {
                                var e = new CustomEvent(Y, U);
                                c.addEventListener(Y, S), c.dispatchEvent(e), e.defaultPrevented || (function(r) {
                                    var e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                                        t = e.select,
                                        n = void 0 !== t && t,
                                        i = document.activeElement,
                                        a = !0,
                                        o = !1,
                                        g = void 0;
                                    try {
                                        for (var u, b = r[Symbol.iterator](); !(a = (u = b.next()).done); a = !0) {
                                            var c = u.value;
                                            if (Q(c, {
                                                    select: n
                                                }), document.activeElement !== i) return
                                        }
                                    } catch (r) {
                                        o = !0, g = r
                                    } finally {
                                        try {
                                            a || null == b.return || b.return()
                                        } finally {
                                            if (o) throw g
                                        }
                                    }
                                }(V(c).filter(function(r) {
                                    return "A" !== r.tagName
                                }), {
                                    select: !0
                                }), document.activeElement === r && Q(c))
                            }
                            return function() {
                                c.removeEventListener(Y, S), setTimeout(function() {
                                    var e = new CustomEvent(q, U);
                                    c.addEventListener(q, f), c.dispatchEvent(e), e.defaultPrevented || Q(null != r ? r : document.body, {
                                        select: !0
                                    }), c.removeEventListener(q, f), $.remove(F)
                                }, 0)
                            }
                        }
                    }, [c, S, f, F]);
                    var B = m.useCallback(function(r) {
                        if ((n || a) && !F.paused) {
                            var e = "Tab" === r.key && !r.altKey && !r.ctrlKey && !r.metaKey,
                                t = document.activeElement;
                            if (e && t) {
                                var i, o, g = r.currentTarget,
                                    u = h([J(o = V(i = g), i), J(o.reverse(), i)], 2),
                                    b = u[0],
                                    c = u[1];
                                b && c ? r.shiftKey || t !== c ? r.shiftKey && t === b && (r.preventDefault(), n && Q(c, {
                                    select: !0
                                })) : (r.preventDefault(), n && Q(b, {
                                    select: !0
                                })) : t === g && r.preventDefault()
                            }
                        }
                    }, [n, a, F.paused]);
                    return (0, z.jsx)(w.div, d(l({
                        tabIndex: -1
                    }, u), {
                        ref: v,
                        onKeyDown: B
                    }))
                });

            function V(r) {
                for (var e = [], t = document.createTreeWalker(r, NodeFilter.SHOW_ELEMENT, {
                        acceptNode: function(r) {
                            var e = "INPUT" === r.tagName && "hidden" === r.type;
                            return r.disabled || r.hidden || e ? NodeFilter.FILTER_SKIP : r.tabIndex >= 0 ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_SKIP
                        }
                    }); t.nextNode();) e.push(t.currentNode);
                return e
            }

            function J(r, e) {
                var t = !0,
                    n = !1,
                    i = void 0;
                try {
                    for (var a, o = r[Symbol.iterator](); !(t = (a = o.next()).done); t = !0) {
                        var g = a.value;
                        if (! function(r, e) {
                                var t = e.upTo;
                                if ("hidden" === getComputedStyle(r).visibility) return !0;
                                for (; r && (void 0 === t || r !== t);) {
                                    if ("none" === getComputedStyle(r).display) return !0;
                                    r = r.parentElement
                                }
                                return !1
                            }(g, {
                                upTo: e
                            })) return g
                    }
                } catch (r) {
                    n = !0, i = r
                } finally {
                    try {
                        t || null == o.return || o.return()
                    } finally {
                        if (n) throw i
                    }
                }
            }

            function Q(r) {
                var e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    t = e.select;
                if (r && r.focus) {
                    var n, i = document.activeElement;
                    r.focus({
                        preventScroll: !0
                    }), r !== i && X(n = r, HTMLInputElement) && "select" in n && void 0 !== t && t && r.select()
                }
            }
            K.displayName = "FocusScope";
            var $ = (r = [], {
                add: function(e) {
                    var t = r[0];
                    e !== t && (null == t || t.pause()), (r = Z(r, e)).unshift(e)
                },
                remove: function(e) {
                    var t;
                    null == (t = (r = Z(r, e))[0]) || t.resume()
                }
            });

            function Z(r, e) {
                var t = p(r),
                    n = t.indexOf(e);
                return -1 !== n && t.splice(n, 1), t
            }
            var rr = K,
                re = function(r, e) {
                    var t = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : window;
                    if ("string" == typeof r) t[r] = e;
                    else {
                        var n = p(r),
                            i = n.pop(),
                            a = t,
                            o = !0,
                            g = !1,
                            u = void 0;
                        try {
                            for (var b, c = n[Symbol.iterator](); !(o = (b = c.next()).done); o = !0) {
                                var s, l = b.value;
                                null != (s = a)[l] || (s[l] = {}), a = a[l]
                            }
                        } catch (r) {
                            g = !0, u = r
                        } finally {
                            try {
                                o || null == c.return || c.return()
                            } finally {
                                if (g) throw u
                            }
                        }
                        a[i] = e
                    }
                },
                rt = function(r, e) {
                    re(r, e)
                },
                rn = window.TanstackQuery,
                ri = window.Roblox["core-scripts"].intl.intl,
                ra = t.n(ri),
                ro = window.Roblox["core-scripts"].intl.translation,
                rg = function(r) {
                    return 2 === r.split(".").length
                },
                ru = function(r) {
                    return Array.isArray(r) && r.every(function(r) {
                        return "string" == typeof r
                    })
                },
                rb = function(r) {
                    var e = r.common,
                        t = r.feature,
                        n = r.features;
                    if (!ru(e) || void 0 !== t && void 0 !== n || null != t && "string" != typeof t || null != n && !ru(n)) throw Error("Invalid namespaces config!");
                    return p(e).concat(p(null == t ? [] : [t]), p(null != n ? n : [])).filter(rg)
                },
                rc = function(r) {
                    if (!Array.isArray(r)) return rb(r);
                    if (ru(r)) return r.filter(rg);
                    throw TypeError("Translation Config must be an array of strings.")
                },
                rs = function(r, e) {
                    var t = rc(r),
                        n = new(ra()),
                        i = new ro.TranslationResourceProvider(n),
                        a = t.map(function(r) {
                            return i.getTranslationResource(r)
                        }),
                        o = i.mergeTranslationResources.apply(i, p(a));
                    return {
                        translate: function(r, t, i) {
                            var a = o.get(r, t);
                            return !a && e && e(r, n.locale), a && a.length > 0 ? a : null != i ? i : ""
                        },
                        intl: n
                    }
                },
                rl = (0, m.createContext)(void 0);

            function rd(r) {
                var e = r.config,
                    t = r.children,
                    n = r.onEmptyString;
                return (0, z.jsx)(rl.Provider, {
                    value: rs(e, n),
                    children: t
                })
            }
            var r_ = function() {
                var r = (0, m.useContext)(rl);
                if (!r) throw Error("invalid use of `useTranslation` hook. Ensure your component has an ancestor wrapped in `TranslationProvider`");
                return r
            };

            function rS(r) {
                return (rS = Object.setPrototypeOf ? Object.getPrototypeOf : function(r) {
                    return r.__proto__ || Object.getPrototypeOf(r)
                })(r)
            }

            function rf() {
                try {
                    var r = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (r) {}
                return (rf = function() {
                    return !!r
                })()
            }
            var rh = t(844);

            function rp(r, e, t) {
                e = rS(e);
                var n = rf() ? Reflect.construct(e, t || [], rS(r).constructor) : e.apply(r, t);
                if (n && ("object" === (0, rh._)(n) || "function" == typeof n)) return n;
                if (void 0 === r) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return r
            }

            function rm(r, e) {
                if (!X(r, e)) throw TypeError("Cannot call a class as a function")
            }

            function rv(r, e) {
                for (var t = 0; t < e.length; t++) {
                    var n = e[t];
                    n.enumerable = n.enumerable || !1, n.configurable = !0, "value" in n && (n.writable = !0), Object.defineProperty(r, n.key, n)
                }
            }

            function rF(r, e, t) {
                return e && rv(r.prototype, e), t && rv(r, t), r
            }

            function rB(r, e) {
                return (rB = Object.setPrototypeOf || function(r, e) {
                    return r.__proto__ = e, r
                })(r, e)
            }

            function ry(r, e) {
                if ("function" != typeof e && null !== e) throw TypeError("Super expression must either be null or a function");
                r.prototype = Object.create(e && e.prototype, {
                    constructor: {
                        value: r,
                        writable: !0,
                        configurable: !0
                    }
                }), e && rB(r, e)
            }
            var rk = function(r, e) {
                    return "".concat(e, "(").concat(r.displayName || r.name || "Component", ")")
                },
                rL = function(r) {
                    var e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "withHOC";
                    return function(t) {
                        for (var n = arguments.length, i = Array(n > 1 ? n - 1 : 0), a = 1; a < n; a++) i[a - 1] = arguments[a];
                        var o = r.apply(void 0, [t].concat(p(i)));
                        return o.displayName = rk(t, e), o
                    }
                },
                rz = rL(function(r, e) {
                    var t = rc(e);

                    function n(r) {
                        rm(this, n), s(e = rp(this, n, [r]), "intl", void 0), e.intl = new(ra()), e.translate = e.translate.bind(e);
                        var e, i = new ro.TranslationResourceProvider(e.intl),
                            a = t.map(function(r) {
                                return i.getTranslationResource(r)
                            });
                        return e.state = {
                            languageResources: i.mergeTranslationResources.apply(i, p(a))
                        }, e
                    }
                    return ry(n, v().Component), rF(n, [{
                        key: "translate",
                        value: function(r, e) {
                            return this.state.languageResources.get(r, e)
                        }
                    }, {
                        key: "render",
                        value: function() {
                            var e = this;
                            return (0, z.jsx)(r, d(l({}, this.props), {
                                translate: function(r, t) {
                                    return e.translate(r, t)
                                },
                                intl: this.intl
                            }))
                        }
                    }]), n
                }, "withTranslations"),
                rE = window.PropTypes,
                rM = t.n(rE),
                rw = t(611),
                rO = t.n(rw),
                rA = function(r, e) {
                    console.warn("The following exception has been caught with the captured component stack:"), console.group(), console.info("".concat(r)), console.info("".concat(e.componentStack)), console.groupEnd()
                },
                rP = rL(function(r) {
                    var e = function(e) {
                        function t(r) {
                            rm(this, t);
                            var e = rp(this, t, [r]),
                                n = e.props.showAppOnInit;
                            return e.state = {
                                isLoading: !n,
                                hasError: !1,
                                errorState: null
                            }, e.onLoadStart = e.onLoadStart.bind(e), e.onLoadEnd = e.onLoadEnd.bind(e), e.onError = e.onError.bind(e), e
                        }
                        return ry(t, e), rF(t, [{
                            key: "componentDidCatch",
                            value: function(r, e) {
                                rA(r, e)
                            }
                        }, {
                            key: "onLoadStart",
                            value: function() {
                                this.setState({
                                    isLoading: !0
                                })
                            }
                        }, {
                            key: "onLoadEnd",
                            value: function() {
                                this.setState({
                                    isLoading: !1
                                })
                            }
                        }, {
                            key: "onError",
                            value: function(r) {
                                this.setState({
                                    hasError: !0,
                                    errorState: r
                                })
                            }
                        }, {
                            key: "render",
                            value: function() {
                                var e, t, n = this.props,
                                    i = n.defaultMessage,
                                    a = n.errorStates,
                                    o = _(n, ["defaultMessage", "errorStates"]),
                                    g = this.state,
                                    u = g.isLoading,
                                    b = g.hasError,
                                    c = g.errorState;
                                b ? e = (0, z.jsx)("h3", {
                                    children: a[c] ? a[c] : i
                                }) : (e = (0, z.jsx)("span", {
                                    className: "spinner spinner-default"
                                }), t = (0, z.jsx)(r, d(l({}, o), {
                                    isLoading: u,
                                    hasError: b,
                                    errorState: c,
                                    onLoadStart: this.onLoadStart,
                                    onLoadEnd: this.onLoadEnd,
                                    onError: this.onError
                                })));
                                var s = b || u,
                                    S = rO()("component-status-container", {
                                        hidden: !s
                                    }),
                                    f = rO()("component-container", {
                                        hidden: s
                                    });
                                return (0, z.jsxs)("div", {
                                    className: "component-status",
                                    children: [(0, z.jsx)("div", {
                                        className: S,
                                        children: e
                                    }), (0, z.jsx)("div", {
                                        className: f,
                                        children: t
                                    })]
                                })
                            }
                        }], [{
                            key: "getDerivedStateFromError",
                            value: function() {
                                return {
                                    hasError: !0,
                                    errorState: null
                                }
                            }
                        }]), t
                    }(v().Component);
                    return e.defaultProps = {
                        showAppOnInit: !1,
                        defaultMessage: "",
                        errorStates: {}
                    }, e.propTypes = {
                        showAppOnInit: rM().bool,
                        defaultMessage: rM().string,
                        errorStates: rM().objectOf(rM().string)
                    }, e
                }, "withComponentStatus");

            function rT(r) {
                for (var e = arguments.length, t = Array(e > 1 ? e - 1 : 0), n = 1; n < e; n++) t[n - 1] = arguments[n];
                return function() {
                    for (var e = arguments.length, n = Array(e), i = 0; i < e; i++) n[i] = arguments[i];
                    return l({
                        type: r
                    }, t.reduce(function(r, e, t) {
                        return Object.assign(r, s({}, e, n[t]))
                    }, {}))
                }
            }
            var rW = function(r, e) {
                    var t = (0, m.useState)(r),
                        n = t[0],
                        i = t[1];
                    return (0, m.useEffect)(function() {
                        var t = setTimeout(function() {
                            i(r)
                        }, e);
                        return function() {
                            clearTimeout(t)
                        }
                    }, [r, e]), n
                },
                rI = function(r, e) {
                    var t = (0, m.useRef)(r);
                    (0, m.useEffect)(function() {
                        t.current = r
                    }, [r]), (0, m.useEffect)(function() {
                        if (null !== e) {
                            var r = setInterval(function() {
                                return t.current()
                            }, e);
                            return function() {
                                clearInterval(r)
                            }
                        }
                    }, [e])
                },
                rC = function(r, e) {
                    var t = function() {
                            if ("u" < typeof window) return e;
                            try {
                                var t = window.localStorage.getItem(r);
                                return t ? JSON.parse(t) : e
                            } catch (t) {
                                return console.warn("Error reading localStorage key “" + r + "”:", t), e
                            }
                        },
                        n = (0, m.useState)(t),
                        i = n[0],
                        a = n[1],
                        o = (0, m.useCallback)(function(e) {
                            "u" < typeof window && console.warn("Tried setting localStorage key “" + r + "” even though environment is not a client");
                            try {
                                var t = X(e, Function) ? e(i) : e;
                                window.localStorage.setItem(r, JSON.stringify(t)), a(t), window.dispatchEvent(new Event("local-storage"))
                            } catch (e) {
                                console.warn("Error setting localStorage key “" + r + "”:", e)
                            }
                        }, [r, i]);
                    return (0, m.useEffect)(function() {
                        a(t())
                    }, []), (0, m.useEffect)(function() {
                        var r = function() {
                            a(t())
                        };
                        return window.addEventListener("storage", r), window.addEventListener("local-storage", r),
                            function() {
                                window.removeEventListener("storage", r), window.removeEventListener("local-storage", r)
                            }
                    }, []), [i, o]
                },
                rR = function(r, e) {
                    (0, m.useEffect)(function() {
                        var t = function(t) {
                            r.every(function(r) {
                                return !(null == r ? void 0 : r.current)
                            }) || r.findIndex(function(r) {
                                var e;
                                return !!X(t.target, Node) && (null == (e = null == r ? void 0 : r.current) ? void 0 : e.contains(t.target))
                            }) > -1 || e(t)
                        };
                        return document.addEventListener("mousedown", t), document.addEventListener("touchstart", t),
                            function() {
                                document.removeEventListener("mousedown", t), document.removeEventListener("touchstart", t)
                            }
                    }, [r, e])
                },
                rD = function(r) {
                    var e = (0, m.useRef)();
                    return (0, m.useEffect)(function() {
                        e.current = r
                    }, [r]), e.current
                },
                rx = ["focus", "click", "hover", "scroll", "mouseover", "mouseenter", "mousedown", "dblclick", "keypress", "touchstart", "touchmove"],
                rH = ["blur"],
                rN = function() {
                    var r = (0, m.useState)(!1),
                        e = r[0],
                        t = r[1],
                        n = (0, m.useCallback)(function() {
                            t(!0)
                        }, []),
                        i = (0, m.useCallback)(function() {
                            t(!1)
                        }, []);
                    return (0, m.useEffect)(function() {
                        return rx.forEach(function(r) {
                                window.addEventListener(r, n)
                            }), rH.forEach(function(r) {
                                window.addEventListener(r, i)
                            }),
                            function() {
                                rx.forEach(function(r) {
                                    window.removeEventListener(r, n)
                                }), rH.forEach(function(r) {
                                    window.removeEventListener(r, i)
                                })
                            }
                    }, [n, i]), e
                },
                rG = function() {
                    var r = h((0, m.useState)(document.body.classList.contains("dark-theme")), 2),
                        e = r[0],
                        t = r[1];
                    return (0, m.useEffect)(function() {
                        var r = new MutationObserver(function() {
                            t(document.body.classList.contains("dark-theme"))
                        });
                        return r.observe(document.body, {
                                attributeFilter: ["class"]
                            }),
                            function() {
                                r.disconnect()
                            }
                    }, []), e ? "dark" : "light"
                },
                rj = t(982),
                rX = function() {
                    var r = rG();
                    return (0, m.useMemo)(function() {
                        return "dark" === r ? rj.FoundationDark : rj.FoundationLight
                    }, [r])
                },
                rY = "10.50.0",
                rq = globalThis;

            function rU() {
                return rK(rq), rq
            }

            function rK(r) {
                var e = r.__SENTRY__ = r.__SENTRY__ || {};
                return e.version = e.version || rY, e[rY] = e[rY] || {}
            }

            function rV(r, e) {
                var t = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : rq,
                    n = t.__SENTRY__ = t.__SENTRY__ || {},
                    i = n[rY] = n[rY] || {};
                return i[r] || (i[r] = e())
            }
            var rJ = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__;

            function rQ(r) {
                if (void 0 !== n) return n ? n(r) : r();
                var e = Symbol.for("__SENTRY_SAFE_RANDOM_ID_WRAPPER__");
                return e in rq && "function" == typeof rq[e] ? (n = rq[e])(r) : (n = null, r())
            }

            function r$() {
                return rQ(function() {
                    return Math.random()
                })
            }

            function rZ() {
                var r = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : rq.crypto || rq.msCrypto;
                try {
                    if (null == r ? void 0 : r.randomUUID) return rQ(function() {
                        return r.randomUUID()
                    }).replace(/-/g, "")
                } catch (r) {}
                return i || (i = "10000000100040008000100000000000"), i.replace(/[018]/g, function(r) {
                    return (r ^ (15 & 16 * r$()) >> r / 4).toString(16)
                })
            }

            function r0() {
                return rQ(function() {
                    return Date.now()
                }) / 1e3
            }
            var r2 = {};

            function r1(r) {
                if (!("console" in rq)) return r();
                var e = rq.console,
                    t = {},
                    n = Object.keys(r2);
                n.forEach(function(r) {
                    var n = r2[r];
                    t[r] = e[r], e[r] = n
                });
                try {
                    return r()
                } finally {
                    n.forEach(function(r) {
                        e[r] = t[r]
                    })
                }
            }

            function r5(r) {
                for (var e = arguments.length, t = Array(e > 1 ? e - 1 : 0), n = 1; n < e; n++) t[n - 1] = arguments[n];
                rJ && function() {
                    return rJ ? rV("loggerSettings", function() {
                        return {
                            enabled: !1
                        }
                    }) : {
                        enabled: !1
                    }
                }().enabled && r1(function() {
                    var e;
                    (e = rq.console)[r].apply(e, ["".concat("Sentry Logger ", "[").concat(r, "]:")].concat(p(t)))
                })
            }
            var r4 = function() {
                    for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                    r5.apply(void 0, ["log"].concat(p(e)))
                },
                r7 = function() {
                    for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                    r5.apply(void 0, ["warn"].concat(p(e)))
                },
                r3 = function() {
                    for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                    r5.apply(void 0, ["error"].concat(p(e)))
                },
                r8 = Object.prototype.toString,
                r9 = "_sentrySpan";

            function r6(r, e) {
                if (e) try {
                    Object.defineProperty(r, r9, {
                        value: e,
                        writable: !0,
                        configurable: !0
                    })
                } catch (e) {
                    rJ && r4('Failed to add non-enumerable property "'.concat(r9, '" to object'), r)
                } else delete r[r9]
            }
            var er = function() {
                    function r() {
                        rm(this, r), this._notifyingListeners = !1, this._scopeListeners = [], this._eventProcessors = [], this._breadcrumbs = [], this._attachments = [], this._user = {}, this._tags = {}, this._attributes = {}, this._extra = {}, this._contexts = {}, this._sdkProcessingMetadata = {}, this._propagationContext = {
                            traceId: rZ(),
                            sampleRand: r$()
                        }
                    }
                    return rF(r, [{
                        key: "clone",
                        value: function() {
                            var e = new r;
                            return e._breadcrumbs = p(this._breadcrumbs), e._tags = l({}, this._tags), e._attributes = l({}, this._attributes), e._extra = l({}, this._extra), e._contexts = l({}, this._contexts), this._contexts.flags && (e._contexts.flags = {
                                values: p(this._contexts.flags.values)
                            }), e._user = this._user, e._level = this._level, e._session = this._session, e._transactionName = this._transactionName, e._fingerprint = this._fingerprint, e._eventProcessors = p(this._eventProcessors), e._attachments = p(this._attachments), e._sdkProcessingMetadata = l({}, this._sdkProcessingMetadata), e._propagationContext = l({}, this._propagationContext), e._client = this._client, e._lastEventId = this._lastEventId, e._conversationId = this._conversationId, r6(e, this[r9]), e
                        }
                    }, {
                        key: "setClient",
                        value: function(r) {
                            this._client = r
                        }
                    }, {
                        key: "setLastEventId",
                        value: function(r) {
                            this._lastEventId = r
                        }
                    }, {
                        key: "getClient",
                        value: function() {
                            return this._client
                        }
                    }, {
                        key: "lastEventId",
                        value: function() {
                            return this._lastEventId
                        }
                    }, {
                        key: "addScopeListener",
                        value: function(r) {
                            this._scopeListeners.push(r)
                        }
                    }, {
                        key: "addEventProcessor",
                        value: function(r) {
                            return this._eventProcessors.push(r), this
                        }
                    }, {
                        key: "setUser",
                        value: function(r) {
                            return this._user = r || {
                                email: void 0,
                                id: void 0,
                                ip_address: void 0,
                                username: void 0
                            }, this._session && function(r) {
                                var e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                                if (e.user && (!r.ipAddress && e.user.ip_address && (r.ipAddress = e.user.ip_address), r.did || e.did || (r.did = e.user.id || e.user.email || e.user.username)), r.timestamp = e.timestamp || (null != a ? a : a = function() {
                                        var r = rq.performance;
                                        if (!(null == r ? void 0 : r.now) || !r.timeOrigin) return r0;
                                        var e = r.timeOrigin;
                                        return function() {
                                            return (e + rQ(function() {
                                                return r.now()
                                            })) / 1e3
                                        }
                                    }())(), e.abnormal_mechanism && (r.abnormal_mechanism = e.abnormal_mechanism), e.ignoreDuration && (r.ignoreDuration = e.ignoreDuration), e.sid && (r.sid = 32 === e.sid.length ? e.sid : rZ()), void 0 !== e.init && (r.init = e.init), !r.did && e.did && (r.did = "".concat(e.did)), "number" == typeof e.started && (r.started = e.started), r.ignoreDuration) r.duration = void 0;
                                else if ("number" == typeof e.duration) r.duration = e.duration;
                                else {
                                    var t = r.timestamp - r.started;
                                    r.duration = t >= 0 ? t : 0
                                }
                                e.release && (r.release = e.release), e.environment && (r.environment = e.environment), !r.ipAddress && e.ipAddress && (r.ipAddress = e.ipAddress), !r.userAgent && e.userAgent && (r.userAgent = e.userAgent), "number" == typeof e.errors && (r.errors = e.errors), e.status && (r.status = e.status)
                            }(this._session, {
                                user: r
                            }), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getUser",
                        value: function() {
                            return this._user
                        }
                    }, {
                        key: "setConversationId",
                        value: function(r) {
                            return this._conversationId = r || void 0, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTags",
                        value: function(r) {
                            return this._tags = l({}, this._tags, r), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTag",
                        value: function(r, e) {
                            return this.setTags(s({}, r, e))
                        }
                    }, {
                        key: "setAttributes",
                        value: function(r) {
                            return this._attributes = l({}, this._attributes, r), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setAttribute",
                        value: function(r, e) {
                            return this.setAttributes(s({}, r, e))
                        }
                    }, {
                        key: "removeAttribute",
                        value: function(r) {
                            return r in this._attributes && (delete this._attributes[r], this._notifyScopeListeners()), this
                        }
                    }, {
                        key: "setExtras",
                        value: function(r) {
                            return this._extra = l({}, this._extra, r), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setExtra",
                        value: function(r, e) {
                            return this._extra = d(l({}, this._extra), s({}, r, e)), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setFingerprint",
                        value: function(r) {
                            return this._fingerprint = r, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setLevel",
                        value: function(r) {
                            return this._level = r, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTransactionName",
                        value: function(r) {
                            return this._transactionName = r, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setContext",
                        value: function(r, e) {
                            return null === e ? delete this._contexts[r] : this._contexts[r] = e, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setSession",
                        value: function(r) {
                            return r ? this._session = r : delete this._session, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getSession",
                        value: function() {
                            return this._session
                        }
                    }, {
                        key: "update",
                        value: function(e) {
                            if (!e) return this;
                            var t = "function" == typeof e ? e(this) : e,
                                n = (X(t, r) ? t.getScopeData() : r8.call(t) === "[object ".concat("Object", "]") ? e : void 0) || {},
                                i = n.tags,
                                a = n.attributes,
                                o = n.extra,
                                g = n.user,
                                u = n.contexts,
                                b = n.level,
                                c = n.fingerprint,
                                s = void 0 === c ? [] : c,
                                d = n.propagationContext,
                                _ = n.conversationId;
                            return this._tags = l({}, this._tags, i), this._attributes = l({}, this._attributes, a), this._extra = l({}, this._extra, o), this._contexts = l({}, this._contexts, u), g && Object.keys(g).length && (this._user = g), b && (this._level = b), s.length && (this._fingerprint = s), d && (this._propagationContext = d), _ && (this._conversationId = _), this
                        }
                    }, {
                        key: "clear",
                        value: function() {
                            return this._breadcrumbs = [], this._tags = {}, this._attributes = {}, this._extra = {}, this._user = {}, this._contexts = {}, this._level = void 0, this._transactionName = void 0, this._fingerprint = void 0, this._session = void 0, this._conversationId = void 0, r6(this, void 0), this._attachments = [], this.setPropagationContext({
                                traceId: rZ(),
                                sampleRand: r$()
                            }), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "addBreadcrumb",
                        value: function(r, e) {
                            var t, n = "number" == typeof e ? e : 100;
                            if (n <= 0) return this;
                            var i = d(l({
                                timestamp: r0()
                            }, r), {
                                message: r.message ? function(r) {
                                    var e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                                    return "string" != typeof r || 0 === e || r.length <= e ? r : "".concat(r.slice(0, e), "...")
                                }(r.message, 2048) : r.message
                            });
                            return this._breadcrumbs.push(i), this._breadcrumbs.length > n && (this._breadcrumbs = this._breadcrumbs.slice(-n), null == (t = this._client) || t.recordDroppedEvent("buffer_overflow", "log_item")), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getLastBreadcrumb",
                        value: function() {
                            return this._breadcrumbs[this._breadcrumbs.length - 1]
                        }
                    }, {
                        key: "clearBreadcrumbs",
                        value: function() {
                            return this._breadcrumbs = [], this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "addAttachment",
                        value: function(r) {
                            return this._attachments.push(r), this
                        }
                    }, {
                        key: "clearAttachments",
                        value: function() {
                            return this._attachments = [], this
                        }
                    }, {
                        key: "getScopeData",
                        value: function() {
                            return {
                                breadcrumbs: this._breadcrumbs,
                                attachments: this._attachments,
                                contexts: this._contexts,
                                tags: this._tags,
                                attributes: this._attributes,
                                extra: this._extra,
                                user: this._user,
                                level: this._level,
                                fingerprint: this._fingerprint || [],
                                eventProcessors: this._eventProcessors,
                                propagationContext: this._propagationContext,
                                sdkProcessingMetadata: this._sdkProcessingMetadata,
                                transactionName: this._transactionName,
                                span: this[r9],
                                conversationId: this._conversationId
                            }
                        }
                    }, {
                        key: "setSDKProcessingMetadata",
                        value: function(r) {
                            return this._sdkProcessingMetadata = function r(e, t) {
                                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 2;
                                if (!t || (void 0 === t ? "undefined" : (0, rh._)(t)) !== "object" || n <= 0) return t;
                                if (e && 0 === Object.keys(t).length) return e;
                                var i = l({}, e);
                                for (var a in t) Object.prototype.hasOwnProperty.call(t, a) && (i[a] = r(i[a], t[a], n - 1));
                                return i
                            }(this._sdkProcessingMetadata, r, 2), this
                        }
                    }, {
                        key: "setPropagationContext",
                        value: function(r) {
                            return this._propagationContext = r, this
                        }
                    }, {
                        key: "getPropagationContext",
                        value: function() {
                            return this._propagationContext
                        }
                    }, {
                        key: "captureException",
                        value: function(r, e) {
                            var t = (null == e ? void 0 : e.event_id) || rZ();
                            if (!this._client) return rJ && r7("No client configured on scope - will not capture exception!"), t;
                            var n = Error("Sentry syntheticException");
                            return this._client.captureException(r, d(l({
                                originalException: r,
                                syntheticException: n
                            }, e), {
                                event_id: t
                            }), this), t
                        }
                    }, {
                        key: "captureMessage",
                        value: function(r, e, t) {
                            var n, i = (null == t ? void 0 : t.event_id) || rZ();
                            if (!this._client) return rJ && r7("No client configured on scope - will not capture message!"), i;
                            var a = null != (n = null == t ? void 0 : t.syntheticException) ? n : Error(r);
                            return this._client.captureMessage(r, e, d(l({
                                originalException: r,
                                syntheticException: a
                            }, t), {
                                event_id: i
                            }), this), i
                        }
                    }, {
                        key: "captureEvent",
                        value: function(r, e) {
                            var t = r.event_id || (null == e ? void 0 : e.event_id) || rZ();
                            return this._client ? this._client.captureEvent(r, d(l({}, e), {
                                event_id: t
                            }), this) : rJ && r7("No client configured on scope - will not capture event!"), t
                        }
                    }, {
                        key: "_notifyScopeListeners",
                        value: function() {
                            var r = this;
                            this._notifyingListeners || (this._notifyingListeners = !0, this._scopeListeners.forEach(function(e) {
                                e(r)
                            }), this._notifyingListeners = !1)
                        }
                    }]), r
                }(),
                ee = function(r) {
                    return X(r, Promise) && !r[et]
                },
                et = Symbol("chained PromiseLike"),
                en = function(r, e, t) {
                    var n = r.then(function(r) {
                        return e(r), r
                    }, function(r) {
                        throw t(r), r
                    });
                    return ee(n) && ee(r) ? n : ei(r, n)
                },
                ei = function(r, e) {
                    var t = !1;
                    for (var n in r) ! function(n) {
                        if (!(n in e)) {
                            t = !0;
                            var i = r[n];
                            "function" == typeof i ? Object.defineProperty(e, n, {
                                value: function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    return i.apply(r, t)
                                },
                                enumerable: !0,
                                configurable: !0,
                                writable: !0
                            }) : e[n] = i
                        }
                    }(n);
                    return t && Object.assign(e, s({}, et, !0)), e
                },
                ea = function() {
                    function r(e, t) {
                        var n, i;
                        rm(this, r), n = e || new er, i = t || new er, this._stack = [{
                            scope: n
                        }], this._isolationScope = i
                    }
                    return rF(r, [{
                        key: "withScope",
                        value: function(r) {
                            var e, t, n = this,
                                i = this._pushScope();
                            try {
                                t = r(i)
                            } catch (r) {
                                throw this._popScope(), r
                            }
                            return (null == (e = t) ? void 0 : e.then) && "function" == typeof e.then ? en(t, function() {
                                return n._popScope()
                            }, function() {
                                return n._popScope()
                            }) : (this._popScope(), t)
                        }
                    }, {
                        key: "getClient",
                        value: function() {
                            return this.getStackTop().client
                        }
                    }, {
                        key: "getScope",
                        value: function() {
                            return this.getStackTop().scope
                        }
                    }, {
                        key: "getIsolationScope",
                        value: function() {
                            return this._isolationScope
                        }
                    }, {
                        key: "getStackTop",
                        value: function() {
                            return this._stack[this._stack.length - 1]
                        }
                    }, {
                        key: "_pushScope",
                        value: function() {
                            var r = this.getScope().clone();
                            return this._stack.push({
                                client: this.getClient(),
                                scope: r
                            }), r
                        }
                    }, {
                        key: "_popScope",
                        value: function() {
                            return !(this._stack.length <= 1) && !!this._stack.pop()
                        }
                    }]), r
                }();

            function eo() {
                var r = rK(rU());
                return r.stack = r.stack || new ea(rV("defaultCurrentScope", function() {
                    return new er
                }), rV("defaultIsolationScope", function() {
                    return new er
                }))
            }

            function eg(r) {
                return eo().withScope(r)
            }

            function eu(r, e) {
                var t = eo();
                return t.withScope(function() {
                    return t.getStackTop().scope = r, e(r)
                })
            }

            function eb(r) {
                return eo().withScope(function() {
                    return r(eo().getIsolationScope())
                })
            }

            function ec(r) {
                var e = rK(r);
                return e.acs ? e.acs : {
                    withIsolationScope: eb,
                    withScope: eg,
                    withSetScope: eu,
                    withSetIsolationScope: function(r, e) {
                        return eb(e)
                    },
                    getCurrentScope: function() {
                        return eo().getScope()
                    },
                    getIsolationScope: function() {
                        return eo().getIsolationScope()
                    }
                }
            }

            function es() {
                return ec(rU()).getCurrentScope()
            }

            function el() {
                for (var r = arguments.length, e = Array(r), t = 0; t < r; t++) e[t] = arguments[t];
                var n = ec(rU());
                if (2 === e.length) {
                    var i = h(e, 2),
                        a = i[0],
                        o = i[1];
                    return a ? n.withSetScope(a, o) : n.withScope(o)
                }
                return n.withScope(e[0])
            }

            function ed() {
                return es().getClient()
            }
            var e_ = ["user", "level", "extra", "contexts", "tags", "fingerprint", "propagationContext"],
                eS = /^(?:(\w+):)\/\/(?:(\w+)(?::(\w+)?)?@)((?:\[[:.%\w]+\]|[\w.-]+))(?::(\d+))?\/(.+)/;

            function ef(r) {
                return {
                    protocol: r.protocol,
                    publicKey: r.publicKey || "",
                    pass: r.pass || "",
                    host: r.host,
                    port: r.port || "",
                    path: r.path || "",
                    projectId: r.projectId
                }
            }
            var eh = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__;

            function ep() {
                var r = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    e = rq.document,
                    t = (null == e ? void 0 : e.head) || (null == e ? void 0 : e.body);
                if (!t) {
                    eh && r3("[showReportDialog] Global document not defined");
                    return
                }
                var n = es(),
                    i = ed(),
                    a = null == i ? void 0 : i.getDsn();
                if (!a) {
                    eh && r3("[showReportDialog] DSN not configured");
                    return
                }
                var o = d(l({}, r), {
                        user: l({}, n.getUser(), r.user),
                        eventId: r.eventId || ec(rU()).getIsolationScope().lastEventId()
                    }),
                    g = rq.document.createElement("script");
                g.async = !0, g.crossOrigin = "anonymous", g.src = function(r, e) {
                    var t, n, i = function(r) {
                        var e = "string" == typeof r ? function(r) {
                            var e = eS.exec(r);
                            if (!e) return void r1(function() {
                                console.error("Invalid Sentry Dsn: ".concat(r))
                            });
                            var t = h(e.slice(1), 6),
                                n = t[0],
                                i = t[1],
                                a = t[2],
                                o = t[3],
                                g = t[4],
                                u = t[5],
                                b = "",
                                c = void 0 === u ? "" : u,
                                s = c.split("/");
                            if (s.length > 1 && (b = s.slice(0, -1).join("/"), c = s.pop()), c) {
                                var l = c.match(/^\d+/);
                                l && (c = l[0])
                            }
                            return ef({
                                host: void 0 === o ? "" : o,
                                pass: void 0 === a ? "" : a,
                                path: b,
                                projectId: c,
                                port: void 0 === g ? "" : g,
                                protocol: n,
                                publicKey: i
                            })
                        }(r) : ef(r);
                        if (e && function(r) {
                                if (!rJ) return !0;
                                var e = r.port,
                                    t = r.projectId,
                                    n = r.protocol;
                                return !["protocol", "publicKey", "host", "projectId"].find(function(e) {
                                    return !r[e] && (r3("Invalid Sentry Dsn: ".concat(e, " missing")), !0)
                                }) && (t.match(/^\d+$/) ? "http" !== n && "https" !== n ? (r3("Invalid Sentry Dsn: Invalid protocol ".concat(n)), !1) : !(e && isNaN(parseInt(e, 10))) || (r3("Invalid Sentry Dsn: Invalid port ".concat(e)), !1) : (r3("Invalid Sentry Dsn: Invalid projectId ".concat(t)), !1))
                            }(e)) return e
                    }(r);
                    if (!i) return "";
                    var a = "".concat((t = i.protocol ? "".concat(i.protocol, ":") : "", n = i.port ? ":".concat(i.port) : "", "".concat(t, "//").concat(i.host).concat(n).concat(i.path ? "/".concat(i.path) : "", "/api/")), "embed/error-page/"),
                        o = "dsn=".concat(function(r) {
                            var e = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                                t = r.host,
                                n = r.path,
                                i = r.pass,
                                a = r.port,
                                o = r.projectId,
                                g = r.protocol,
                                u = r.publicKey;
                            return "".concat(g, "://").concat(u).concat(e && i ? ":".concat(i) : "") + "@".concat(t).concat(a ? ":".concat(a) : "", "/").concat(n ? "".concat(n, "/") : n).concat(o)
                        }(i));
                    for (var g in e)
                        if ("dsn" !== g && "onClose" !== g)
                            if ("user" === g) {
                                var u = e.user;
                                if (!u) continue;
                                u.name && (o += "&name=".concat(encodeURIComponent(u.name))), u.email && (o += "&email=".concat(encodeURIComponent(u.email)))
                            } else o += "&".concat(encodeURIComponent(g), "=").concat(encodeURIComponent(e[g]));
                    return "".concat(a, "?").concat(o)
                }(a, o);
                var u = o.onLoad,
                    b = o.onClose;
                if (u && (g.onload = u), b) {
                    var c = function(r) {
                        if ("__sentry_reportdialog_closed__" === r.data) try {
                            b()
                        } finally {
                            rq.removeEventListener("message", c)
                        }
                    };
                    rq.addEventListener("message", c)
                }
                t.appendChild(g)
            }
            var em = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
                ev = {
                    componentStack: null,
                    error: null,
                    eventId: null
                },
                eF = function(r) {
                    function e(r) {
                        rm(this, e), (t = rp(this, e, [r])).state = ev, t._openFallbackReportDialog = !0;
                        var t, n = ed();
                        return n && r.showDialog && (t._openFallbackReportDialog = !1, t._cleanupHook = n.on("afterSendEvent", function(e) {
                            !e.type && t._lastEventId && e.event_id === t._lastEventId && ep(d(l({}, r.dialogOptions), {
                                eventId: t._lastEventId
                            }))
                        })), t
                    }
                    return ry(e, r), rF(e, [{
                        key: "componentDidCatch",
                        value: function(r, e) {
                            var t = this,
                                n = e.componentStack,
                                i = this.props,
                                a = i.beforeCapture,
                                o = i.onError,
                                g = i.showDialog,
                                u = i.dialogOptions;
                            el(function(i) {
                                a && a(i, r, n);
                                var b = function(r, e, t) {
                                    var n = e.componentStack;
                                    if (null !== (i = m.version.match(/^([^.]+)/)) && parseInt(i[0]) >= 17 && function(r) {
                                            switch (r8.call(r)) {
                                                case "[object Error]":
                                                case "[object Exception]":
                                                case "[object DOMException]":
                                                case "[object WebAssembly.Exception]":
                                                    return !0;
                                                default:
                                                    var e = r,
                                                        t = Error;
                                                    try {
                                                        return X(e, t)
                                                    } catch (r) {
                                                        return !1
                                                    }
                                            }
                                        }(r) && n) {
                                        var i, a, o = Error(r.message);
                                        o.name = "React ErrorBoundary ".concat(r.name), o.stack = n, a = new WeakSet,
                                            function r(e, t) {
                                                if (!a.has(e)) {
                                                    if (e.cause) return a.add(e), r(e.cause, t);
                                                    e.cause = t
                                                }
                                            }(r, o)
                                    }
                                    return el(function(e) {
                                        return e.setContext("react", {
                                            componentStack: n
                                        }), es().captureException(r, function(r) {
                                            if (r) {
                                                var e;
                                                return X(e = r, er) || "function" == typeof e || Object.keys(r).some(function(r) {
                                                    return e_.includes(r)
                                                }) ? {
                                                    captureContext: r
                                                } : r
                                            }
                                        }(t))
                                    })
                                }(r, e, {
                                    mechanism: {
                                        handled: null != t.props.handled ? t.props.handled : !!t.props.fallback,
                                        type: "auto.function.react.error_boundary"
                                    }
                                });
                                o && o(r, n, b), g && (t._lastEventId = b, t._openFallbackReportDialog && ep(d(l({}, u), {
                                    eventId: b
                                }))), t.setState({
                                    error: r,
                                    componentStack: n,
                                    eventId: b
                                })
                            })
                        }
                    }, {
                        key: "componentDidMount",
                        value: function() {
                            var r = this.props.onMount;
                            r && r()
                        }
                    }, {
                        key: "componentWillUnmount",
                        value: function() {
                            var r = this.state,
                                e = r.error,
                                t = r.componentStack,
                                n = r.eventId,
                                i = this.props.onUnmount;
                            i && (this.state === ev ? i(null, null, null) : i(e, t, n)), this._cleanupHook && (this._cleanupHook(), this._cleanupHook = void 0)
                        }
                    }, {
                        key: "resetErrorBoundary",
                        value: function() {
                            var r = this.props.onReset,
                                e = this.state,
                                t = e.error,
                                n = e.componentStack,
                                i = e.eventId;
                            r && r(t, n, i), this.setState(ev)
                        }
                    }, {
                        key: "render",
                        value: function() {
                            var r = this,
                                e = this.props,
                                t = e.fallback,
                                n = e.children,
                                i = this.state;
                            if (null === i.componentStack) return "function" == typeof n ? n() : n;
                            var a = "function" == typeof t ? m.createElement(t, {
                                error: i.error,
                                componentStack: i.componentStack,
                                resetError: function() {
                                    return r.resetErrorBoundary()
                                },
                                eventId: i.eventId
                            }) : t;
                            return m.isValidElement(a) ? a : (t && em && r7("fallback did not produce a valid ReactElement"), null)
                        }
                    }]), e
                }(m.Component),
                eB = function(r, e) {
                    var t;
                    console.error(r, e), null == (t = "u" < typeof window ? void 0 : window.Sentry) || t.captureException(r, e ? {
                        extra: e
                    } : void 0)
                },
                ey = function(r, e, t, n, i) {
                    e || eB(Error("renderWithErrorBoundary was given no container.")), (0, B.render)((0, z.jsx)(eF, {
                        fallback: n,
                        onError: i,
                        children: r
                    }), e, t)
                },
                ek = new rn.QueryClient({
                    defaultOptions: {
                        queries: {
                            retry: !1,
                            refetchOnMount: !1,
                            refetchOnWindowFocus: !1,
                            refetchOnReconnect: !1
                        }
                    }
                });
            rt(["Roblox", "core-scripts", "react"], b), rt("ReactUtilities", l({}, c)), rt(["RadixUI", "react-dismissable-layer"], o), rt(["RadixUI", "react-focus-guards"], g), rt(["RadixUI", "react-focus-scope"], u)
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ReactUtilities");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/reactUtilities-db07bff6191ca269.js.map