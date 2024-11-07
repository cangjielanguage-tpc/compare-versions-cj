package compareVersions

import std.regex.*
import std.collection.ArrayList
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
            if (satisfies(version, item)) {
                return true
            }
        }
        return false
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

    // validate pre-release

    if (ra.size >= 4) {
        if (va.size < 4) {
            return false
        }
        if (compareSegments(va.toArray(), ra.toArray()) != 0) {
            return false
        }
        if (compareSegments(va[3].split('.'), ra[3].split('.')) == -1) {
            return false
        }
    }
    
    // first non-zero number
    var nonZero = firstNonZero(va) + 1;

    // pointer to where segments can be >=
    var i = nonZero
    if(op == '~'){
        i=2
    }  

    // before pointer must be equal
    if (compareSegments(va.toArray().slice(0, i), ra.toArray().slice(0, i)) != 0){
         return false;
    }

    // after pointer must be >=
    if (compareSegments(va.toArray().slice(0,i), ra.toArray().slice(0,i)) == -1) {return false}
     
    return true;
}
private func firstNonZero(arr:ArrayList<String>):Int{
    var i=0
    while(i<arr.size){
        if(arr[i]!='0'){
            return i
        }
        i++
    }
    return i
}

private func getOp(range: String): String {
    let regOp = Regex("^([<>=~^]+)")
    var op: String = '='
    let m = regOp.matcher(range)
    match (m.find()) {
        case Some(s) => if (s.groupNumber() > 0) {
            op = s.matchStr(1)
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
            case Some(s) => if (s.groupNumber() > 0) {
                res = r.replace(s.matchStr(1), 0)
            }
            case None => return res
        }
    }
    return res
}
