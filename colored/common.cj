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

import std.collection.*
import std.regex.* 

// hex 转RGB
public func hexToRgb(hex:String):(Int,Int,Int){
    
    var str = nomarlHex(hex)
    if(str.isEmpty()){
        return (-1,-1,-1)
    }
    let reg = Regex('^[A-F0-9]{6}$')  
    let check = match( reg.matches(str)){  
        // 如果匹配不到则返回-1
        case None =>  -1
        case _ => 0
     }
     if(check == -1){
        return (-1,-1,-1)
     }
    let runeArray = str.toRuneArray()
    var r = 0
    var g = 0
    var b = 0

    r = runeToInt(runeArray[0])*16 + runeToInt(runeArray[1])
    g = runeToInt(runeArray[2])*16 + runeToInt(runeArray[3])
    b = runeToInt(runeArray[4])*16 + runeToInt(runeArray[5]) 
    return (r,g,b)
}

// 规范化hex
public func nomarlHex(hex:String) : String{
    if(hex.isEmpty()){
        return hex
    }
    // 转换为大写
    var str = hex.toAsciiUpper() 
    if(!str.isEmpty() && str.startsWith('#')){
        // trimLeft -> trimStart   cangjie 版本 0.55.3
        str = str.trimLeft('#')
    }
    if(str.size != 3 && str.size != 6){
        return ''
    }

    if(str.size == 3){
        var strR = str.runes()
        var newArray = ArrayList<Rune>(6) 
        for (r in strR) {
            newArray.append(r)
            newArray.append(r)
        }
        str = String(newArray)
    }
    return str
} 
func  runeToInt(r : Rune):Int{
    var result = -1
    match(r)
    {
        case r'0' => result = 0
        case r'1' => result = 1
        case r'2' => result = 2
        case r'3' => result = 3
        case r'4' => result = 4
        case r'5' => result = 5
        case r'6' => result = 6
        case r'7' => result = 7
        case r'8' => result = 8
        case r'9' => result = 9
        case r'A' => result = 10
        case r'B' => result = 11
        case r'C' => result = 12
        case r'D' => result = 13
        case r'E' => result = 14
        case r'F' => result = 15
        case _ => result = -1

    }
        return result
}