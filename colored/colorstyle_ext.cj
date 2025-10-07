/*
 * Copyright 2024 汤瑞新, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package calendar_colour.colored

public interface IColorStyleExt {
    func hexcolor(hex: String): ColorStyle
    func truecolor(color: RGBColor): ColorStyle
    func truecolor(r: Int, g: Int, b: Int): ColorStyle

    func on_hexcolor(hex: String): ColorStyle
    func on_truecolor(color: RGBColor): ColorStyle
    func on_truecolor(r: Int, g: Int, b: Int): ColorStyle

    func bold(): ColorStyle
    func un_bold(): ColorStyle

    func dimmed(): ColorStyle
    func un_dimmed(): ColorStyle

    func italic(): ColorStyle
    func un_italic(): ColorStyle

    func underline(): ColorStyle
    func un_underline(): ColorStyle

    func reversed(): ColorStyle
    func un_reversed(): ColorStyle

    func hidden(): ColorStyle
    func un_hidden(): ColorStyle

    func blink(): ColorStyle
    func un_blink(): ColorStyle

    func strikethrough(): ColorStyle
    func un_strikethrough(): ColorStyle
    // 黑色
    func on_black(): ColorStyle
    func black(): ColorStyle
    // 红色
    func on_red(): ColorStyle
    func red(): ColorStyle
    // 绿色
    func on_green(): ColorStyle
    func green(): ColorStyle
    // 黄色
    func on_yellow(): ColorStyle
    func yellow(): ColorStyle
    // 蓝色
    func on_blue(): ColorStyle
    func blue(): ColorStyle
    // 洋红
    func on_magenta(): ColorStyle
    func magenta(): ColorStyle
    // 青色 
    func on_cyan(): ColorStyle
    func cyan(): ColorStyle
    // 白色
    func on_white(): ColorStyle
    func white(): ColorStyle
    func bright_black(): ColorStyle
    func bright_red(): ColorStyle
    func bright_green(): ColorStyle
    func bright_yellow(): ColorStyle
    func bright_blue(): ColorStyle
    func bright_magenta(): ColorStyle
    func bright_cyan(): ColorStyle
    func bright_white(): ColorStyle
    func on_bright_black(): ColorStyle
    func on_bright_red(): ColorStyle
    func on_bright_green(): ColorStyle
    func on_bright_yellow(): ColorStyle
    func on_bright_blue(): ColorStyle
    func on_bright_magenta(): ColorStyle
    func on_bright_cyan(): ColorStyle
    func on_bright_white(): ColorStyle

    func fmt(str: String): String
    func toString(): String
}

extend ColorStyle <: IColorStyleExt {
    public func hexcolor(hex: String): ColorStyle {
        var (r, g, b) = hexToRgb(hex)
        return this.truecolor(r, g, b)
    }
    public func truecolor(color: RGBColor): ColorStyle {
        return this.truecolor(color.R, color.G, color.B)
    }
    public func truecolor(r: Int, g: Int, b: Int): ColorStyle {
        if (r >= 0 && r <= 255 && g >= 0 && g <= 255 && b >= 0 && b <= 255) {
            this.Color = "38;2;${r};${g};${b}"
        } else {
            this.Color = ""
        }
        return this
    }
    public func on_hexcolor(hex: String): ColorStyle {
        var (r, g, b) = hexToRgb(hex)
        return this.on_truecolor(r, g, b)
    }
    public func on_truecolor(color: RGBColor): ColorStyle {
        return this.on_truecolor(color.R, color.G, color.B)
    }
    public func on_truecolor(r: Int, g: Int, b: Int): ColorStyle {
        if (r >= 0 && r <= 255 && g >= 0 && g <= 255 && b >= 0 && b <= 255) {
            this.OnColor = "48;2;${r};${g};${b}"
        } else {
            this.OnColor = ""
        }
        return this
    }
    public func bold(): ColorStyle {
        this.Bold = true
        return this
    }
    public func un_bold(): ColorStyle {
        this.Bold = false
        return this
    }

    public func dimmed(): ColorStyle {
        this.Dimmed = true
        return this
    }
    public func un_dimmed(): ColorStyle {
        this.Dimmed = false
        return this
    }

    public func italic(): ColorStyle {
        this.Italic = true
        return this
    }
    public func un_italic(): ColorStyle {
        this.Italic = false
        return this
    }

    public func underline(): ColorStyle {
        this.Underline = true
        return this
    }
    public func un_underline(): ColorStyle {
        this.Underline = false
        return this
    }

    public func reversed(): ColorStyle {
        this.Reversed = true
        return this
    }
    public func un_reversed(): ColorStyle {
        this.Reversed = false
        return this
    }

    public func hidden(): ColorStyle {
        this.Hidden = true
        return this
    }
    public func un_hidden(): ColorStyle {
        this.Hidden = false
        return this
    }
    public func blink(): ColorStyle {
        this.Blink = true
        return this
    }
    public func un_blink(): ColorStyle {
        this.Blink = false
        return this
    }
    public func strikethrough(): ColorStyle {
        this.Strikethrough = true
        return this
    }
    public func un_strikethrough(): ColorStyle {
        this.Strikethrough = false
        return this
    }
    // 黑色
    public func on_black(): ColorStyle {
        this.OnColor = "40"
        return this
    }
    public func black(): ColorStyle {
        this.Color = "30"
        return this
    }

    // 红色
    public func on_red(): ColorStyle {
        this.OnColor = "41"
        return this
    }
    public func red(): ColorStyle {
        this.Color = "31"
        return this
    }

    // 绿色
    public func on_green(): ColorStyle {
        this.OnColor = "42"
        return this
    }
    public func green(): ColorStyle {
        this.Color = "32"
        return this
    }

    // 黄色
    public func on_yellow(): ColorStyle {
        this.OnColor = "43"
        return this
    }
    public func yellow(): ColorStyle {
        this.Color = "33"
        return this
    }

    // 蓝色
    public func on_blue(): ColorStyle {
        this.OnColor = "44"
        return this
    }
    public func blue(): ColorStyle {
        this.Color = "34"
        return this
    }

    // 洋红
    public func on_magenta(): ColorStyle {
        this.OnColor = "45"
        return this
    }
    public func magenta(): ColorStyle {
        this.Color = "35"
        return this
    }

    // 青色 
    public func on_cyan(): ColorStyle {
        this.OnColor = "46"
        return this
    }
    public func cyan(): ColorStyle {
        this.Color = "36"
        return this
    }

    // 白色
    public func on_white(): ColorStyle {
        this.OnColor = "47"
        return this
    }
    public func white(): ColorStyle {
        this.Color = "37"
        return this
    }

    public func bright_black(): ColorStyle {
        this.Color = "90"
        return this
    }
    public func bright_red(): ColorStyle {
        this.Color = "91"
        return this
    }
    public func bright_green(): ColorStyle {
        this.Color = "92"
        return this
    }
    public func bright_yellow(): ColorStyle {
        this.Color = "93"
        return this
    }
    public func bright_blue(): ColorStyle {
        this.Color = "94"
        return this
    }
    public func bright_magenta(): ColorStyle {
        this.Color = "95"
        return this
    }
    public func bright_cyan(): ColorStyle {
        this.Color = "96"
        return this
    }
    public func bright_white(): ColorStyle {
        this.Color = "97"
        return this
    }

    public func on_bright_black(): ColorStyle {
        this.OnColor = "100"
        return this
    }
    public func on_bright_red(): ColorStyle {
        this.OnColor = "101"
        return this
    }
    public func on_bright_green(): ColorStyle {
        this.OnColor = "102"
        return this
    }
    public func on_bright_yellow(): ColorStyle {
        this.OnColor = "103"
        return this
    }
    public func on_bright_blue(): ColorStyle {
        this.OnColor = "104"
        return this
    }
    public func on_bright_magenta(): ColorStyle {
        this.OnColor = "105"
        return this
    }
    public func on_bright_cyan(): ColorStyle {
        this.OnColor = "106"
        return this
    }
    public func on_bright_white(): ColorStyle {
        this.OnColor = "107"
        return this
    }

    public func toString(): String {
        var sb = StringBuilder()
        if (!this.Color.isEmpty()) {
            sb.append(this.Color)
            sb.append(';')
        }
        if (!this.OnColor.isEmpty()) {
            sb.append(this.OnColor)
            sb.append(';')
        }
        if (this.Bold) {
            sb.append('1;')
        }
        if (this.Dimmed) {
            sb.append('2;')
        }
        if (this.Italic) {
            sb.append('3;')
        }
        if (this.Underline) {
            sb.append('4;')
        }
        if (this.Blink) {
            sb.append('5;')
        }
        if (this.Reversed) {
            sb.append('7;')
        }
        if (this.Hidden) {
            sb.append('8;')
        }

        if (this.Strikethrough) {
            sb.append('9;')
        }
         // trimRight -> trimEnd   cangjie 版本 0.55.3
        return sb.toString().trimRight(';')
    }

    public func fmt(str: String): String {
        str.style(this)
    }
}
