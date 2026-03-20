<script type="text/javascript">
	(function () {
		function removePoweredByWithJquery($) {
			$("a").each(function () {
				if ($(this).text() === " Powered by ©智简魔方" || $(this).text().trim() === "Powered by ©智简魔方") {
					$(this).remove();
				}
			});
		}

		function removePoweredByNative() {
			var links = document.querySelectorAll("a");
			for (var i = 0; i < links.length; i++) {
				var text = links[i].textContent || "";
				if (text === " Powered by ©智简魔方" || text.trim() === "Powered by ©智简魔方") {
					if (links[i].parentNode) {
						links[i].parentNode.removeChild(links[i]);
					}
				}
			}
		}

		if (window.jQuery) {
			window.jQuery(function () {
				removePoweredByWithJquery(window.jQuery);
			});
			return;
		}

		if (document.readyState === "loading") {
			document.addEventListener("DOMContentLoaded", removePoweredByNative);
		} else {
			removePoweredByNative();
		}
	})();
</script>
