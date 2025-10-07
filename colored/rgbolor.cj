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

// RGB 颜色 
public struct RGBColor {
    public let R: Int64
    public let G: Int64
    public let B: Int64
    public init(r: Int64, g: Int64, b: Int64) {
        this.R = r
        this.G = g
        this.B = b
    }
}
