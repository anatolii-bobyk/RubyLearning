APP_ROOT = File.expand_path(__dir__)

$LOAD_PATH.unshift(APP_ROOT)

def require_all(dir)
  Dir[File.join(dir, '**', '*.rb')].sort.each do |file|
    require file
  end
end

require_all(APP_ROOT)
