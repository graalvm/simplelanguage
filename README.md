# SimpleLanguage

A simple demonstration language built using Truffle for GraalVM.

SimpleLanguage is heavily documented to explain the how and why of writing a
Truffle language. A good way to find out more is to read the source with
comments. Start reading [here](https://github.com/graalvm/simplelanguage/blob/master/language/src/main/java/com/oracle/truffle/sl/SLLanguage.java).
We also like to encourage people to clone the repository and start hacking.

This repository is licensed under the permissive UPL licence. Fork it to begin
your own Truffle language.

For instructions on how to get started please refer to [our website](http://www.graalvm.org/docs/graalvm-as-a-platform/implement-language/)

# Building for a JVM

Set `JAVA_HOME` to [GraalVM Community 25.6.5.1](https://github.com/graalvm/graalvm-ce-builds/releases/tag/graal-25.6.5.1)
and use Maven 3.9 or later.

```sh
mvn package
./sl language/tests/HelloWorld.sl
```

SimpleLanguage uses the bytecode interpreter by default. To run the same program
with the AST interpreter, use `./sl --sl.UseBytecode=false language/tests/HelloWorld.sl`.

# Building a Native Image

```sh
mvn package -Pnative
./standalone/target/slnative language/tests/HelloWorld.sl
```
