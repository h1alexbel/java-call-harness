# Java Call Harness

[![typst](https://github.com/h1alexbel/java-call-harness/actions/workflows/typst.yml/badge.svg)](https://github.com/h1alexbel/java-call-harness/actions/workflows/typst.yml)

Generation of Method Call Chains in Java Programs for Static Analysis.

<!-- markdownlint-disable-next-line MD059 -->
Generated PDFs are [here](https://www.h1alexbel.xyz/java-call-harness/).

**Motivation**. Analyzing methods in isolation may not capture relevant
relationships between object initialization and subsequent method execution.
Generated harnesses provide a unified representation of these interactions,
making them available to static analysis.

## Overview

Suppose we have this Java class:

```java
class A {
  String value;

  A() {
    value = null;
  }

  A(String s) {
    value = s;
  }

  void foo() {
    value.toString(); // NullPointerException here!
  }
}
```

To analyze its construction-method dependency, we create harness method for each
constructor. This harness method invokes all the non-static, non-private
methods of the object.

Generated harness for `A()`:

```java
void h0(boolean c0) {
    A a = new A();
    if (c0) {
        a.foo(); // NPE can be detected, if c0=true
    }
}
```

Generated harness for `A(String s)`:

```java
void h0(String A$s, boolean c0) {
    A a = new A(A$s);
    if (c0) {
        a.foo(); // save path
    }
}
```

## How It Works

TBD..
