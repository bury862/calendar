package calendar_colour
import calendar_colour.colored.*
//超级万年历


import std.console.*
import std.convert.*
import std.math.*
import std.io.*
import std.time.*
foreign func SetConsoleOutputCP(wCodePageID: UInt32): Bool
/*主函数
1.主页面，菜单栏，当前时间，字体颜色：输出，GetCurTime(),SetConsoleTextAttribute()
Switch case
2.cese1:输入公历，查询农历，打印月历、天干地支、节气、本月节气日期
3.case2:输入农历，查询公历，显示公历日期GetGre()
4.case3:显示月历，输入年、月，打印月历
5.case4:查询某天距今天的天数：计算
6.case5:查询距今天相应天数的日期：计算前、后
7.case6:显示二十四节气：输入查询年份，输出一年的节气日期
8.cese7:显示节日，1公历，输入月份，输出当月节日日期，
2农历，输出一年的节日日期
*/
//设置基准日期
let BASE_YEAR =1840
let BASE_MONTH =1
let BASE_DAY =25
let BASE_WEEKDAY_INDEX= 5//星期六 

let BASE_LUNAR_YEAR =1840
let BASE_LUNAR_MONTH =1
let BASE_LUNAR_DAY =1
let BASE_TIANGAN_INDEX =6 //庚
let  BASE_DIZHI_INDEX =0 //子

/* 
农历数据表
农历分大小月，大月30天，小月29天，但一年中哪个月为大月，哪个月为小月，是无规律的。
农历每十年有4个闰年，但哪一年为闰年也是不确定的。
而闰月中，哪个闰月为大月，哪个为小月也是不确定的。

下面共26行，每行10个数据。每个数据代表一年，从阳历1840.1.25日起，为第一个数据年的开始，即阳历1840.1.25＝农历0.1.1。
200个数据可推200年的农历，因此目前最大只能推算到2100年

对于每一个数据项，5个十六进制数 = 20个二进制位
前4位，即0在这一年是闰年时才有意义，它代表这年闰月的大小月，为1则闰大月，为0则闰小月。
中间12位，即4bd，每位代表一个月，为1则为大月，为0则为小月。
最后4位，即8，代表这一年的闰月月份，为0则不闰。首4位要与末4位搭配使用。
 */
let lunarInfo= [
    0x0A570, 0x14553, 0x0D2A0, 0x1E8A7, 0x0D550, 0x05AA0, 0x0ADA5, 0x095D0, 0x04AE0, 0x0AAB4,//1840~1849
    0x0A4D0, 0x0D2B8, 0x03290, 0x0EB50, 0x05757, 0x02DA0, 0x095D0, 0x04AB5, 0x093B0, 0x0A4B0,//1850~1859
    0x1A4B3, 0x06A90, 0x0AD98, 0x06B50, 0x02B60, 0x19365, 0x09370, 0x04970, 0x06964, 0x0E4A0,// 860~1869
    0x0EA6A, 0x0DA90, 0x05AD0, 0x12AD6, 0x02AE0, 0x092E0, 0x0CAD5, 0x0C950, 0x0D4A0, 0x1D4A3,//1870~1879
    0x0B690, 0x056D7, 0x055B0, 0x025D0, 0x095B5, 0x092B0, 0x0A950, 0x0D954, 0x0B4A0, 0x0B550,//1880~1889
    0x02D52, 0x055B0, 0x02776, 0x02570, 0x072B0, 0x0AAA5, 0x0E950, 0x06AA0, 0x0BAA3, 0x0AB50,//1890~1899
    0x04bd8, 0x04ae0, 0x0a570, 0x054d5, 0x0d260, 0x0d950, 0x16554, 0x056a0, 0x09ad0, 0x055d2, // 1900年~1909年
    0x04ae0, 0x0a5b6, 0x0a4d0, 0x0d250, 0x1d255, 0x0b540, 0x0d6a0, 0x0ada2, 0x095b0, 0x14977, // 1910年~1919年
    0x04970, 0x0a4b0, 0x0b4b5, 0x06a50, 0x06d40, 0x1ab54, 0x02b60, 0x09570, 0x052f2, 0x04970, // 1920年~1929年
    0x06566, 0x0d4a0, 0x0ea50, 0x06e95, 0x05ad0, 0x02b60, 0x186e3, 0x092e0, 0x1c8d7, 0x0c950, // 1930年~1939年
    0x0d4a0, 0x1d8a6, 0x0b550, 0x056a0, 0x1a5b4, 0x025d0, 0x092d0, 0x0d2b2, 0x0a950, 0x0b557, // 1940年~1949年
    0x06ca0, 0x0b550, 0x15355, 0x04da0, 0x0a5d0, 0x14573, 0x052d0, 0x0a9a8, 0x0e950, 0x06aa0, // 1950年~1959年
    0x0aea6, 0x0ab50, 0x04b60, 0x0aae4, 0x0a570, 0x05260, 0x0f263, 0x0d950, 0x05b57, 0x056a0, // 1960年~1969年
    0x096d0, 0x04dd5, 0x04ad0, 0x0a4d0, 0x0d4d4, 0x0d250, 0x0d558, 0x0b540, 0x0b5a0, 0x195a6, // 1970年~1979年
    0x095b0, 0x049b0, 0x0a974, 0x0a4b0, 0x0b27a, 0x06a50, 0x06d40, 0x0af46, 0x0ab60, 0x09570, // 1980年~1989年
    0x04af5, 0x04970, 0x064b0, 0x074a3, 0x0ea50, 0x06b58, 0x055c0, 0x0ab60, 0x096d5, 0x092e0, // 1990年~1999年
    0x0c960, 0x0d954, 0x0d4a0, 0x0da50, 0x07552, 0x056a0, 0x0abb7, 0x025d0, 0x092d0, 0x0cab5, // 2000年~2009年
    0x0a950, 0x0b4a0, 0x0baa4, 0x0ad50, 0x055d9, 0x04ba0, 0x0a5b0, 0x15176, 0x052b0, 0x0a930, // 2010年~2019年
    0x07954, 0x06aa0, 0x0ad50, 0x05b52, 0x04b60, 0x0a6e6, 0x0a4e0, 0x0d260, 0x0ea65, 0x0d530, // 2020年~2029年
    0x05aa0, 0x076a3, 0x096d0, 0x04bd7, 0x04ad0, 0x0a4d0, 0x1d0b6, 0x0d250, 0x0d520, 0x0dd45, // 2030年~2039年
    0x0b5a0, 0x056d0, 0x055b2, 0x049b0, 0x0a577, 0x0a4b0, 0x0aa50, 0x1b255, 0x06d20, 0x0ada0, // 2040年~2049年
    0x14b63, 0x09370, 0x049f8, 0x04970, 0x064b0, 0x168a6, 0x0ea50, 0x06b20, 0x1a6c4, 0x0aae0, // 2050年~2059年
    0x0a2e0, 0x0d2e3, 0x0c960, 0x0d557, 0x0d4a0, 0x0da50, 0x05d55, 0x056a0, 0x0a6d0, 0x055d4, // 2060年~2069年
    0x052d0, 0x0a9b8, 0x0a950, 0x0b4a0, 0x0b6a6, 0x0ad50, 0x055a0, 0x0aba4, 0x0a5b0, 0x052b0, // 2070年~2079年
    0x0b273, 0x06930, 0x07337, 0x06aa0, 0x0ad50, 0x14b55, 0x04b60, 0x0a570, 0x054e4, 0x0d160, // 2080年~2089年
    0x0e968, 0x0d520, 0x0daa0, 0x16aa6, 0x056d0, 0x04ae0, 0x0a9d4, 0x0a2d0, 0x0d150, 0x0f252, // 2090年~2099年
    0x0d520                                                                                   // 2100年
]
//设置文字串
let lunar_month = [
    "正月", "二月", "三月", "四月", "五月", "六月",
    "七月", "八月", "九月", "十月", "冬月", "腊月"
]
let lunar_day = [
    "初一", "初二", "初三", "初四", "初五", "初六",
    "初七", "初八", "初九", "初十", "十一", "十二",
    "十三", "十四", "十五", "十六", "十七", "十八",
    "十九", "二十", "廿一", "廿二", "廿三", "廿四",
    "廿五", "廿六", "廿七", "廿八", "廿九", "三十"
]
let tiangan = [
    "甲", "乙", "丙", "丁", "戊", "己",
    "庚", "辛", "壬", "癸"
]
let dizhi = [
    "子", "丑", "寅", "卯", "辰", "巳",
    "午", "未", "申", "酉", "戌", "亥"
]
let lunar_festival = [
    "春节", "元宵节", "端午节", "中秋节","七夕节", "重阳节",
    "腊八节", "除夕"
]
let solar_festival = [
    "元旦", "情人节", "妇女节", "植树节", "清明节", "劳动节",
    "青年节","儿童节", "建军节", "教师节", "国庆节"
]
let solarTerms = [
    "立春", "雨水", "惊蛰", "春分", "清明", "谷雨",
    "立夏", "小满", "芒种", "夏至", "小暑", "大暑",
    "立秋", "处暑", "白露", "秋分", "寒露", "霜降",
    "立冬", "小雪", "大雪", "冬至", "小寒", "大寒"
]


