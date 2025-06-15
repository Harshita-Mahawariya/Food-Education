# rubocop:disable all
=begin
This is an entry and Bootstrap class for the theme level.
=end
class KTBootstrapDefault

  @@KTTheme

  def init(helpers)
    @@KTTheme = helpers

    # 1) Light sidebar layout (default.html)
    # initLightSidebarLayout

    # 2) Dark sidebar layout (default.html)
    initDarkSidebarLayout

    # 3) Dark header layout (default_header_layout.html)
    # initDarkHeaderLayout

    # 4) Light header layout (default_header_layout.html)
    # initLightHeaderLayout

    # Init global assets for default layout
    initAssets
  end

  def initAssets
    # Include global vendors
    @@KTTheme.add_vendors(%w[datatables])
  end

  def initDarkSidebarLayout
    @@KTTheme.add_html_attribute('body', 'data-kt-app-layout', 'dark-sidebar')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-header-fixed', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-enabled', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-fixed', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-header', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-toolbar', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-footer', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-toolbar-enabled', 'true')

    @@KTTheme.add_html_class('body', 'app-default')
  end

  def initLightSidebarLayout
    @@KTTheme.add_html_attribute('body', 'data-kt-app-layout', 'light-sidebar')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-header-fixed', 'false')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-enabled', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-fixed', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-header', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-toolbar', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-sidebar-push-footer', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-toolbar-enabled', 'true')

    @@KTTheme.add_html_class('body', 'app-default')
  end

  def initDarkHeaderLayout
    @@KTTheme.add_html_attribute('body', 'data-kt-app-layout', 'dark-header')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-header-fixed', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-toolbar-enabled', 'true')

    @@KTTheme.add_html_class('body', 'app-default')
  end

  def initLightHeaderLayout
    @@KTTheme.add_html_attribute('body', 'data-kt-app-layout', 'light-header')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-header-fixed', 'true')
    @@KTTheme.add_html_attribute('body', 'data-kt-app-toolbar-enabled', 'true')

    @@KTTheme.add_html_class('body', 'app-default')
  end

end
# rubocop:enable all
