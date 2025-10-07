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

public interface IColor {
    func style(colorstyle: ColorStyle): String
    func hexcolor(hex: String): String
    func on_hexcolor(hex: String): String

    func truecolor(color: RGBColor): String
    func on_truecolor(color: RGBColor): String

    func truecolor(r: Int, g: Int, b: Int): String
    func on_truecolor(r: Int, g: Int, b: Int): String

    // 黑色
    func on_black(): String
    func black(): String

    // 红色
    func on_red(): String
    func red(): String

    // 绿色
    func on_green(): String
    func green(): String

    // 黄色
    func on_yellow(): String
    func yellow(): String

    // 蓝色
    func on_blue(): String
    func blue(): String

    // 洋红
    func on_magenta(): String
    func magenta(): String

    // 青色	
    func on_cyan(): String
    func cyan(): String

    // 白色
    func on_white(): String
    func white(): String

    func bright_black(): String
    func bright_red(): String
    func bright_green(): String
    func bright_yellow(): String
    func bright_blue(): String
    func bright_magenta(): String
    func bright_cyan(): String
    func bright_white(): String
    func on_bright_black(): String
    func on_bright_red(): String
    func on_bright_green(): String
    func on_bright_yellow(): String
    func on_bright_blue(): String
    func on_bright_magenta(): String
    func on_bright_cyan(): String
    func on_bright_white(): String

    func bold(): String
    func dimmed(): String
    func italic(): String
    func underline(): String
    /*
     * 闪烁
     */
    func blink(): String

    /*
     * 颠倒
     */
    func reversed(): String
    /*
     * 隐藏
     */
    func hidden(): String

    /*
     * 删除线
     */
    func strikethrough(): String
}

const ResetSet = "\u{1b}[0m"
const StartSet = "\u{1b}["

public struct Colored {
    // 黑色
    public static let OnBlack = "${StartSet}40m"
    public static let Black = "${StartSet}30m"

    // 红色
    public static let OnRed = "${StartSet}41m"
    public static let Red = "${StartSet}31m"

    // 绿色
    public static let OnGreen = "${StartSet}42m"
    public static let Green = "${StartSet}32m"

    // 黄色
    public static let OnYellow = "${StartSet}43m"
    public static let Yellow = "${StartSet}33m"

    // 蓝色
    public static let OnBlue = "${StartSet}44m"
    public static let Blue = "${StartSet}34m"

    // 洋红
    public static let OnMagenta = "${StartSet}45m"
    public static let Magenta = "${StartSet}35m"

    // 青色	
    public static let OnCyan = "${StartSet}46m"
    public static let Cyan = "${StartSet}36m"

    // 白色
    public static let OnWhite = "${StartSet}47m"
    public static let White = "${StartSet}37m"

    public static let BrightBlack = "${StartSet}90m"
    public static let BrightRed = "${StartSet}91m"
    public static let BrightGreen = "${StartSet}92m"
    public static let BrightYellow = "${StartSet}93m"
    public static let BrightBlue = "${StartSet}94m"
    public static let BrightMagenta = "${StartSet}95m"
    public static let BrightCyan = "${StartSet}96m"
    public static let BrightWhite = "${StartSet}97m"

    public static let OnBrightBlack = "100m"
    public static let OnBrightRed = "${StartSet}101m"
    public static let OnBrightGreen = "${StartSet}102m"
    public static let OnBrightYellow = "${StartSet}103m"
    public static let OnBrightBlue = "${StartSet}104m"
    public static let OnBrightMagenta = "${StartSet}105m"
    public static let OnBrightCyan = "${StartSet}106m"
    public static let OnBrightWhite = "${StartSet}107m"

    // 重置
    public static let Reset = "${ResetSet}"
}

