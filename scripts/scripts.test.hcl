test "script" "seed_and_count" {
  schema {
    url = "file://schema.sql"
  }
  script "exec" {
    file = "scripts.script.hcl"
    run  = "^seed_users$"
  }
  script "query" {
    file  = "scripts.script.hcl"
    run   = "^active_users$"
    match = "2"
  }
}
