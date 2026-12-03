---
title: 不同的Java版本范围与其对应的Minecraft版本-Differnet Java/JDK version ranges and their corresponding Minecraft versions
comments: true
toc: true
date: 2026-12-03 19:52:39
updated:
tags:
  - Minecraft
  - Java
  - Minecraft Java edition
categories:
description: 统计了Java Minecraft从1.0-26.3正式版（包含愚人节版本）分别所需的Java版本，为了日后部署多个不同版本的Minecraft服务器时不用为来回切换Java版本试错而感到烦恼，本文详细列举了每个Minecraft正式版和愚人节版本的Java版本需求区间并制成表格供读者参考。
cover: /images/image1.png
sticky:
---
# Minecraft 正式版 Java 版本要求统计（含愚人节版本）

> 数据截止：2026-11-28 ｜ 版本清单：Mojang piston-meta `version_manifest_v2`（927 个版本）  
> 覆盖：**103 个正式版**（1.0 → 26.3）+ **10 个愚人节版本**

---

## 摘要

一个 Minecraft 版本需要的 Java 版本是一个下限清晰、上限模糊的区间：**下限由客户端 jar 的类文件版本决定，上限没有官方约束（JVM 向后兼容），实际受 LWJGL 等本地库制约**。为了方便读者与作者日后部署多个不同版本的Minecraft服务器时不用为来回切换Java版本试错而感到烦恼，本文详细列举了每个Minecraft正式版和愚人节版本的Java版本需求区间并制成表格供读者和作者参考。

<!-- more -->

---
历史上只有 6 个下限版本的切换：
| 硬性最低 Java | 类文件版本 | 正式版区间 | 版本数 | 快照台阶点 | 实际可运行范围 |
|---|---|---|---|---|---|
| **Java 5** | 49 | 1.0 – 1.5.2 | 16 | — | 5 – 8 |
| **Java 6** | 50 | 1.6.1 – 1.11.2 | 33 | 13w16a | 6 – 8 |
| **Java 8** | 52 | 1.12 – 1.16.5 | 20 | 17w13a | 8 – 17 |
| **Java 16** | 60 | 1.17 – 1.17.1 | 2 | 21w19a | 16 – 17 |
| **Java 17** | 61 | 1.18 – 1.20.4 | 13 | 1.18-pre2 | 17 – 21 |
| **Java 21** | 65 | 1.20.5 – 1.21.11 | 14 | 24w14a | 21 – 25 |
| **Java 25** | 69 | 26.1 – 26.3 | 5 | 26.1-snapshot-1 | 25 起 |


---

## 检验方法

1. **硬性最低 Java = 类文件版本**。每个客户端 jar 的 class 文件头 `0xCAFEBABE` 后的第 6–7 字节是编译目标：49=Java5、50=Java6、52=Java8、60=16、61=17、65=21、65=21、69=25。JVM 对低版本类文件完全向后兼容，因此这是「能不能加载」的铁下限。
2. **探测方式**：对 112 个版本逐个用 HTTP Range 只取 jar 中央目录 + 抽样 10 个 class 头部（每版本仅几 KB），全部实测成功。
3. **启动器的 `javaVersion.majorVersion` 不是历史下限**：实测显示 1.0–1.16.5 的该字段全部被 Mojang 事后补写为 `8`（`jre-legacy`，即「今天的启动器统一用 Java 8 跑老版本」），1.6.1–1.6.4 甚至没有该字段。若以它推导历史会得出「1.0 需要 Java 8」的错误结论。
4. **实际可运行范围没有官方上限**。上限取决于本地库：≤1.12.2 使用 **LWJGL 2**，在新 JVM 上因反射/Unsafe 收紧而普遍崩溃，社区共识上限 Java 8；1.13+ 换用 **LWJGL 3**，对新 JVM 兼容良好。表中上限为社区实测共识，标「未广泛验证」处请以实测为准。

---

## 六个 Java 版本的切换点

| 切换 | 首个快照 | 快照日期 | 首个正式版 | 备注 |
|---|---|---|---|---|
| Java 5 → 6 | `13w16a` | 2013-04-21 | 1.6.1 | 1.6 开发周期首个快照 |
| Java 6 → 8 | `17w13a` | 2017-03-30 | 1.12 | 17w06a（1.12 首快照）仍是类文件 50 |
| Java 8 → 16 | `21w19a` | 2021-05-12 | 1.17 | 1.17 开发周期中途切换 |
| Java 16 → 17 | `1.18-pre2` | 2021-11-16 | 1.18 | **反直觉**：整个 1.18 开发周期（21w37a–1.18-pre1）类文件仍是 60 |
| Java 17 → 21 | `24w14a` | 2024-04-03 | 1.20.5 | 1.20.5 开发周期中途切换 |
| Java 21 → 25 | `26.1-snapshot-1` | 2025-12-16 | 26.1 | 2026 年 3 月发布随 26.1（Tiny Takeover） |

启动器内置 JRE 组件演进：`jre-legacy`(Java 8) → `java-runtime-alpha`(16) → `java-runtime-beta`/`gamma`(17) → `java-runtime-delta`(21) → `java-runtime-epsilon`(25)。

