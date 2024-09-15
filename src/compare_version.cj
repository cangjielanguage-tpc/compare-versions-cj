package compareVersions
/**
 * Compare [semver](https://semver.org/) version strings to find greater, equal or lesser.
 * @param v1 - First version to compare
 * @param v2 - Second version to compare
 * @returns Numeric value 
 */
func compareVersions(v1:String,v2:String): Int{
    return compareSegments(v1.split('.'), v2.split('.'));
}