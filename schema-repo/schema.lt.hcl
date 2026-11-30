schema "main" {}

table "t1" {
  schema = schema.main
  column "c" {
    type = int
  }
}