---

## 全部正式版逐版本明细

### Java 5 时代：1.0 – 1.5.2（2011-11-18 ~ 2013-04-25，16 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.0 | 2011-11-18 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.1 | 2012-01-11 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.2.1 | 2012-02-29 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.2.2 | 2012-02-29 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.2.3 | 2012-03-01 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.2.4 | 2012-03-21 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.2.5 | 2012-03-29 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.3.1 | 2012-07-31 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.3.2 | 2012-08-15 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.4.2 | 2012-11-24 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.4.4 | 2012-12-13 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.4.6 | 2012-12-19 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.4.5 | 2012-12-19 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.4.7 | 2012-12-27 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.5.1 | 2013-03-20 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |
| 1.5.2 | 2013-04-25 | 49 | **Java 5** | 8（jre-legacy） | Java 5 – 8 | LWJGL 2 |

### Java 6 时代：1.6.1 – 1.11.2（2013-06-28 ~ 2016-12-21，33 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.6.1 | 2013-06-28 | 50 | **Java 6** | —（—） | Java 6 – 8 | LWJGL 2；无启动器字段 |
| 1.6.2 | 2013-07-05 | 50 | **Java 6** | —（—） | Java 6 – 8 | LWJGL 2；无启动器字段 |
| 1.6.4 | 2013-09-19 | 50 | **Java 6** | —（—） | Java 6 – 8 | LWJGL 2；无启动器字段 |
| 1.7.2 | 2013-10-25 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.3 | 2013-12-06 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.4 | 2013-12-09 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.5 | 2014-02-26 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.6 | 2014-04-09 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.7 | 2014-04-09 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.8 | 2014-04-09 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.9 | 2014-04-14 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.7.10 | 2014-05-14 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8 | 2014-09-02 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.1 | 2014-11-24 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.2 | 2015-02-19 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.3 | 2015-02-20 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.4 | 2015-04-17 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.5 | 2015-05-22 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.6 | 2015-05-25 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.7 | 2015-06-05 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.8 | 2015-07-27 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.8.9 | 2015-12-03 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.9 | 2016-02-29 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.9.1 | 2016-03-30 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.9.2 | 2016-03-30 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.9.3 | 2016-05-10 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.9.4 | 2016-05-10 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.10 | 2016-06-08 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.10.1 | 2016-06-22 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.10.2 | 2016-06-23 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.11 | 2016-11-14 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.11.1 | 2016-12-20 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |
| 1.11.2 | 2016-12-21 | 50 | **Java 6** | 8（jre-legacy） | Java 6 – 8 | LWJGL 2 |

### Java 8 时代：1.12 – 1.16.5（2017-06-02 ~ 2021-01-14，20 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.12 | 2017-06-02 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 8（LWJGL 2，9+ 常见崩溃） | LWJGL 2 |
| 1.12.1 | 2017-08-03 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 8（LWJGL 2，9+ 常见崩溃） | LWJGL 2 |
| 1.12.2 | 2017-09-18 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 8（LWJGL 2，9+ 常见崩溃） | LWJGL 2 |
| 1.13 | 2018-07-18 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.13.1 | 2018-08-22 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.13.2 | 2018-10-22 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.14 | 2019-04-23 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.14.1 | 2019-05-13 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.14.2 | 2019-05-27 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.14.3 | 2019-06-24 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.14.4 | 2019-07-19 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.15 | 2019-12-09 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.15.1 | 2019-12-16 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.15.2 | 2020-01-17 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16 | 2020-06-23 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16.1 | 2020-06-24 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16.2 | 2020-08-11 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16.3 | 2020-09-10 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16.4 | 2020-10-29 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |
| 1.16.5 | 2021-01-14 | 52 | **Java 8** | 8（jre-legacy） | Java 8 – 17 | LWJGL 3.2 |

### Java 16 时代：1.17 – 1.17.1（2021-06-08 ~ 2021-07-06，2 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.17 | 2021-06-08 | 60 | **Java 16** | 16（java-runtime-alpha） | Java 16 – 17（更高未广泛验证） | LWJGL 3.2 |
| 1.17.1 | 2021-07-06 | 60 | **Java 16** | 16（java-runtime-alpha） | Java 16 – 17（更高未广泛验证） | LWJGL 3.2 |

### Java 17 时代：1.18 – 1.20.4（2021-11-30 ~ 2023-12-07，13 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.18 | 2021-11-30 | 61 | **Java 17** | 17（java-runtime-beta） | Java 17 – 21 | LWJGL 3.3 |
| 1.18.1 | 2021-12-10 | 61 | **Java 17** | 17（java-runtime-beta） | Java 17 – 21 | LWJGL 3.3 |
| 1.18.2 | 2022-02-28 | 61 | **Java 17** | 17（java-runtime-beta） | Java 17 – 21 | LWJGL 3.3 |
| 1.19 | 2022-06-07 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.19.1 | 2022-07-27 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.19.2 | 2022-08-05 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.19.3 | 2022-12-07 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.19.4 | 2023-03-14 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.20 | 2023-06-02 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.20.1 | 2023-06-12 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.20.2 | 2023-09-20 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.20.3 | 2023-12-04 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |
| 1.20.4 | 2023-12-07 | 61 | **Java 17** | 17（java-runtime-gamma） | Java 17 – 21 | LWJGL 3.3 |

