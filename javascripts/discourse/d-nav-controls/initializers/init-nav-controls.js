import { withPluginApi } from "discourse/lib/plugin-api";

export default {
  name: "discourse-navigation-controls",

  initialize() {
    withPluginApi("0.8.13", () => {
      // The hide-on-scroll effect is scoped to mobile widths purely via CSS
      // (`.nav-controls-hidden` rules live inside the mobile @media block in
      // common.scss), so no JS viewport check is needed here. This avoids the
      // deprecated static-viewport `site.mobileView` lookup.
      let scrollTop = window.scrollY;
      const body = document.body;
      const scrollMax = 0;
      let lastScrollTop = 0;
      const hiddenNavClass = "nav-controls-hidden";

      const add_class_on_scroll = () => body.classList.add(hiddenNavClass);
      const remove_class_on_scroll = () =>
        body.classList.remove(hiddenNavClass);

      window.addEventListener("scroll", function () {
        scrollTop = window.scrollY;
        if (
          lastScrollTop < scrollTop &&
          scrollTop > scrollMax &&
          !body.classList.contains(hiddenNavClass)
        ) {
          add_class_on_scroll();
        } else if (
          lastScrollTop > scrollTop &&
          body.classList.contains(hiddenNavClass)
        ) {
          remove_class_on_scroll();
        }
        lastScrollTop = scrollTop;
      });
    });
  },
};
