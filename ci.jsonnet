{
  local graalvmBuild = {
    targets: ['gate'],
    timelimit: '00:59:59',
    run+: [
      ['mvn', 'clean'],
      ['mvn', 'package', '-Pnative'],
      ['./sl', 'language/tests/Add.sl'],
      ['./standalone/target/slnative', 'language/tests/Add.sl'],
      ['./generate_parser.sh'],
      ['mvn', 'package'],
      ['./sl', 'language/tests/Add.sl'],
    ]
  },

  local graalvm = {
    downloads+: {
      JAVA_HOME: { name: 'graalvm-community-java25', version: '25.6.5.1', platformspecific: true },
    },
  },

  local linux = {
    capabilities+: ['linux', 'amd64'],
    packages+: {
      maven: '==3.9.10',
      devtoolset: '==12',
    },
    docker: {
      image: "buildslave_ol8",
      mount_modules: true,
    },
  },

  local darwin = {
    capabilities+: ["darwin", "!darwin_sierra", "!darwin_mojave", "!darwin_catalina", "aarch64"],
    downloads+: {
      MAVEN_HOME: { name: 'maven', version: '3.9.10', platformspecific: false },
    },
    setup+: [
      ['set-export', 'PATH', '$MAVEN_HOME/bin:$PATH'],
    ],
    environment+: {
      MACOSX_DEPLOYMENT_TARGET: '10.11',
    },
  },

  local fixDarwinJavaHome = {
    environment+: {
      JAVA_HOME: '$JAVA_HOME/Contents/Home'
    },
  },

  builds: [
    graalvmBuild + linux + graalvm + { name: 'linux-graalvm' },

    graalvmBuild + darwin + fixDarwinJavaHome + graalvm + { name: 'darwin-graalvm' },

    # Blocked by the sl script being unable to find maven repo
  ],
}
