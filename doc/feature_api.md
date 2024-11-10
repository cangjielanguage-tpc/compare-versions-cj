# API说明
## 1 版本号对比
```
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
public func compareVersions(v1: String, v2: String): Int
```
## 2 更好理解的版本对比
```
/**
 * 使用指定的比较符进行版本对比，更好理解的版本对比
 * Compare [semver](https://semver.org/) version strings using the specified operator.
 *
 * @param v1 第一个版本号 First version to compare
 * @param v2 第二个版本号 Second version to compare
 * @param op 对比符号 Allowed arithmetic operator to use
 * @returns 如果两个版本的关系和对比符一致，返回`true`，否则返回`false`。 `true` if the comparison between the firstVersion and the secondVersion satisfies the operator, `false` otherwise.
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
public func compare(v1: String, v2: String, op: String)
```
## 3 版本号验证

```
/**
 * 版本号验证
 * Validate [semver](https://semver.org/) version strings.
 *
 * @param version 待验证的版本号 Version number to validate
 * @returns 有效的版本号返回`true`，否则返回 `false`。`true` if the version number is a valid semver version number, `false` otherwise.
 *
 * @example
 * ```
 * validate('1.0.0-rc.1'); // return true
 * validate('1.0-rc.1'); // return false
 * validate('foo'); // return false
 * ```
 */
public func validate(version: String): Bool
```
## 4 严格的版本号验证

```
/**
 * 严格的版本号验证，不接受通配符和版本范围。
 * Validate [semver](https://semver.org/) version strings strictly. Will not accept wildcards and version ranges.
 *
 * @param version 待验证的版本号。 Version number to validate
 * @returns 有效的版本号返回`true`，否则返回 `false`。`true` if the version number is a valid semver version number `false` otherwise
 *
 * @example
 * ```
 * validate('1.0.0-rc.1'); // return true
 * validate('1.0-rc.1'); // return false
 * validate('foo'); // return false
 * ```
 */
func validateStrict(version: String):Bool
```
## 5 版本号排序函数

```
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
public func versionComparator(v1: String, v2: String): Ordering 
```
## 6 版本范围匹配

```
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
func satisfies(version: String, range: String): Bool
```