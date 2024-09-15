package compareVersions

import std.unittest.*
import std.unittest.testmacro.*

@Test
public class CompareVersionTest {
    @TestCase
    func isWildcardTest() {
        @Expect(compareVersions('11.1.1', '10.0.0'),1)
        @Expect(compareVersions('10.0.0', '10.0.0'),  0)
        @Expect(compareVersions('10.0.0', '11.1.1'),-1)
    }
}
