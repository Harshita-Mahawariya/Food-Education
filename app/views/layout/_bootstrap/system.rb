# rubocop:disable all
class KTBootstrapSystem
  @@KTTheme

  def init(helpers)
    @@KTTheme = helpers

    @@KTTheme.add_html_class('body', 'app-blank')
    @@KTTheme.add_html_class('body', 'bgi-size-cover bgi-position-center bgi-no-repeat')
  end
end
# rubocop:enable all