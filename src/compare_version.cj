package compareVersions
/**
 * 版本号对比，如果第一个版本更新，返回1，如果版本相同返回0,如果第二个版本更新返回-1。 
 * Compare [semver](https://semver.org/) version strings to find greater, equal or lesser.
 * @param v1 - 第一个版本号 First version to compare
 * @param v2 - 第二个版本号 Second version to compare
 * @returns 数字值 Numeric value
 * 
 * @example
 * ```
 * compareVersions('11.1.1', '10.0.0') //  1
 * compareVersions('10.0.0', '10.0.0') //  0
 * compareVersions('10.0.0', '11.1.1') // -1
 * ```
 */
public func compareVersions(v1: String, v2: String): Int {
    let n1 = validateAndParse(v1);
    let n2 = validateAndParse(v2);

    let p1 = n1.pop().getOrThrow()
    let p2 = n2.pop().getOrThrow()

    // validate numbers
    let r = compareSegments(n1.toArray(), n2.toArray());
    if (r != 0) {
        return r
    }

    // validate pre release
    if (p1.size>0 && p2.size>0) {
        return compareSegments(p1.split('.'), p2.split('.'));
    } else if (p1.size>0) {
        return -1
    } else if (p2.size>0) {
        return 1
    }
    return 0
}
/**
 * 版本号排序函数 
 
 * @param v1 - 第一个版本号 First version to compare
 * @param v2 - 第二个版本号 Second version to compare
 * @returns Ordering 枚举
 * 
 * @example
 * ```
 * let versions = ['1.1.9','1.1.3','1.1.5'] 
 * versions.sortBy(comparator: versionComparator); //排序后 ['1.1.3','1.1.5','1.1.9']
 * ```
 */
public func versionComparator(v1: String, v2: String): Ordering {
    let res: Int = compareVersions(v1, v2)
    if (res > 0) {
        return Ordering.GT
    } else if (res < 0) {
        return Ordering.LT
    }
    return Ordering.EQ
}