main(): Int64 {
    var option:Int64=0
    var option2:Int64=1

    do{

        println("------------------------------------------------------------------------------------------------------------")
        println("欢迎使用超级万年历".green())
        /*setColor();//！！！！！！！！！！！！！！！！！！！！！
        GetCurTime();
        defaultColor();*/
        unsafe { SetConsoleOutputCP(65001) }
        //获取当前时间
        let date = DateTime.now()
        let now_year0 = date.year   
        let now_month0 = date.monthValue  
        let now_day0 = date.dayOfMonth
        let now_hour = date.hour
        let now_minute = date.minute
        let now_second = date.second     
        println("当前时间：${now_year0}年 ${now_month0}月 ${now_day0}日 ${now_hour}时 ${now_minute}分 ${now_second}秒".red())

        println("1.查询农历日期")
        println("2.查询公历日期")
        println("3.显示月历")
        println("4.查询某天距今天的天数")
        println("5.查询距今天相应天数的日期")
        println("6.查询任意两天之间的天数差")
        println("7.显示二十四节气")
        println("8.显示节日")
        println("9.退出")
        println("请选择功能：".yellow())
        //var choice:Int64
        let txt = Console.stdIn.readln().getOrThrow()//输入
        var choice:Int64=Int64.tryParse(txt).getOrThrow()
        option=choice
        //scanf("%d", &choice)

        //int a_jieqi[24][2]; // Declare cur_jieqi outside the switch statement
        match (choice)
        {
        case 1=>
            println("查询农历日期")
            println("请输入公历日期（年 月 日）（每个值换行输入）：".yellow())
            //var year:Int64=0
            //var month:Int64=0
            //var day:Int64=0
            let txt2 = Console.stdIn.readln().getOrThrow()//输入
            var year:Int64=Int64.tryParse(txt2).getOrThrow()

            let txt3 = Console.stdIn.readln().getOrThrow()//输入
            var month:Int64=Int64.tryParse(txt3).getOrThrow()

            let txt4 = Console.stdIn.readln().getOrThrow()//输入
            var day:Int64=Int64.tryParse(txt4).getOrThrow()
            //scanf("%d %d %d", &year, &month, &day)
            //调用查询农历日期的函数
            GetLunarDate(year, month, day)
        case 2=>
            println("查询公历日期")
            println("请输入农历日期（年 月 日）：".yellow())
            /*var lunarYear:Int64=0
            var lunarMonth:Int64=0
            var lunarDay:Int64=0*/
            var isLeapMonth:Int64=0

            let txt5 = Console.stdIn.readln().getOrThrow()//输入
            var lunarYear:Int64=Int64.tryParse(txt5).getOrThrow()

            let txt6 = Console.stdIn.readln().getOrThrow()//输入
            var lunarMonth:Int64=Int64.tryParse(txt6).getOrThrow()

            let txt7 = Console.stdIn.readln().getOrThrow()//输入
            var lunarDay:Int64=Int64.tryParse(txt7).getOrThrow()

            
            //scanf("%d %d %d", &lunarYear, &lunarMonth, &lunarDay);
            //调用查询公历日期的函数
            GetGregorianDate(lunarYear, lunarMonth, lunarDay, isLeapMonth)
            //break;
        case 3=>
            println("显示月历")
            println("请输入年份和月份（年 月）：".yellow())

            //int year_in3, month_in3
            //scanf("%d %d", &year_in3, &month_in3)
            let txt9 = Console.stdIn.readln().getOrThrow()//输入
            var year_in3:Int64=Int64.tryParse(txt9).getOrThrow()

            let txt10 = Console.stdIn.readln().getOrThrow()//输入
            var month_in3:Int64=Int64.tryParse(txt10).getOrThrow()
            //调用显示月历的函数
            printMonthCalendar(year_in3, month_in3)
            //break;
        case 4=>
            println("查询某天距今天的天数")
            println("请输入日期（年 月 日）：".yellow())
            //int year_in4, month_in4, day_in4
            //scanf("%d %d %d", &year_in4, &month_in4, &day_in4)
            let txt11 = Console.stdIn.readln().getOrThrow()//输入
            var year_in4:Int64=Int64.tryParse(txt11).getOrThrow()

            let txt12 = Console.stdIn.readln().getOrThrow()//输入
            var month_in4:Int64=Int64.tryParse(txt12).getOrThrow()

            let txt13 = Console.stdIn.readln().getOrThrow()//输入
            var day_in4:Int64=Int64.tryParse(txt13).getOrThrow()
            //调用查询某天距今天的天数的函数
            GetDaysFromToday(year_in4, month_in4, day_in4)
            //break;
        case 5=>
            println("查询距今天相应天数的日期")
            println("请输入天数：".yellow())
            //int days;
            //scanf("%d", &days);
            let txt14 = Console.stdIn.readln().getOrThrow()//输入
            var days:Int64=Int64.tryParse(txt14).getOrThrow()
            //调用查询距今天相应天数的日期的函数
            GetDateFromToday(days);
            //break;
        case 6=>
            println("查询任意两天之间的天数差")
            println("请输入第一个日期（年 月 日）：".yellow())
            //int year1, month1, day1
            //scanf("%d %d %d", &year1, &month1, &day1)
            let txt15 = Console.stdIn.readln().getOrThrow()//输入
            var year1:Int64=Int64.tryParse(txt15).getOrThrow()

            let txt16 = Console.stdIn.readln().getOrThrow()//输入
            var month1:Int64=Int64.tryParse(txt16).getOrThrow()

            let txt17 = Console.stdIn.readln().getOrThrow()//输入
            var day1:Int64=Int64.tryParse(txt17).getOrThrow()
            println("请输入第二个日期（年 月 日）：".yellow())
            //int year2, month2, day2
            //scanf("%d %d %d", &year2, &month2, &day2)
            let txt18 = Console.stdIn.readln().getOrThrow()//输入
            var year2:Int64=Int64.tryParse(txt18).getOrThrow()

            let txt19 = Console.stdIn.readln().getOrThrow()//输入
            var month2:Int64=Int64.tryParse(txt19).getOrThrow()

            let txt20 = Console.stdIn.readln().getOrThrow()//输入
            var day2:Int64=Int64.tryParse(txt20).getOrThrow()
            //调用查询任意两天之间的天数差的函数
            var distance:Int64=0
            distance=GetDaysDifference(year1, month1, day1, year2, month2, day2)
            println("两天之间的天数差为：${distance}天")
            //break;

        
        case 7=>
            println("显示二十四节气")
            println("请输入查询的年份：".yellow())
            //var year_in7:Int64=0
            //scanf("%d", &year_in7)
            let txt21 = Console.stdIn.readln().getOrThrow()//输入
            var year_in7:Int64=Int64.tryParse(txt21).getOrThrow()
            //调用显示二十四节气的函数
            var a_jieqi:Array<Array<Int64>>=[[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0]]
            //int a_jieqi[24][2] 
            println("公历 ${year_in7} 年的二十四节气日期如下：")
            displaySolarTerms(year_in7, a_jieqi)
            for ( i in  0..24:1) {
                println("${solarTerms[i]}: ${a_jieqi[i][0]}月${a_jieqi[i][1]}日")
            }
            //break;
        case 8=>
            println("显示节日")
            println("请选择公历或农历节日：".yellow())
            println("1.公历节日".yellow())
            println("2.农历节日".yellow())
            //int festivalChoice
            //scanf("%d", &festivalChoice)
            let txt22 = Console.stdIn.readln().getOrThrow()//输入
            var festivalChoice:Int64=Int64.tryParse(txt22).getOrThrow()

            if (festivalChoice == 1) {
                println("公历节日")
                println("请输入月份：".yellow())
                //int month
                //scanf("%d", &month)
                let txt23 = Console.stdIn.readln().getOrThrow()//输入
                var month:Int64=Int64.tryParse(txt23).getOrThrow()
                //调用显示公历节日的函数
                FestivalChoice1(month)
            } else if (festivalChoice == 2) {
                println("农历节日")
                //调用显示农历节日的函数
                FestivalChoice2()
            } else {
                println("无效的选择，请重新输入")
            }
            //break;
        case 9=>
            println("退出程序")
            return 0
        case _=>
            println("无效的选择，请重新输入")
            
        }
        println("是否继续使用万年历？是（1）否（0）？".yellow())
        let txt0 = Console.stdIn.readln().getOrThrow()//输入
        var input_option:Int64=Int64.tryParse(txt0).getOrThrow()
        option2=input_option
        println(" ")
    }while(option!=9&&option2==1)
    
    return 0
}

