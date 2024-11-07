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
    func test1() {
        @Expect(true, satisfies('1.2.0', '>1.0.0'))
        @Expect(false, satisfies('1.0.0', '~1.0.1'))

       
  
  /*
      ['1.0.1', '~1.0.1', true],
      ['1.2.5', '~1.2.3', true],
      ['1.3.0', '~1.2.3', false],
      ['1.2.5', '~1.2', true], // (Same as 1.2.x)
      ['1.3.0', '~1.2', false], // (Same as 1.2.x)
      ['1.0.0', '~1', true], // (Same as 1.x)
      ['2.0.0', '~1', false], // (Same as 1.x)
      ['0.2.5', '~0.2.3', true],
      ['0.3.0', '~0.2.3', false],
      ['0.2.5', '~0.2', true], // (Same as 0.2.x)
      ['0.3.0', '~0.2', false], // (Same as 0.2.x)
      ['0.0.0', '~0', true], // (Same as 0.x)
      ['0.1.2', '~0', true], // (Same as 0.x)
      ['1.0.0', '~0', false], // (Same as 0.x)
    */
    }
   

}
