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

public class ColorStyle {
    // 前景色
    public var Color: String = ''
    // 背景色
    public var OnColor: String = ''

    // 加粗
    public var Bold = false

    // 变暗
    public var Dimmed = false

    // 斜体
    public var Italic = false

    // 下划线
    public var Underline = false
    public var Blink = false
    public var Reversed = false

    public var Hidden = false

    public var Strikethrough = false
    public init() {
    }
    public init(color: RGBColor) {
        this.Color = "38;2;${color.R};${color.G};${color.B}"
    }
    public init(color: RGBColor, onColor: RGBColor) {
       this.Color = "38;2;${color.R};${color.G};${color.B}"
           this.OnColor = "48;2;${onColor.R};${onColor.G};${onColor.B}"
    }
    public init(color: RGBColor, onColor: RGBColor, bold: Bool) {
     this.Color = "38;2;${color.R};${color.G};${color.B}"
              this.OnColor = "48;2;${onColor.R};${onColor.G};${onColor.B}"
        this.Bold = bold
    }
    public init(color: RGBColor, onColor: RGBColor, bold: Bool, italic: Bool) {
        this.Color = "38;2;${color.R};${color.G};${color.B}"
          this.OnColor = "48;2;${onColor.R};${onColor.G};${onColor.B}"
        this.Bold = bold
        this.Italic = italic
    }
    public init(color: RGBColor, onColor: RGBColor, bold: Bool, italic: Bool, underline: Bool) {
       this.Color = "38;2;${color.R};${color.G};${color.B}"
               this.OnColor = "48;2;${onColor.R};${onColor.G};${onColor.B}"
        this.Bold = bold
        this.Italic = italic
        this.Underline = underline
    }
    public init(color: RGBColor, onColor: RGBColor, bold: Bool, italic: Bool, underline: Bool, strikethrough: Bool) {
     this.Color = "38;2;${color.R};${color.G};${color.B}"
        this.OnColor = "48;2;${onColor.R};${onColor.G};${onColor.B}"
        this.Bold = bold
        this.Italic = italic
        this.Underline = underline
        this.Strikethrough = strikethrough
    }
}
