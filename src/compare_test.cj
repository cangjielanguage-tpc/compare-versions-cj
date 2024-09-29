package compareVersions

import std.unittest.*
import std.unittest.testmacro.*
import std.sort.*
import std.collection.*

@Test
public class CompareTest {
    @TestCase
    func compareTest() {
        @Expect(true, compare('10.1.8', '10.0.4', '>'))
        @Expect(true, compare('10.0.1', '10.0.1', '='))
        @Expect(true, compare('10.1.1', '10.2.2', '<'))
        @Expect(true, compare('10.1.1', '10.2.2', '<='))
        @Expect(false, compare('10.1.1', '10.2.2', '>='))
    }
    @TestCase
    func assertValidOperatorTest(){
        var ex =0
        try{
            assertValidOperator('-')
        }catch(e: IllegalArgumentException){
            ex = 1
        }
        @Expect(ex,1)
    }
    @TestCase
    func joinTest(){
        let expArr: Array<String> = [
            'a',
            'b',
            'c',
            'd'
        ]
        
        @Expect('a,b,c,d',join(expArr,','))

    }
}
