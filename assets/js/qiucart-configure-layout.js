(function (win, $) {
	if (!win || !win.document || !$) {
		return
	}

	function setToggleText(dock, toggleBtn) {
		if (!dock || !toggleBtn) {
			return
		}

		if ($(dock).hasClass("is-collapsed")) {
			toggleBtn.innerHTML = "展开明细"
			return
		}

		toggleBtn.innerHTML = "收起明细"
	}

	function syncQuickPrice() {
		var text = $.trim($(".configoption_total .js-summary-total").first().text())
		if (!text) {
			return
		}

		$(".qiucart-summary-quick-price").text(text)
	}

	function bindToggle() {
		var dock = document.getElementById("qiucartSummaryDock")
		var toggleBtn = document.getElementById("qiucartSummaryToggle")

		if (!dock || !toggleBtn || toggleBtn.__qiuBound) {
			return
		}

		toggleBtn.__qiuBound = true
		toggleBtn.onclick = function () {
			$(dock).toggleClass("is-collapsed")
			setToggleText(dock, toggleBtn)
		}

		setToggleText(dock, toggleBtn)
	}

	function bindObserver() {
		var container = document.querySelector(".configoption_total")
		if (!container || container.__qiuObserverBound) {
			return
		}

		container.__qiuObserverBound = true
		var observer = new MutationObserver(function () {
			syncQuickPrice()
		})
		observer.observe(container, {
			childList: true,
			subtree: true,
			characterData: true
		})
	}

	$(function () {
		bindToggle()
		syncQuickPrice()
		bindObserver()
	})
})(window, window.jQuery)
