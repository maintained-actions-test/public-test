script "exec" "seed_users" {
  description = "Create and seed the users table"
  exec "create" {
    sql = "CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, status TEXT NOT NULL)"
  }
  exec "reset" {
    sql = "DELETE FROM users"
  }
  exec "insert" {
    sql         = "INSERT INTO users (id, status) VALUES (1, 'active'), (2, 'active'), (3, 'inactive')"
    expect_rows = 3
  }
  assert "seeded" {
    sql           = "SELECT count(*) = 3 FROM users"
    error_message = "users were not seeded"
  }
}

script "query" "active_users" {
  description = "Count the active users"
  query "count" {
    sql    = "SELECT count(*) FROM users WHERE status = 'active'"
    format = CSV
  }
}

script "loop" "archive_active_users" {
  description = "Archive the active users, one per batch"
  iterator "keyset" {
    cursor {
      id = int
    }
    batch {
      id = int
    }
    init {
      sql = "SELECT id FROM users WHERE status = 'active' ORDER BY id LIMIT 1"
    }
    next {
      sql  = "SELECT id FROM users WHERE status = 'active' AND id > ? ORDER BY id LIMIT 1"
      args = [cursor.id]
    }
  }
  do {
    exec {
      sql  = "UPDATE users SET status = 'archived' WHERE id IN (SELECT value FROM json_each(?))"
      args = [jsonencode(iterator.keyset.batch[*].id)]
    }
  }
  assert "none_active" {
    sql = "SELECT count(*) = 0 FROM users WHERE status = 'active'"
  }
}
