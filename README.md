<div align="center">
<h1>compare-versions4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.55.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-0.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/readme-image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍
### 1.1 项目特性
欢迎使用compare-versions4cj, 这是一个版本对比工具类。
仓颉原生版本对比工具类。已适配仓颉0.55.3 版本，无第三方依赖库

API设计参考如下项目：
https://www.npmjs.com/package/compare-versions

### 1.2 项目计划

## <img alt="" src="./doc/readme-image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── CHANGELOG
├── cjpm.toml
├── doc
    └── readme-image
|
└── src
    ├── compare_version.cj
    ├── main.cj
    └── util.cj
```

### 2.2 接口说明

## <img alt="" src="./doc/readme-image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

### 3.2 版本对比

如果第一个版本更新，返回1，如果版本相同返回0,如果第二个版本更新返回-1。 下面是测试用例

```cangjie
import compareVersions.compareVersions

compareVersions('11.1.1', '10.0.0') //  1
compareVersions('10.0.0', '10.0.0') //  0
compareVersions('10.0.0', '11.1.1') // -1
```

### 3.3 更容易理解的版本对比

 `compare` 函数是更好理解的比较方法:

```cangjie
import compareVersions.compare

compare('10.1.8', '10.0.4', '>')  // true
compare('10.0.1', '10.0.1', '=')  // true
compare('10.1.1', '10.2.2', '<')  // true
compare('10.1.1', '10.2.2', '<=') // true
compare('10.1.1', '10.2.2', '>=') // false
```

### 3.3 版本号验证

验证版本是否合法，返回Bool:

```cangjie
import compareVersions.validate

validate('1.0.0-rc.1'); // true
validate('1.0-rc.1');   // false
validate('foo');        // false
```

### 3.4 严格的版本号验证

根据 semver.org 的描述，严格验证版本号; 3个整数, 没有通配符, 没有0或者v前缀等:

```cangjie
import compareVersions.validateStrict

validateStrict('1.0.0');      // true
validateStrict('1.0.0-rc.1'); // true
validateStrict('1.0');        // false
validateStrict('1.x');        // false
validateStrict('v1.02');      // false
```

### 3.5 版本号排序

```cangjie
import std.sort.*
import compareVersions.versionComparator

  let versions = [
        '1.1.9',
        '1.1.3',
        '1.1.5'
      ] 
  versions.sortBy(comparator: versionComparator);
    /*
    [
    '1.1.3',
    '1.1.5',
    '1.1.9'
    ]
    */
```

## <img alt="" src="./doc/readme-image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由梁竣峰实现并维护。技术支持和意见反馈请提Issue。

本项目基于 MIT，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目commiter：[@梁竣峰](https://gitcode.com/nutuml)
