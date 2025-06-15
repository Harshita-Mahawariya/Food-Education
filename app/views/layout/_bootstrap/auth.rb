# rubocop:disable all
=begin
This is an entry and Bootstrap class for the theme level.
=end
class KTBootstrapAuth

  @@KTTheme

  def init(helpers)
    @@KTTheme = helpers

    @@KTTheme.add_html_class('body', 'app-blank')
  end
end
# rubocop:enable all