//判断闰年（公历）
func isLeapYear( year:Int64):Bool
{
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)
}

//计算距离基准日期的天数(公历)（1841年~）
func CalTotalDays( year:Int64,month:Int64,day:Int64):Int64
{
    var DayCount:Int64=342//1840年
    //年年加
    for( i in BASE_YEAR+1..year:1)
    {
        //i是闰年
        if(isLeapYear(i))
        {
            DayCount+=366
        }else{
            DayCount+=365
        }
    }
    //月月加
    for(i in 1..month:1)
    {
        if(i==1||i==3||i==5||i==7||i==8||i==10||i==12)
        {
            DayCount+=31
        }else if(i==2&&isLeapYear(year))
        {
            DayCount+=29
        }else if(i==2&&(!isLeapYear(year)))
        {
            DayCount+=28
        }else{
            DayCount+=30
        }
    }
    //日日加
    DayCount+=(day-1)
    return DayCount
}
//获取指定年份（农历）的闰月（无为0）
func GetLeapMonth(year:Int64):Int64
{
    var leapMonth:Int64 = lunarInfo[year - BASE_YEAR] & 0x0F//与1111与运算，最后四位
    return leapMonth
}
//指定年份（农历）闰月的天数
func GetLeapDays(year:Int64)
{
    var leapMonth:Int64 = GetLeapMonth(year)
    if (leapMonth == 0) {
        return 0
    }
    var flag:Int64 = lunarInfo[year - BASE_YEAR] & (0x10000 >> leapMonth); // 先移位，再与运算
    if (flag!=0) {
        return 30
    } else {
        return 29
    }//与0001 0000 0000 0000与运算，获得闰月大小月信息
}
//获取指定年份（农历）指定月份的天数
func GetDaysInLunarMonth(year:Int64,  month:Int64)
{
    if (month < 1 || month > 12) {
        return 0
    }
    var flag:Int64 = lunarInfo[year - BASE_YEAR] & (0x80000 >> month); // 先移位，再与运算
    if (flag!=0) {
        return 30
    } else {
        return 29
    }
}

