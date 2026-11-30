env "dev" {
  dev = "sqlite://dev?mode=memory"
  test {
    script {
      src = ["scripts.test.hcl"]
    }
  }
}
