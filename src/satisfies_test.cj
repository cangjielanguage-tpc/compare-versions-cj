package compareVersions

import std.unittest.*
import std.unittest.testmacro.*
import std.sort.*
import std.collection.*
import std.regex.*

@Test
public class SatisfiesTest {
    @TestCase
    func strTest() {
        println(regReplace(Regex("([><=]+)\\s+"), "> 1.0.0 || < 1.2.0 || = 2.3.0"))
    }
   
}