// 计算某年的某个节气的日期
func calculateSolarTerm( year:Int64, termIndex:Float64):Int64 {
    // 基准时间（1900年为基准）
    let baseTime:Float64 = 31556925974.7 // 平均回归年长度（毫秒）
    let baseOffset:Float64 = -4100400000000.0// 1840年1月25日的时间戳（毫秒）

    // 节气的黄经（以15度为单位）
    var solarLongitude:Float64 = Float64(termIndex * 15.0)

    // 计算节气的时间戳
    var termTime:Float64 = baseOffset + (Float64(year) - 1900.0) * baseTime + solarLongitude * (baseTime / 360.0)

    // 转换为天数
    return Int64(termTime / (1000.0 * 60.0 * 60.0 * 24.0))
}
//功能7：显示二十四节气（某一年的）
// 显示某年的24节气日期 
func displaySolarTerms(year:Int64,cur_jieqi:Array<Array<Int64>>)//!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
{
    //printf("公历 %d 年的二十四节气日期如下：\n", year);
    // 基准时间（1900年为基准）
    let baseTime:Float64 = 31556925974.7 // 平均回归年长度（毫秒）
    let baseOffset:Float64 = -4100400000000.0// 1840年1月25日的时间戳（毫秒）
    // 目标年份年初的时间戳与天数
    var yearStartTime:Float64 = baseOffset + (Float64(year - 1900) )* baseTime
    var yearStartSolarTerm:Int64=Int64(yearStartTime /(1000.0 * 60.0 * 60.0 * 24.0))

    for ( i in   0..24 :1) {
        // 计算节气在目标年份中的第几天
        var dayOfYear :Int64= calculateSolarTerm(year, Float64(i))-yearStartSolarTerm+1

        var month :Int64= 1
        while (dayOfYear > 31) {
            var daysInMonth:Int64
            if (month == 2) {
                if (isLeapYear(year)) {
                    daysInMonth = 29
                } else {
                    daysInMonth = 28
                }
} else if (month == 4 || month == 6 || month == 9 || month == 11) {
    daysInMonth = 30
} else {
    daysInMonth = 31
}
            if (dayOfYear > daysInMonth) {
                dayOfYear -= daysInMonth
                month++
            } else {
                break
            }
        }
        cur_jieqi[i][0]=month
        cur_jieqi[i][1]=dayOfYear
        //printf("%s: %d月%d日\n", solarTerms[i], month, dayOfYear);
    }
}
//功能6：查询任意两天之间的天数差
func GetDaysDifference(year1:Int64, month1:Int64, day1:Int64, year2:Int64,  month2:Int64, day2:Int64)
{
    // 检查输入日期是否合法
    if (year1 < BASE_YEAR || month1 < 1 || month1 > 12 || day1 < 1 || day1 > 31 ||
        year2 < BASE_YEAR || month2 < 1 || month2 > 12 || day2 < 1 || day2 > 31) {
        println("输入日期不合法！\n")
        return 0
    }
    //计算距离基准日期的天数（公历）
    var DayCount1:Int64 = CalTotalDays(year1, month1, day1)
    var DayCount2:Int64 = CalTotalDays(year2, month2, day2)
    //计算差值
    var diff:Int64 = DayCount2 - DayCount1
    return diff
    //printf("两天之间的天数差为：%d天\n", diff);
}
//公历转农历
func ToLunarDate(year:Int64,  month:Int64,  day:Int64):(Int64,Int64,Int64,Int64)
{
     // 检查输入日期是否合法
    if (year < BASE_YEAR || month < 1 || month > 12 || day < 1 || day > 31) {
        println("输入日期不合法！")
        return (0,0,0,0)
    }
    //计算距离基准日期的天数（公历）
    var DayCount:Int64 = CalTotalDays(year, month, day)
    //计算农历年份
    var i:Int64=BASE_LUNAR_YEAR
    while (i <= 2100&&DayCount>0 ) {
        var yearDays:Int64=0
        var leapDays:Int64=GetLeapDays(i)
        //计算该年的总天数
        for( m in 1..13:1)
        {
            yearDays+=GetDaysInLunarMonth(i,m)
        }
        yearDays+=leapDays

        if(DayCount>=yearDays)
        {
            DayCount-=yearDays
        }else{
            break
        }
        i++
    }
    var lunarYear:Int64=i
    var leapMonth:Int64=GetLeapMonth(i)
    var isLeap:Int64=0
    //计算农历月份
    var j_0:Int64=0
    for( j in 1..13:1)
    {
        var monthDays:Int64=GetDaysInLunarMonth(lunarYear,j)
        if(j==leapMonth&&leapMonth!=0){//两个步骤
            //正常月份
            if(DayCount<monthDays){
                j_0=j
                break
            }
            DayCount-=monthDays
            //闰该月
            monthDays=GetLeapDays(lunarYear)
            if(DayCount<monthDays){
                j_0=j
                if(leapMonth>0&&leapMonth==j_0){
                    isLeap=1
                }
                break
            }
            DayCount-=monthDays
        }else{
            if(DayCount<monthDays){
                j_0=j
                break
            }
            DayCount-=monthDays
        }
    }
    var lunarMonth:Int64=j_0
    //农历天数（不需要再加减法了，直接就是日期）
    var lunarDay:Int64=DayCount+1
    return (lunarYear,lunarMonth,lunarDay,isLeap)
}
//打印月历（公历、农历、节气、闰月、颜色）
func printMonthCalendar( year:Int64,  month:Int64) {

    // 计算距离基准日期的天数
    var DayCount:Int64 = CalTotalDays(year, month, 1)
    // 计算当月第一天是星期几
    var firstDayOfWeek_index:Int64 = (DayCount + BASE_WEEKDAY_INDEX) % 7
    // 获取当月天数
    var  daysInMonth:Int64=0
    if (month == 1 || month == 3 || month == 5 || month == 7 || month == 8 || month == 10 || month == 12) {
        daysInMonth = 31
    } else if (month == 2 && isLeapYear(year)) {
        daysInMonth = 29
    } else if (month == 2 && (!isLeapYear(year))) {
        daysInMonth = 28
    } else {
        daysInMonth = 30
    }

    // 计算该年份的所有节气日期
    var cur_jieqi:Array<Array<Int64>>=[[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0]]
    displaySolarTerms(year,cur_jieqi)


    /*int solarTermDays[24];
    for (int i = 0; i < 24; i++) {
        solarTermDays[i] = calculateSolarTerm(year, i);
    }*/

    // 打印月历头部
    println("------------------------------------------------------------------------------------------------------------")
    println("公历 ${year}年${month}月")
    println("日\t\t 一\t\t 二\t\t 三\t\t 四\t\t 五\t\t 六".green())

    // 打印月首空格
    for ( i in 0..firstDayOfWeek_index:1) {
        print("\t\t")
    }

    // 打印月历内容
    for ( i in 1..daysInMonth+1:1) {
        // 周六周日红色字体!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        /*if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
            setColor()
        }*/
        if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
            print("${i}".red())
        }else{
            print("${i}")
        }
        
        // 打印农历日期
        var isLeap:Int64=ToLunarDate(year, month, i,)[3]
        var lunarYear:Int64=ToLunarDate(year, month, i,)[0]
        var lunarMonth:Int64=ToLunarDate(year, month, i,)[1]
        var lunarDay:Int64=ToLunarDate(year, month, i,)[2]
        ToLunarDate(year, month, i,)
        if (isLeap == 1) {
            if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
                print("(闰${GetLeapMonth(year)}月${lunar_day[lunarDay - 1]})".red() )
            }else{
                print("(闰${GetLeapMonth(year)}月${lunar_day[lunarDay - 1]})" )
            }
            
        } else {
            if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
                print("(${lunarMonth}月${lunar_day[lunarDay - 1]})".red())
            }else{
                print("(${lunarMonth}月${lunar_day[lunarDay - 1]})")
            }
            
        }

        // 打印节气
        var flag:Int64=0
        for ( j in 0 .. 24:1) {
            
            if (month == cur_jieqi[j][0] && i == cur_jieqi[j][1]) {
                if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
                    print("[${solarTerms[j]}]".red() )
                }else{
                    print("[${solarTerms[j]}]" )
                }
                flag=1
                break
            }
        }
        if(flag==0){
            print("\t")
        }
        
        // 周六周日恢复默认颜色
        /*if ((i + firstDayOfWeek_index - 1) % 7 == 6 || (i + firstDayOfWeek_index - 1) % 7 == 0) {
            defaultColor()
        }*/
        if ((i + firstDayOfWeek_index) % 7 == 0) {
            println("") // 换行
        }
    }
    println("")
    println("------------------------------------------------------------------------------------------------------------")
}

