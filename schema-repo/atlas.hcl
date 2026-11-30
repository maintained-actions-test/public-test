env "test" {
  url = "sqlite://local.db"
  dev = "sqlite://file?mode=memory"
  schema {
    src = "file://schema.lt.hcl"
    repo {
      name = "gha-atlas-action-test"
    }
  }
}
