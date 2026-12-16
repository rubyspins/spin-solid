# frozen_string_literal: true

require "fileutils"

module SpinSolid
  module Generator
    TEMPLATES_ROOT = File.expand_path("../../templates", __dir__)
    FRONTEND_DIR = File.join(TEMPLATES_ROOT, "frontend")
    ROAD_DIR = File.join(TEMPLATES_ROOT, "road")
    VERBATIM_FILES = %w[
      pnpm-lock.yaml
      patches/@danielx__civet@0.11.17.patch
    ].freeze
    NAME = /\A[a-z][a-z0-9_-]{0,39}\z/

    module_function

    def list_files(dir)
      File.readlines(File.join(dir, "FILES"), chomp: true)
          .reject { |line| line.empty? || line.start_with?("#") }
    end

    def frontend_entries
      list_files(FRONTEND_DIR).map do |rel|
        {
          path: rel,
          source: File.join(FRONTEND_DIR, rel),
          verbatim: VERBATIM_FILES.include?(rel)
        }
      end
    end

    def road_entries
      overlay = list_files(ROAD_DIR).map do |rel|
        {
          path: rel,
          source: File.join(ROAD_DIR, rel),
          verbatim: false
        }
      end
      frontend = frontend_entries.map do |entry|
        {
          path: File.join("frontend", entry[:path]),
          source: entry[:source],
          verbatim: entry[:verbatim]
        }
      end
      overlay + frontend
    end

    def camel(name)
      name.split(/[-_]/).map(&:capitalize).join
    end

    def render(text, name)
      title = camel(name)
      text.gsub("Inventory", title).gsub("inventory", name)
    end

    def generate(name, path: Dir.pwd, dry_run: false, out: $stdout)
      unless NAME.match?(name)
        raise ArgumentError, "a project name is lowercase letters, digits, - and _, starting with a letter, up to 40 (got #{name.inspect})"
      end
      raise ArgumentError, "no such directory: #{path}" unless File.directory?(path)

      dest = File.join(File.expand_path(path), name)
      raise ArgumentError, "#{dest} exists already: choose another name or --path" if File.exist?(dest)

      entries = frontend_entries
      out.puts "#{dry_run ? "would create" : "create"} #{dest}"
      entries.each { |entry| out.puts "  #{entry[:path]}" }
      return dest if dry_run

      staging = File.join(File.expand_path(path), ".#{name}.spin-solid-#{Process.pid}")
      begin
        entries.each do |entry|
          target = File.join(staging, entry[:path])
          FileUtils.mkdir_p(File.dirname(target))
          content = File.read(entry[:source], encoding: "UTF-8")
          rendered = entry[:verbatim] ? content : render(content, name)
          File.write(target, rendered)
          File.chmod(File.stat(entry[:source]).mode & 0o777, target)
        end
        File.rename(staging, dest)
      ensure
        FileUtils.rm_rf(staging)
      end

      shown = dest.include?(" ") ? %("#{dest}") : dest
      out.puts "next: cd #{shown} && pnpm install --frozen-lockfile && pnpm dev"
      dest
    end
  end

  def self.generate(name, path: Dir.pwd, dry_run: false, out: $stdout)
    Generator.generate(name, path: path, dry_run: dry_run, out: out)
  end
end