//功能1，查询农历日期
func GetLunarDate( year:Int64,  month:Int64,  day:Int64) {
    // 打印当月月历
    printMonthCalendar(year, month)

    // 计算天干地支
    var tg:Int64 = (year - BASE_YEAR + BASE_TIANGAN_INDEX) % 10
    var dz:Int64 = (year - BASE_YEAR + BASE_DIZHI_INDEX) % 12
    println("天干地支：${ tiangan[tg]}${dizhi[dz]}年")

    // 计算节气
    /*int solarTermDays[24];
    for (int i = 0; i < 24; i++) {
        solarTermDays[i] = calculateSolarTerm(year, i);
    }*/
    var cur_jieqi2:Array<Array<Int64>>=[[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0]]
    displaySolarTerms(year,cur_jieqi2)

    // 判断当天是否是节气
    
    var flag:Int64=0
    var j:Int64=0
    while (  j < 24&&month>=cur_jieqi2[j][0]&&day >= cur_jieqi2[j][1] ) {
        
        if (month == cur_jieqi2[j][0] && day == cur_jieqi2[j][1]) {
            print("[${solarTerms[j]}]" )
            flag=1
            break
        }
        j++
    }

    var daysToNextSolarTerm:Int64=GetDaysDifference(year,cur_jieqi2[j][0],cur_jieqi2[j][1],year,month,day)
    // 如果不是节气，显示距离下一个节气的天数
    if (flag==0) {
        if (j<24) {
            //int daysToNextSolarTerm = solarTermDays[nextSolarTermIndex] - dayOfYear;
            println("今天不是节气，距离下一个节气“${solarTerms[j]}”还有 ${daysToNextSolarTerm} 天。" )
        } else {
            println("今天不是节气，且今年没有更多节气。")
        }
    }

    // 显示当月的节气日期
    println("本月的节气日期如下：")
    var k:Int64=0
    for ( k in 0.. 24: 1) {
        
        if (month == cur_jieqi2[k][0] ) {
            println("[${ solarTerms[k]}]")
            
        }
    }

}
//功能2：查询公历
func GetGregorianDate( lunarYear:Int64,  lunarMonth:Int64,  lunarDay:Int64,  isLeapMonth:Int64)
{
    // 检查输入日期是否合法
    if (lunarYear < BASE_LUNAR_YEAR || lunarYear > 2100 || lunarMonth < 1 || lunarMonth > 12 || lunarDay < 1 || lunarDay > 30) {
        println("输入的农历日期不合法！")
        return
    }

    // 计算农历年份的总天数
    var DayCount :Int64= 0
    for ( i in BASE_LUNAR_YEAR.. lunarYear:1) {
        for ( m in 1 .. 13:1) {
            DayCount += GetDaysInLunarMonth(i, m)
        }
        DayCount += GetLeapDays(i) // 加上闰月天数
    }

    // 计算农历月份的天数
    var leapMonth:Int64 = GetLeapMonth(lunarYear)
    for ( m in 1.. lunarMonth:1) {
        DayCount += GetDaysInLunarMonth(lunarYear, m)
    }

    // 如果是闰月，且当前月份是闰月
    if (isLeapMonth==1 && (lunarMonth == leapMonth)) {
        DayCount += GetDaysInLunarMonth(lunarYear, lunarMonth)
    }
    // 加上农历日
    DayCount += lunarDay - 1

    // 转换为公历日期
    var year:Int64 = BASE_YEAR
    var month:Int64 = 1
    var day:Int64 = 0
    while (true) {
        var daysInYear:Int64 = 0
        if (isLeapYear(year)) {
            daysInYear = 366
        } else {
            daysInYear = 365
        }
        if (DayCount >= daysInYear) {
            DayCount -= daysInYear
            year++
        } else {
            break
        }
    }
    while (true) {
        var daysInMonth:Int64 = 0
        if (month == 2 && isLeapYear(year)) {
            daysInMonth = 29
        } else if (month == 2) {
            daysInMonth = 28
        } else if (month == 4 || month == 6 || month == 9 || month == 11) {
            daysInMonth = 30
        } else {
            daysInMonth = 31
        }
        if (DayCount >= daysInMonth) {
            DayCount -= daysInMonth
            month++
        } else {
            break
        }
    }
    day = DayCount + 1

    // 输出公历日期
    println("对应的公历日期是：${year}年${month}月${day}日")
}

