package compareVersions

import std.unittest.*
import std.unittest.testmacro.*
import std.regex.*
import std.collection.*


@Test
public class UtilTest {
    @TestCase
    func isWildcardTest() {
        @Expect(isWildcard("*"), true)
        @Expect(isWildcard("x"), true)
        @Expect(isWildcard("X"), true)
        @Expect(isWildcard("a"), false)
    }
    @TestCase
    func isNumberTest() {
        @Expect(isInt("*"), false)
        @Expect(isInt(""), false)
        @Expect(isInt("123.45"), false)
        @Expect(isInt("12.3"), false)

        @Expect(isInt("-12"), true)
        @Expect(isInt("0"), true)
        @Expect(isInt("1"), true)
        @Expect(isInt("123456"), true)
        @Expect(isInt("1234567890"), true)
    }

    @TestCase
    func compareStringsTest() {
        @Expect(compareStrings("12","12"), 0)
        @Expect(compareStrings("1","12"), -1)
        @Expect(compareStrings("2","1"), 1)
        @Expect(compareStrings("12123","12"), 1)

        @Expect(compareStrings("a","b"), -1)
        @Expect(compareStrings("z","a"), 1)
        @Expect(compareStrings("a","a"), 0)

        @Expect(compareStrings("beta-1","beta-0"), 1)
        @Expect(compareStrings("rc-1","rc-2"), -1)
    }
    @TestCase
    func compareSegmentsTest() {
        @Expect(compareSegments(["1","2"] ,["1","2"] ), 0)
        @Expect(compareSegments(["1","2"] ,["1","1"] ), 1)
        @Expect(compareSegments(["1","2"] ,["1","3"] ), -1)
    }

    @TestCase
    func safeGetTest() {
        let a: Array<String> = ["1", "2"]
        @Expect(safeGet(a,-1), "0")
        @Expect(safeGet(a,0), "1")
        @Expect(safeGet(a,1), "2")
        @Expect(safeGet(a,2), "0")
    }
    @TestCase
    func regexTest() {
        let semver = Regex(
            "^[v^~<>=]*?(\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+))?(?:-([\\da-z\\-]+(?:\\.[\\da-z\\-]+)*))?(?:\\+[\\da-z\\-]+(?:\\.[\\da-z\\-]+)*)?)?)?$",
            RegexOption().ignoreCase()
        )
        let m = semver.matcher('1')

        var matchData = m.find()
        match (matchData) {
            case Some(s) =>
                println("groupNum : ${s.groupNumber()}")
                if (s.groupNumber() > 0) {
                    for (i in 1..=s.groupNumber()) {
                        println("group[${i}] : ${s.matchStr(i)}")
                        var pos = s.matchPosition(i)
                        println("position : [${pos.start}, ${pos.end})")
                    }
                }
            case None => ()
        }
    }

     @TestCase
    func validTest() {
        var ex =0
        try{
            validateAndParse("a")
        }catch(e: IllegalArgumentException){
            ex=1
        }
        @Expect(ex,1)
    }

     @TestCase
    func popTest() {
        let arr = ArrayList<String>()
        @Expect(arr.pop(),Option<String>.None)
    }

    
}
