package calendar_colour.colored
@Test
func red_Test() {
    @Expect('red'.red(), '\u{1b}[31mred\u{1b}[0m')
}

@Test
func on_red_Test() {
    @Expect('red'.on_red(), '\u{1b}[41mred\u{1b}[0m')
}


@Test
func hex_Test() {
    var hexResult = 'hex'.hexcolor('ff0000')
    var  dest = '\u{1b}[38;2;255;0;0mhex\u{1b}[0m'
    @Expect(hexResult,dest)
}