//功能4：查询某天距今天的天数
func GetDaysFromToday( year:Int64,  month:Int64,  day:Int64)
{
    // 检查输入日期是否合法
    if (year < BASE_YEAR || month < 1 || month > 12 || day < 1 || day > 31) {
        println("输入日期不合法！")
        return
    }
    //计算距离基准日期的天数（公历）
    var DayCount:Int64 = CalTotalDays(year, month, day)
    //计算今天的天数!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!1
    /*SYSTEMTIME st
    GetLocalTime(&st)*/
    let date = DateTime.now()
    let now_year = date.year   
    let now_month = date.monthValue  
    let now_day = date.dayOfMonth     
    //println("${year} ${month} ${day}")
    var todayDayCount:Int64 = CalTotalDays(now_year, now_month, now_day)
    //计算差值
    var diff:Int64 = DayCount - todayDayCount
    println("距离今天的天数差为：${diff}天" )
}
//功能5：查询距今天相应天数的正向和负向日期
func GetDateFromToday(days:Int64)
{
    // 获取今天的天数
    let date = DateTime.now()
    let now_year = date.year   
    let now_month = date.monthValue  
    let now_day = date.dayOfMonth    
    var todayDayCount:Int64 = CalTotalDays(now_year, now_month, now_day)

    // 计算正向日期
    var forwardCount:Int64 = todayDayCount + days
    var yearF:Int64 = BASE_YEAR
    var monthF:Int64 = BASE_MONTH
    var dayF:Int64 = BASE_DAY

    var tempCountF = forwardCount
    // 年
    while (true) {
        var daysInYear:Int64 = 0
        if (isLeapYear(yearF)) {
            daysInYear = 366
        } else {
            daysInYear = 365
        }
        if (tempCountF >= daysInYear) {
            tempCountF -= daysInYear
            yearF++
        } else {
            break
        }
    }
    // 月
    while (true) {
        var daysInMonth:Int64=0
        if (monthF == 2 && isLeapYear(yearF)) {
            daysInMonth = 29
        } else if (monthF == 2) {
            daysInMonth = 28
        } else if (monthF == 4 || monthF == 6 || monthF == 9 || monthF == 11) {
            daysInMonth = 30
        } else {
            daysInMonth = 31
        }
        if (tempCountF >= daysInMonth) {
            tempCountF -= daysInMonth
            monthF++
            if (monthF > 12) {
                monthF = 1
                yearF++
            }
        } else {
            break
        }
    }
    dayF = BASE_DAY + tempCountF
    while (dayF > 0) {
        var daysInMonth:Int64=0
        if (monthF == 2 && isLeapYear(yearF)) {
            daysInMonth = 29
        } else if (monthF == 2) {
            daysInMonth = 28
        } else if (monthF == 4 || monthF == 6 || monthF == 9 || monthF == 11) {
            daysInMonth = 30
        } else {
            daysInMonth = 31
        }
        if (dayF > daysInMonth) {
            dayF -= daysInMonth
            monthF++
            if (monthF > 12) {
                monthF = 1
                yearF++
            }
        } else {
            break
        }
    }

    // 计算负向日期
    var backwardCount:Int64 = todayDayCount - days
    var yearB:Int64 = BASE_YEAR
    var monthB:Int64 = BASE_MONTH
    var dayB:Int64 = BASE_DAY

    var tempCountB = backwardCount
    // 年
    while (true) {
        var daysInYear:Int64 = 0
        if (isLeapYear(yearB)) {
            daysInYear = 366
        } else {
            daysInYear = 365
        }
        if (tempCountB >= daysInYear) {
            tempCountB -= daysInYear
            yearB++
        } else {
            break
        }
    }
    // 月
    while (true) {
        var daysInMonth:Int64=0
        if (monthB == 2 && isLeapYear(yearB)) {
            daysInMonth = 29
        } else if (monthB == 2) {
            daysInMonth = 28
        } else if (monthB == 4 || monthB == 6 || monthB == 9 || monthB == 11) {
            daysInMonth = 30
        } else {
            daysInMonth = 31
        }
        if (tempCountB >= daysInMonth) {
            tempCountB -= daysInMonth
            monthB++
            if (monthB > 12) {
                monthB = 1
                yearB++
            }
        } else {
            break
        }
    }
    dayB = BASE_DAY + tempCountB
    while (dayB > 0) {
        var daysInMonth:Int64=0
        if (monthB == 2 && isLeapYear(yearB)) {
            daysInMonth = 29
        } else if (monthB == 2) {
            daysInMonth = 28
        } else if (monthB == 4 || monthB == 6 || monthB == 9 || monthB == 11) {
            daysInMonth = 30
        } else {
            daysInMonth = 31
        }
        if (dayB > daysInMonth) {
            dayB -= daysInMonth
            monthB++
            if (monthB > 12) {
                monthB = 1
                yearB++
            }
        } else {
            break
        }
    }

    println("今天往后${days}天的日期是：${yearF}年${monthF}月${dayF}日")
    println("今天往前${days}天的日期是：${yearB}年${monthB}月${dayB}日")
}

