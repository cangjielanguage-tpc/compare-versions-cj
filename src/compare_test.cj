package compareVersions

import std.unittest.*
import std.unittest.testmacro.*
import std.sort.*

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
}
