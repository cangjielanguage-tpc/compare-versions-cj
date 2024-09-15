package compareVersions

import std.convert.Parsable
import std.regex.*
import std.math.*

/**
 * Allowed arithmetic operators
 */
// type CompareOperator = '>' | '>=' | '=' | '<' | '<=' | '!=';

let semver = Regex(
    "^[v^~<>=]*?(\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+)(?:\\.([x*]|\\d+))?(?:-([\\da-z\\-]+(?:\\.[\\da-z\\-]+)*))?(?:\\+[\\da-z\\-]+(?:\\.[\\da-z\\-]+)*)?)?)?$"
)

func isWildcard(s: String): Bool {
    return s == '*' || s == 'x' || s == 'X';
}

func isNumber(s: String): Bool {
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
    if (isNumber(a) && isNumber(b)) {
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
    var i=0;
    while(i<maxSize){
        let r = compareStrings(safeGet(a,i) , safeGet(b,i));
        if (r != 0){
            return r;  
        } 
        i++
    }
    return 0;
}

func safeGet(arr:Array<String>,i:Int) :String {
    if(arr.size>i){
        return arr[i];
    }
    
    return "0";
}