//功能8：显示节日（农历、公历）
func FestivalChoice1( month:Int64)//公历
{
    match(month){
        case 1=>
            println("\n\t\t 1月1日元旦(New Year's Day)")
            println("\t\t 1月最后一个星期日国际麻风节\n")
            //break
        case 2=>
            println("\n\t\t 2月2日  世界湿地日(World Wetlands Day)")
            println("\t\t 2月14日 情人节(Valentine's Day)\n")
            //break
        case 3=>
            println("\n\t\t 3月3日  全国爱耳日")
            println("\t\t 3月5日  青年志愿者服务日")
            println("\t\t 3月8日  国际妇女节(International Women' Day)")
            println("\t\t 3月9日  保护母亲河日")
            println("\t\t 3月12日 中国植树节(China Arbor Day)")
            println("\t\t 3月14日 白色情人节(White Day)")
            println("\t\t 3月14日 国际警察日(International Policemen' Day)")
            println("\t\t 3月15日 世界消费者权益日(World Consumer Right Day)")
            println("\t\t 3月21日 世界森林日(World Forest Day)")
            println("\t\t 3月21日 世界睡眠日(World Sleep Day)")
            println("\t\t 3月22日 世界水日(World Water Day)")
            println("\t\t 3月23日 世界气象日(World Meteorological Day)")
            println("\t\t 3月24日 世界防治结核病日(World Tuberculosis Day)")
            println("\t\t 3月最后一个完整周的星期一中小学生安全教育日\n")
            //break
        case 4=>
            println("\n\t\t 4月1日  愚人节(April Fools' Day)")
            println("\t\t 4月5日  清明节(Tomb-sweeping Day)")
            println("\t\t 4月7日  世界卫生日(World Health Day)")
            println("\t\t 4月22日 世界地球日(World Earth Day)")
            println("\t\t 4月26日 世界知识产权日(World Intellectual PropertyDay)\n")
            //break
        case 5=>
            println("\n\t\t 5月1日  国际劳动节(International Labour Day)")
            println("\t\t 5月3日  世界哮喘日(World Asthma Day)")
            println("\t\t 5月4日  中国青年节(Chinese Youth Day)")
            println("\t\t 5月8日  世界红十字日(World Red-Cross Day)")
            println("\t\t 5月12日 国际护士节(International Nurse Day)")
            println("\t\t 5月15日 国际家庭日(International Family Day)")
            println("\t\t 5月17日 世界电信日(World Telecommunications Day)")
            println("\t\t 5月20日 全国学生营养日")
            println("\t\t 5月23日 国际牛奶日(International Milk Day)")
            println("\t\t 5月31日 世界无烟日(World No-Smoking Day)")
            println("\t\t 5月第二个星期日母亲节(Mother's Day)")
            println("\t\t 5月第三个星期日全国助残日\n")
            //break
        case 6=>
            println("\n\t\t 6月1日  国际儿童节(International Children's Day)")
            println("\t\t 6月5日  世界环境日(International Environment Day)")
            println("\t\t 6月6日  全国爱眼日")
            println("\t\t 6月17日 世界防治荒漠化和干旱日(World Day to combat desertification)")
            println("\t\t 6月23日 国际奥林匹克日(International Olympic Day)")
            println("\t\t 6月25日 全国土地日")
            println("\t\t 6月26日 国际禁毒日(International Day Against Drug Abuse and Illicit Trafficking)")
            println("\t\t 6月第三个星期日父亲节(Father's Day)\n")
            //break
        case 7=>
            println("\n\t\t 7月1日  中国共产党诞生日(Anniversary of the Founding of the Chinese Communist Party)")
            println("\t\t 7月1日  国际建筑日(International Architecture Day)")
            println("\t\t 7月7日  中国人民抗日战争纪念日")
            println("\t\t 7月11日 世界人口日(World Population Day)")
            //break
        case 8=>
            println("\n\t\t 8月1日  中国人民解放军建军节(Army Day)")
            println("\t\t 8月12日 国际青年节(International Youth Day)")
            //break
        case 9=>
            println("\n\t\t 9月8日  国际扫盲日(International Anti-illiteracy Day)")
            println("\t\t 9月10日 中国教师节(Teacher's Day)")
            println("\t\t 9月16日 中国脑健康日")
            println("\t\t 9月16日 国际臭氧层保护日(International Day for the Preservation of the Ozone Layer)")
            println("\t\t 9月20日 全国爱牙日")
            println("\t\t 9月21日 世界停火日(World Cease-fire Day)")
            println("\t\t 9月27日 世界旅游日(World Tourism Day)")
            println("\t\t 9月第三个星期二国际和平日(International Peace Day)")
            println("\t\t 9月第三个星期六全国国防教育日")
            println("\t\t 9月第四个星期日国际聋人节(International Day of the Deaf)\n")
            //break
        case 10=>
            println("\n10月1日  中华人民共和国国庆节(National Day)")
            println("\t\t 10月1日  国际音乐日(International Music Day)")
            print("\t\t 10月1日  国际老年人日(International Day of Older Persons)\n")
            print("\t\t 10月4日  世界动物日(World Animal Day)\n")
            print("\t\t 10月5日  世界教师日(World Teachers' Day)（联合国教科文组织确立）\n")
            print("\t\t 10月8日  全国高血压日\n")
            print("\t\t 10月9日  世界邮政日(World Post Day)\n")
            print("\t\t 10月10日 世界精神卫生日(World Mental Health Day)\n")
            print("\t\t 10月14日 世界标准日(World Standards Day)\n")
            print("\t\t 10月15日 国际盲人节(International Day of the Blind)\n")
            print("\t\t 10月15日 世界农村妇女日(World Rural Women's Day)\n")
            print("\t\t 10月16日 世界粮食日(World Food Day)\n")
            print("\t\t 10月17日 国际消除贫困日(International Day for the Eradication of Poverty)\n")
            print("\t\t 10月24日 联合国日(United Nations Day)\n")
            print("\t\t 10月24日 世界发展新闻日(World Development Information Day)\n")
            print("\t\t 10月28日 中国男性健康日\n")
            print("\t\t 10月29日 国际生物多样性日(International Biodiversity Day)\n")
            print("\t\t 10月31日 万圣节(Halloween)\n")
            print("\t\t 10月的第一个星期一世界住房日(World Habitat Day)\n")
            print("\t\t 10月的第二个星斯一加拿大感恩节(Thanksgiving Day)\n")
            print("\t\t 10月第二个星期三国际减轻自然灾害日(International Day for Natural Disaster Reduction)\n")
            print("\t\t 10月第二个星期四世界爱眼日(World Sight Day)\n\n")
            //break
        case 11=>
            print("\n\t\t 11月8日  中国记者节\n")
            print("\t\t 11月9日  消防宣传日\n")
            print("\t\t 11月14日 世界糖尿病日(World Diabetes Day)\n")
            print("\t\t 11月17日 国际大学生节\n")
            print("\t\t 11月25日 国际消除对妇女的暴力日(International Day For the elimination of Violence against Women)\n")
            print("\t\t 11月最后一个星期四美国感恩节(Thanksgiving Day)\n\n")
            //break
        case 12=>
            print("\n\t\t 12月1日  世界艾滋病日(World AIDS Day)\n")
            print("\t\t 12月3日  国际残疾人日(International Day of Disabled Persons)\n")
            print("\t\t 12月5日  国际志愿人员日(International Volunteer Day)\n")
            print("\t\t 12月9日  世界足球日(World Football Day)\n")
            print("\t\t 12月10日 世界人权日(World Human Rights Day)\n")
            print("\t\t 12月12日 世界儿童电视日(World Children's TV Day)\n")
            print("\t\t 12月20日 澳门回归纪念日(Macau's Return to the Motherland Anniversary)\n")
            print("\t\t 12月25日 圣诞节(Christmas Day)\n\n")
            //break
        case _ =>
            print("无效的月份！\n")
            //break
    }
}

func FestivalChoice2()//农历
{
    print("\n\t\t 农历春节(农历正月初一)\n");
    print("\t\t 农历元宵节(农历正月十五)\n");
    print("\t\t 农历端午节(农历五月初五)\n");
    print("\t\t 农历中秋节(农历八月十五)\n");
    print("\t\t 农历七夕节(农历七月初七)\n");
    print("\t\t 农历重阳节(农历九月初九)\n");
    print("\t\t 农历腊八节(农历腊月初八)\n");
    print("\t\t 农历除夕(农历腊月三十)\n\n");
}

/*
main() { 
    // 由于 SetConsoleOutputCP 是windows 接口函数 所以要 使用 unsafe
    unsafe { SetConsoleOutputCP(65001) }

    println("红色".red())
}
*/