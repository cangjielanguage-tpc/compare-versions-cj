package compareVersions

import std.unittest.*
import std.unittest.testmacro.*
import std.sort.*
import std.collection.*
import std.regex.*

@Test
public class SatisfiesTest {
    //tilde - https://docs.npmjs.com/cli/v6/using-npm/semver#tilde-ranges-123-12-1
    @TestCase
    func testTilde() {
        @Expect(true, satisfies('1.2.0', '>1.0.0'))

        @Expect(false, satisfies('1.0.0', '~1.0.1'))
        @Expect(true, satisfies('1.0.1', '~1.0.1'))
        @Expect(true, satisfies('1.2.5', '~1.2.3'))
        @Expect(false, satisfies('1.3.0', '~1.2.3'))
        @Expect(true, satisfies('1.2.5', '~1.2'))
        @Expect(false, satisfies('1.3.0', '~1.2'))
        @Expect(true, satisfies('1.0.0', '~1'))
        @Expect(false, satisfies('2.0.0', '~1'))
        @Expect(true, satisfies('0.2.5', '~0.2.3'))
        @Expect(false, satisfies('0.3.0', '~0.2.3'))
        @Expect(true, satisfies('0.2.5', '~0.2'))
        @Expect(false, satisfies('0.3.0', '~0.2'))
        @Expect(true, satisfies('0.0.0', '~0'))
        @Expect(true, satisfies('0.1.2', '~0'))
        @Expect(false, satisfies('1.0.0', '~0'))
    }
    @TestCase
    func testFirstNonZero() {        
         @Expect(-1, firstNonZero(ArrayList<String>(['0', '0'])))
    }
    //caret - https://docs.npmjs.com/cli/v6/using-npm/semver#caret-ranges-123-025-004
    @TestCase
    func testCaret() {
        @Expect(true, satisfies('1.0.0', '^1'))
        @Expect(true, satisfies('1.0.0', '^1.0'))
        @Expect(true, satisfies('1.0.0', '^1.0.0'))
        @Expect(true, satisfies('1.2.0', '^1.0.0'))
        @Expect(true, satisfies('v1.2.0', '^1.0.0'))
        @Expect(false, satisfies('2.0.0', '^1.0.0'))
        @Expect(false, satisfies('1.0.0', '^1.2.0'))
        @Expect(false, satisfies('1.0.1', '^1.2.0'))
        @Expect(true, satisfies('1.3.4', '^1.2.3'))
        @Expect(false, satisfies('2.0.0', '^1.2.3'))
        @Expect(false, satisfies('0.3.0', '^0.2.3'))
        @Expect(false, satisfies('0.0.4', '^0.0.3'))
    }
    @TestCase
    func test1() {
        @Expect(true, satisfies('1.2.0', '>1.0.0'))
        @Expect(false, satisfies('1.2.0', '<1.0.0'))
        @Expect(true, satisfies('1.0.0', '<=1.0.0'))
        @Expect(true, satisfies('1.0.0', '<=2.0.0'))
        @Expect(false, satisfies('1.0.1', '1.0.0'))
        @Expect(true, satisfies('1.0.0', '1.0.0'))
        @Expect(true, satisfies('10.1.8', '>10.0.4'))
        @Expect(true, satisfies('10.1.8', '>=10.0.4'))
        @Expect(true, satisfies('10.0.1', '=10.0.1'))
        @Expect(false, satisfies('10.0.1', '=10.1.*'))
        @Expect(true, satisfies('10.1.1', '<10.2.2'))
        @Expect(false, satisfies('10.1.1', '<10.0.2'))
        @Expect(true, satisfies('10.1.1', '<=10.2.2'))
        @Expect(true, satisfies('10.1.1', '<=10.1.1'))
        @Expect(false, satisfies('10.1.1', '<=10.0.2'))
        @Expect(true, satisfies('10.1.1', '>=10.0.2'))
        @Expect(true, satisfies('10.1.1', '>=10.1.1'))
        @Expect(false, satisfies('10.1.1', '>=10.2.2'))
        @Expect(true, satisfies('11.0.0', '>=10.1.1'))
        @Expect(true, satisfies('3', '3.x.x'))
        @Expect(true, satisfies('3.3', '3.x.x'))
        @Expect(true, satisfies('3.3.3', '3.x.x'))
        @Expect(true, satisfies('3.x.x', '3.3.3'))
        @Expect(true, satisfies('3.3.3', '3.X.X'))
        @Expect(true, satisfies('3.3.3', '3.3.x'))
        @Expect(true, satisfies('3.3.3', '3.*.*'))
        @Expect(true, satisfies('3.3.3', '3.3.*'))
        @Expect(true, satisfies('3.0.3', '3.0.*'))
        @Expect(false, satisfies('1.1.0', '1.2.x'))
        @Expect(false, satisfies('1.1.0', '2.x.x'))
        @Expect(false, satisfies('2.0.0', '<2.x.x'))
        @Expect(true, satisfies('2.0.0', '<=2.x.x'))
        @Expect(false, satisfies('2.0.0', '>2.x.x'))
    }

