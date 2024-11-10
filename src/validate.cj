package compareVersions

import std.regex.*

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
public func validate(version: String): Bool {
    let vd = Regex("^[v\\d]")
    return vd.matcher(version).allCount() > 0 && semver.matcher(version).allCount() > 0;
}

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
public func validateStrict(version: String):Bool {
    let r = Regex(
        "^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(?:-((?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"
    )
    return r.matches(version).isSome()
}
