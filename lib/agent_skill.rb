require_relative "installable"

class AgentSkill
  include Installable

  def self.all
    Dir.glob("*", base: File.expand_path("../claude/skills", __dir__)).sort.map { |name| new(name) }
  end

  def initialize(name)
    @source = File.join(repo_dir, "claude", "skills", name)
    @target = File.join(Dir.home, ".agents", "skills", name)
  end
end
