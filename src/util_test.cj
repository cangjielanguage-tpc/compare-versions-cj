package compareVersions

import std.unittest.*
import std.unittest.testmacro.*

@Test
public class UtilTest {
    @TestCase
    func isWildcardTest() {
        @Expect(isWildcard("*"), true)
        @Expect(isWildcard("x"), true)
        @Expect(isWildcard("X"), true)
        @Expect(isWildcard("a"), false)
    }
}
