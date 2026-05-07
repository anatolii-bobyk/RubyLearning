module CLI
  class Console
    def start_application
      puts UI::Messages::WELCOME
      MainMenu.new.run
    end
  end
end