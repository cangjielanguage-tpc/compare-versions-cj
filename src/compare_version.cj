package compareVersions
/**
 * Compare [semver](https://semver.org/) version strings to find greater, equal or lesser.
 * @param v1 - First version to compare
 * @param v2 - Second version to compare
 * @returns Numeric value
 */
func compareVersions(v1: String, v2: String): Int {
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

func versionComparator(v1: String, v2: String): Ordering {
    let res: Int = compareVersions(v1, v2)
    if (res > 0) {
        return Ordering.GT
    } else if (res < 0) {
        return Ordering.LT
    }
    return Ordering.EQ
}
