package compareVersions

import std.collection.*


let operatorResMap: HashMap<String, Array<Int>> = HashMap<String, Array<Int>>(
    [
        ('>', [1]),
        ('>=', [0, 1]),
        ('=', [0]),
        ('<=', [-1, 0]),
        ('<', [-1]),
        ('!=', [-1, 1])
    ]
)

/**
 * Compare [semver](https://semver.org/) version strings using the specified operator.
 *
 * @param v1 First version to compare
 * @param v2 Second version to compare
 * @param op Allowed arithmetic operator to use
 * @returns `true` if the comparison between the firstVersion and the secondVersion satisfies the operator, `false` otherwise.
 *
 * @example
 * ```
 * compare('10.1.8', '10.0.4', '>'); // return true
 * compare('10.0.1', '10.0.1', '='); // return true
 * compare('10.1.1', '10.2.2', '<'); // return true
 * compare('10.1.1', '10.2.2', '<='); // return true
 * compare('10.1.1', '10.2.2', '>='); // return false
 * ```
 */

func compare(v1: String, v2: String, op: String){
  // validate input operator
  assertValidOperator(op);

  // since result of compareVersions can only be -1 or 0 or 1
  // a simple map can be used to replace switch
  let res = compareVersions(v1, v2);

  return operatorResMap.get(op).getOrThrow().contains(res);
};


func assertValidOperator(op: String) {
    if (!operatorResMap.contains(op)) {
        throw IllegalArgumentException("Invalid operator, expected one of ${join(operatorResMap.keys().toArray(),',')}");
    }
}

func join(arr: Array<String>, sperator: String): String {
    let sb: StringBuilder = StringBuilder();
    for (t in arr) {
        if (sb.size > 0) {
            sb.append(sperator)
        }
        sb.append(t)
    }
    return sb.toString()
}
