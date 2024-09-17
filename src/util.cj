package compareVersions

import std.convert.Parsable
import std.regex.*
import std.math.*
import std.collection.*

/**
 * Allowed arithmetic operators
 */
// type CompareOperator = '>' | '>=' | '=' | '<' | '<=' | '!=';

let semver = Regex(
    "^[v^~<>=]*?(\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+))?(?:-([\\da-z\\-]+(?:\\.[\\da-z\\-]+)*))?(?:\\+[\\da-z\\-]+(?:\\.[\\da-z\\-]+)*)?)?)?$",
    RegexOption().ignoreCase()
)

func isWildcard(s: String): Bool {
    return s == '*' || s == 'x' || s == 'X';
}

func isInt(s: String): Bool {
    let res = Int.tryParse(s)
    if (res.isSome()) {
        return true
    }
    return false
}

func compareStrings(a: String, b: String): Int {
    if (isWildcard(a) || isWildcard(b)) {
        return 0;
    }
    if (isInt(a) && isInt(b)) {
        let ai = Int.parse(a)
        let bi = Int.parse(b)
        if (ai > bi) {
            return 1;
        }
        if (ai < bi) {
            return -1;
        }
        return 0;
    }
    if (a > b) {
        return 1;
    }
    if (a < b) {
        return -1;
    }
    return 0;
};

func compareSegments(a: Array<String>, b: Array<String>) {
    let maxSize = max(a.size, b.size)
    var i = 0;
    while (i < maxSize) {
        let r = compareStrings(safeGet(a, i), safeGet(b, i));
        if (r != 0) {
            return r;
        }
        i++
    }
    return 0;
}

func safeGet(arr: Array<String>, i: Int): String {
    if (i < 0 || i >= arr.size || arr[i].size==0) {
        return "0"
    }

    return arr[i];
}

func validateAndParse(version: String): ArrayList<String> {
    let m = semver.matcher(version)

    var matchData = m.find()
    let arr = ArrayList<String>()
    match (matchData) {
        case Some(s) => if (s.groupNumber() > 0) {
            for (i in 1..=s.groupNumber()) {
                arr.append(s.matchStr(i))
            }
        }
        case None => throw IllegalArgumentException('Invalid argument not valid semver ${version} received)')
    }
    // 不足5位需要补全
    while(arr.size<5){
        arr.append('')
    }
    return arr;
}

extend<T> ArrayList<T>{
    func pop():Option<T>{
        let idx = this.size -1
        if(idx>=0){
            let res = this.get(idx)
            this.remove(idx)
            return res
        }
        return Option<T>.None
    }
}