    //pre-release versions - https://semver.org/#spec-item-9
    @TestCase
    func testPreLease() {
        @Expect(true, satisfies('1.2.3-beta.4', '~1.2.3-beta.2'))
        @Expect(false, satisfies('1.2.3-beta.1', '~1.2.3-beta.2'))
        @Expect(false, satisfies('1.2.4-beta.2', '~1.2.3-beta.2'))
        @Expect(true, satisfies('1.2.3-beta.4', '^1.2.3-beta.2'))
        @Expect(false, satisfies('1.2.4-beta.2', '^1.2.3-beta.2'))
        @Expect(false, satisfies('2.0.0', '^1.2.3-beta.2'))
        @Expect(true, satisfies('0.0.3-beta.2', '^0.0.3-beta'))
        @Expect(true, satisfies('0.0.3-pr.2', '^0.0.3-beta'))
        @Expect(false, satisfies('0.0.4', '^0.0.3-beta'))
    }

    //comparator sets - https://docs.npmjs.com/cli/v6/using-npm/semver#ranges
    @TestCase
    func testComparatorSets() {
        @Expect(false, satisfies('1.1.0', '>=1.2.7 <1.3.0'))
        @Expect(true, satisfies('1.2.9', '>=1.2.7 <1.3.0'))
        @Expect(false, satisfies('1.3.0', '>=1.2.7 <1.3.0'))
        @Expect(true, satisfies('1.2.9', '   >=1.2.7     <1.3.0 '))
        @Expect(false, satisfies('1.3.0', '   >=1.2.7     <1.3.0 '))
        @Expect(true, satisfies('1.2.7', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(true, satisfies('1.2.9', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(true, satisfies('1.4.6', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(false, satisfies('1.2.8', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(false, satisfies('2.0.0', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(false, satisfies('2.0.0', '1.2.7 || >=1.2.9 <2.0.0'))
        @Expect(true, satisfies('1.4.6', '  1.2.7  || >=1.2.9    <2.0.0   '))
        @Expect(false, satisfies('2.0.0', '  1.2.7  || >=1.2.9    <2.0.0   '))
        @Expect(false, satisfies('1.0.0', '1.2.3 - 2.3.4'))
        @Expect(true, satisfies('1.2.3', '1.2.3 - 2.3.4'))
        @Expect(true, satisfies('1.5.1', '1.2.3 - 2.3.4'))
        @Expect(true, satisfies('2.3.4', '1.2.3 - 2.3.4'))
        @Expect(false, satisfies('2.4.0', '1.2.3 - 2.3.4'))
        @Expect(true, satisfies('12.25.0', '^12.22.0 || ^14.17.0 || >=16.0.0'))
        @Expect(true, satisfies('14.25.0', '^12.22.0 || ^14.17.0 || >=16.0.0'))
        @Expect(true, satisfies('17', '^12.22.0 || ^14.17.0 || >=16.0.0'))
        @Expect(false, satisfies('15', '^12.22.0 || ^14.17.0 || >=16.0.0'))
    }

    //malformed input - https://docs.npmjs.com/cli/v6/using-npm/semver#hyphen-ranges-xyz---abc

    @TestCase
    func testMalformed() {
        @Expect(false, satisfies('1.2.3', '> 1.2.3'))
        @Expect(true, satisfies('1.2.4', '> 1.2.3'))
        @Expect(false, satisfies('1.2.3', '> 1.2.3 < 1.2.5'))
        @Expect(true, satisfies('1.2.4', '> 1.2.3 < 1.2.5'))
        @Expect(true, satisfies('0.0.0', '> 1.2.3 <=  1.2.5   ||   0.0.0'))
        @Expect(true, satisfies('1.2.5', '> 1.2.3 <=  1.2.5   ||   0.0.0'))
        @Expect(false, satisfies('1.3.0', '> 1.2.3 <=  1.2.5   ||   0.0.0'))
    }
}
