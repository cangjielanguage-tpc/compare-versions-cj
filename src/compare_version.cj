package compareVersions
/**
 * Compare [semver](https://semver.org/) version strings to find greater, equal or lesser.
 * @param v1 - First version to compare
 * @param v2 - Second version to compare
 * @returns Numeric value
 */
func compareVersions(v1: String, v2: String): Int {
    return compareSegments(v1.split('.'), v2.split('.'));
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
