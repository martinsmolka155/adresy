if defined?(ActiveRecord::Tasks::MySQLDatabaseTasks)
  module MySQLDumpFlags
    def prepare_command_options
      super + ["--skip-lock-tables", "--no-tablespaces", "--single-transaction"]
    end
  end

  ActiveRecord::Tasks::MySQLDatabaseTasks.prepend(MySQLDumpFlags)
end