### Java 21 时代：1.20.5 – 1.21.11（2024-04-23 ~ 2025-12-09，14 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 1.20.5 | 2024-04-23 | 65 | **Java 21** | 21（java-runtime-delta） | Java 17 – 21 | LWJGL 3.3 |
| 1.20.6 | 2024-04-29 | 65 | **Java 21** | 21（java-runtime-delta） | Java 17 – 21 | LWJGL 3.3 |
| 1.21 | 2024-06-13 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.1 | 2024-08-08 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.2 | 2024-10-22 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.3 | 2024-10-23 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.4 | 2024-12-03 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.5 | 2025-03-25 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.6 | 2025-06-17 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.7 | 2025-06-30 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.8 | 2025-07-17 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.9 | 2025-09-30 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.10 | 2025-10-07 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |
| 1.21.11 | 2025-12-09 | 65 | **Java 21** | 21（java-runtime-delta） | Java 21 – 25 | LWJGL 3.3 |

### Java 25 时代：26.1 – 26.3（2026-03-24 ~ 2026-09-15，5 个版本）

| 版本 | 发布日期 | 类文件版本 | 硬性最低 Java | 启动器强制 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 26.1 | 2026-03-24 | 69 | **Java 25** | 25（java-runtime-epsilon） | Java 25 起（Java 26 兼容性未广泛验证） | LWJGL 3.3+ |
| 26.1.1 | 2026-04-01 | 69 | **Java 25** | 25（java-runtime-epsilon） | Java 25 起（Java 26 兼容性未广泛验证） | LWJGL 3.3+ |
| 26.1.2 | 2026-04-09 | 69 | **Java 25** | 25（java-runtime-epsilon） | Java 25 起（Java 26 兼容性未广泛验证） | LWJGL 3.3+ |
| 26.2 | 2026-06-16 | 69 | **Java 25** | 25（java-runtime-epsilon） | Java 25 起（Java 26 兼容性未广泛验证） | LWJGL 3.3+ |
| 26.3 | 2026-09-15 | 69 | **Java 25** | 25（java-runtime-epsilon） | Java 25 起（Java 26 兼容性未广泛验证） | LWJGL 3.3+ |

---

## 愚人节版本（10 个）

| 版本 | 日期 | 主题 | 类文件版本 | 硬性最低 Java | 实际可运行范围 | 备注 |
|---|---|---|---|---|---|---|
| 2.0 | 2013-04-01 | Minecraft 2.0（红/蓝/紫） | ≈49（基于 13w11a 推断） | Java 5 | Java 5 – 8 | 唯一不在官方启动器清单的愚人节版；Wiki 标注最低 Java SE 5 |
| 15w14a | 2015-04-01 | 爱与友爱更新 | 50 | Java 6 | Java 6 – 8 |  |
| 1.RV-Pre1 | 2016-03-31 | 潮流更新（USB 充电块） | 50 | Java 6 | Java 6 – 8 | 元数据日期 3 月 31 日 |
| 3D Shareware v1.34 | 2019-04-01 | 复古 3D 共享软件风 | 52 | Java 8 | Java 8 – 17 |  |
| 20w14infinite | 2020-04-01 | 20w14∞ 无限维度 | 52 | Java 8 | Java 8 – 17 |  |
| 22w13oneblockatatime | 2022-04-01 | 一次一个方块 | 61 | Java 17 | Java 17 – 21 |  |
| 23w13a_or_b | 2023-04-01 | 投票更新 | 61 | Java 17 | Java 17 – 21 |  |
| 24w14potato | 2024-04-01 | 毒马铃薯更新 | 61 | Java 17 | Java 17 – 21 |  |
| 25w14craftmine | 2025-04-01 | 合成矿 CraftMine | 65 | Java 21 | Java 21 – 25 |  |
| 26w14a | 2026-04-01 | 牧群更新 Herdcraft | 69 | Java 25 | Java 25 起 |  |

> 愚人节版本跟随当时的正式版台阶：**愚人节版本永远不会比同期正式版要求更高的 Java**。有趣的是 24w14potato（2024-04-01）还停在 Java 17，而 7 天后发布的 1.20.5 周期快照 24w14a 已切到 Java 21。



---

## 数据来源参考

- [Mojang piston-meta version_manifest_v2](https://piston-meta.mojang.com/mc/game/version_manifest_v2.json)（版本清单与每版本 JSON）
- [minecraft.wiki – Tutorial:Update Java](https://minecraft.wiki/w/Tutorial:Update_Java)（老版本 × 新 JVM 兼容性）
- [minecraft.net – Minecraft 26.1 Snapshot 1](https://www.minecraft.net/en-us/article/minecraft-26-1-snapshot-1)（Java 25 强制起点）
- [minecraft.wiki – Java Edition 2.0](https://minecraft.wiki/w/Java_Edition_2.0)（2013 愚人节版）

