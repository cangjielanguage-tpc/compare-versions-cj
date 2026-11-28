package compareVersions

import std.regex.*
import std.collection.ArrayList
/**
 * 版本范围匹配
 * Match [npm semver](https://docs.npmjs.com/cli/v6/using-npm/semver) version range.
 *
 * @param version 要匹配的版本号。 Version number to match
 * @param range 版本范围模式。Range pattern for version
 * @returns 如果版本号在范围内返回`true`，否则返回`false`。 `true` if the version number is within the range, `false` otherwise.
 *
 * @example
 * ```
 * satisfies('1.1.0', '^1.0.0'); // return true
 * satisfies('1.1.0', '~1.0.0'); // return false
 * ```
 */
func satisfies(version: String, range: String): Bool {
    var iRange = regReplace(Regex("([><=]+)\\s+"), range)
    if (iRange.contains('||')) {
        var arr = iRange.split('||', removeEmpty: true)
        for (item in arr) {
            if (satisfies(version, item)) {
                return true
            }
        }
        return false
    } else if (iRange.contains(" - ")) {
        var arr = iRange.split(" - ", 2);
        return satisfies(version, ">=${arr[0]} <=${arr[1]}");
    } else if (iRange.contains(' ')) {
        var arr = iRange.trimAscii().split(' ', removeEmpty: true)
        for (item in arr) {
            if (!satisfies(version, item)) {
                return false
            }
        }
        return true
    }
    // if no range operator then "="

    let op = getOp(iRange)

    // if gt/lt/eq then operator compare
    if (op != '^' && op != '~') {
        return compare(version, iRange, op);
    }

    // else range of either "~" or "^" is assumed
    let va = validateAndParse(version);
    let ra = validateAndParse(range);
    if(ra[1]==''){
        ra[1]='x'
    }
    if(ra[2]==''){
        ra[2]='x'
    }

    // validate pre-release

    if (ra[4] !='') {
        if (va[4]=='') {
            return false
        }
        if (compareSegments(va.toArray().slice(0,3), ra.toArray().slice(0,3)) != 0) {
            return false
        }
        if (compareSegments(va[4].split('.'), ra[4].split('.')) == -1) {
            return false
        }
    }

    // first non-zero number
    var nonZero = firstNonZero(ra) + 1;

    // pointer to where segments can be >=
    var i = nonZero
    if (op == '~') {
        i = 2
    }

    // before pointer must be equal
    if (compareSegments(va.toArray().slice(0, i), ra.toArray().slice(0, i)) != 0) {
        return false;
    }

    // after pointer must be >=
    if (compareSegments(va.toArray().slice(i, va.size - i), ra.toArray().slice(i, ra.size - i)) == -1) {
        return false
    }

    return true;
}

internal func firstNonZero(arr: ArrayList<String>): Int {
    var i = 0
    while (i < arr.size) {
        if (arr[i] != '0') {
            return i
        }
        i++
    }
    return -1
}

private func getOp(range: String): String {
    let regOp = Regex("^([<>=~^]+)")
    var op: String = '='
    let m = regOp.matcher(range)
    match (m.find()) {
        case Some(s) => if (s.groupCount() > 0) {
            op = s.matchString(1)
        }
        case None => return op
    }
    return op
}

private func regReplace(reg: Regex, str: String): String {
    var res = str
    while (true) {
        var r = reg.matcher(res)
        match (r.find()) {
            case Some(s) => if (s.groupCount() > 0) {
                res = r.replace(s.matchString(1), 0)
            }
            case None => return res
        }
    }
    return res
}
