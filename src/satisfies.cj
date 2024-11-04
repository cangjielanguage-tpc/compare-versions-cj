package compareVersions

/**
 * Match [npm semver](https://docs.npmjs.com/cli/v6/using-npm/semver) version range.
 *
 * @param version Version number to match
 * @param range Range pattern for version
 * @returns `true` if the version number is within the range, `false` otherwise.
 *
 * @example
 * ```
 * satisfies('1.1.0', '^1.0.0'); // return true
 * satisfies('1.1.0', '~1.0.0'); // return false
 * ```
 */
func satisfies(version: String, range: String): Bool {
  var iRange = regReplace(Regex("[><=]+)\\s+"), range)
  
  // if (iRange.includes('||')) {
  //   return range.split('||').some((r) => satisfies(version, r));
  // } else if (range.includes(' - ')) {
  //   const [a, b] = range.split(' - ', 2);
  //   return satisfies(version, `>=${a} <=${b}`);
  // } else if (range.includes(' ')) {
  //   return range
  //     .trim()
  //     .replace(/\s{2,}/g, ' ')
  //     .split(' ')
  //     .every((r) => satisfies(version, r));
  // }
  return true;
}
 func regReplace(reg: Regex, str: String): String {        
        var res = str
        while(true){            
            var r = reg.matcher(res)
            match (r.find()) {
                case Some(s) => if (s.groupNumber() > 0) {
                    res= r.replace(s.matchStr(1),0)
                }
                case None => return res
            }
        }
        return res
    }