extend String <: IColor {
    public func style(colorstyle: ColorStyle): String{
        var sty = colorstyle.toString()
        if(sty.isEmpty()){
            return this
        }
        else{
            "${StartSet}${sty}m${this}${ResetSet}"
        }
    }
    // hex 格式颜色
    public func hexcolor(hex: String): String {
        let (r, g, b) = hexToRgb(hex)
        if (r == -1) {
            return this
        } else {
            return truecolor(r, g, b)
        }
    }
    // hex 格式颜色
    public func on_hexcolor(hex: String): String {
        let (r, g, b) = hexToRgb(hex)
        if (r == -1) {
            return this
        } else {
            return on_truecolor(r, g, b)
        }
    }
    public func truecolor(color: RGBColor): String {
        return truecolor(color.R, color.G, color.B)
    }
    public func on_truecolor(color: RGBColor): String {
        return on_truecolor(color.R, color.G, color.B)
    }
    public func truecolor(r: Int, g: Int, b: Int): String {
        "${StartSet}38;2;${r};${g};${b}m${this}${ResetSet}"
    }
    public func on_truecolor(r: Int, g: Int, b: Int): String {
        "${StartSet}48;2;${r};${g};${b}m${this}${ResetSet}"
    }
    // 黑色
    public func on_black(): String {
        "${Colored.OnBlack}${this}${ResetSet}"
    }
    public func black(): String {
        "${Colored.Black}${this}${ResetSet}"
    }

    /*
     * 背景色红色
     */
    public func on_red(): String {
        "${Colored.OnRed}${this}${ResetSet}"
    }
    /*
     * 前景色红色
     */
    public func red(): String {
        "${Colored.Red}${this}${ResetSet}"
    }

    // 绿色
    public func on_green(): String {
        "${Colored.OnGreen}${this}${ResetSet}"
    }
    public func green(): String {
        "${Colored.Green}${this}${ResetSet}"
    }

    // 黄色
    public func on_yellow(): String {
        "${Colored.OnYellow}${this}${ResetSet}"
    }
    public func yellow(): String {
        "${Colored.Yellow}${this}${ResetSet}"
    }

    // 蓝色
    public func on_blue(): String {
        "${Colored.OnBlue}${this}${ResetSet}"
    }
    public func blue(): String {
        "${Colored.Blue}${this}${ResetSet}"
    }

    // 洋红
    public func on_magenta(): String {
        "${Colored.OnMagenta}${this}${ResetSet}"
    }
    public func magenta(): String {
        "${Colored.Magenta}${this}${ResetSet}"
    }

    // 青色	
    public func on_cyan(): String {
        "${Colored.OnCyan}${this}${ResetSet}"
    }
    public func cyan(): String {
        "${Colored.Cyan}${this}${ResetSet}"
    }

    // 白色
    public func on_white(): String {
        "${Colored.OnWhite}${this}${ResetSet}"
    }
    public func white(): String {
        "${Colored.White}${this}${ResetSet}"
    }
    /*
     * 加粗
     */
    public func bold(): String {
        "${StartSet}1m${this}${ResetSet}"
    }

    /*
     * 变暗
     */
    public func dimmed(): String {
        "${StartSet}2m${this}${ResetSet}"
    }

    /*
     *
     */
    public func italic(): String {
        "${StartSet}3m${this}${ResetSet}"
    }
    /*
     * 下划线
     */
    public func underline(): String {
        "${StartSet}4m${this}${ResetSet}"
    }
    /*
     * 闪烁
     */
    public func blink(): String {
        "${StartSet}5m${this}${ResetSet}"
    }

    public func bright_black(): String {
        "${Colored.BrightBlack}${this}${ResetSet}"
    }
    public func bright_red(): String {
        "${Colored.BrightRed}${this}${ResetSet}"
    }
    public func bright_green(): String {
        "${Colored.BrightGreen}${this}${ResetSet}"
    }
    public func bright_yellow(): String {
        "${Colored.BrightYellow}${this}${ResetSet}"
    }
    public func bright_blue(): String {
        "${Colored.BrightBlue}${this}${ResetSet}"
    }
    public func bright_magenta(): String {
        "${Colored.BrightMagenta}${this}${ResetSet}"
    }
    public func bright_cyan(): String {
        "${Colored.BrightCyan}${this}${ResetSet}"
    }
    public func bright_white(): String {
        "${Colored.BrightWhite}${this}${ResetSet}"
    }
    public func on_bright_black(): String {
        "${Colored.OnBrightBlack}${this}${ResetSet}"
    }
    public func on_bright_red(): String {
        "${Colored.OnBrightRed}${this}${ResetSet}"
    }
    public func on_bright_green(): String {
        "${Colored.OnBrightGreen}${this}${ResetSet}"
    }
    public func on_bright_yellow(): String {
        "${Colored.OnBrightYellow}${this}${ResetSet}"
    }
    public func on_bright_blue(): String {
        "${Colored.BrightBlue}${this}${ResetSet}"
    }
    public func on_bright_magenta(): String {
        "${Colored.OnBrightMagenta}${this}${ResetSet}"
    }
    public func on_bright_cyan(): String {
        "${Colored.OnBrightCyan}${this}${ResetSet}"
    }
    public func on_bright_white(): String {
        "${Colored.OnBrightWhite}${this}${ResetSet}"
    }
    /*
     * 颠倒
     */
    public func reversed(): String {
        "${StartSet}7m${this}${ResetSet}"
    }
    /*
     * 隐藏
     */
    public func hidden(): String {
        "${StartSet}8m${this}${ResetSet}"
    }

    /*
     * 删除线
     */
    public func strikethrough(): String {
        "${StartSet}9m${this}${ResetSet}"
    }
}
