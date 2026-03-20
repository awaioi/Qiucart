(function (win) {
	function getLocale() {
		if (typeof win.ElementPlusLocaleZhCn !== "undefined") {
			return win.ElementPlusLocaleZhCn
		}

		if (typeof win.ElementPlusLocaleZhCN !== "undefined") {
			return win.ElementPlusLocaleZhCN
		}

		return null
	}

	function mount(target, options) {
		if (!win.Vue || !win.ElementPlus) {
			return null
		}

		var root = typeof target === "string" ? document.querySelector(target) : target
		if (!root || root.__qiucartMounted) {
			return null
		}

		var app = win.Vue.createApp(options || {})
		var locale = getLocale()

		if (locale) {
			app.use(win.ElementPlus, {
				locale: locale
			})
		} else {
			app.use(win.ElementPlus)
		}

		app.mount(root)
		root.__qiucartMounted = true

		return app
	}

	function mountList(selectors) {
		if (!selectors || !selectors.length) {
			return
		}

		for (var i = 0; i < selectors.length; i++) {
			mount(selectors[i])
		}
	}

	function notify(type, message) {
		if (!message) {
			return
		}

		if (win.ElementPlus && win.ElementPlus.ElMessage) {
			win.ElementPlus.ElMessage({
				type: type,
				message: message,
				showClose: true,
				duration: 2600
			})
			return
		}

		if (win.toastr) {
			if (type === "success" && win.toastr.success) {
				win.toastr.success(message)
				return
			}

			if (win.toastr.error) {
				win.toastr.error(message)
				return
			}
		}

		if (type === "success") {
			win.alert(message)
		} else {
			win.alert(message)
		}
	}

	function notifyError(message) {
		notify("error", message)
	}

	function notifySuccess(message) {
		notify("success", message)
	}

	function confirm(options) {
		var opts = options || {}
		var title = opts.title || "提示"
		var message = opts.message || "确定执行该操作吗？"

		if (win.ElementPlus && win.ElementPlus.ElMessageBox && win.ElementPlus.ElMessageBox.confirm) {
			return win.ElementPlus.ElMessageBox.confirm(message, title, {
				confirmButtonText: opts.confirmText || "确定",
				cancelButtonText: opts.cancelText || "取消",
				type: opts.type || "warning",
				distinguishCancelAndClose: true,
				draggable: true
			})
		}

		return new Promise(function (resolve, reject) {
			if (win.confirm(message)) {
				resolve(true)
				return
			}

			reject(new Error("cancel"))
		})
	}

	win.QiuCartElement = {
		mount: mount,
		mountList: mountList,
		notify: notify,
		notifyError: notifyError,
		notifySuccess: notifySuccess,
		confirm: confirm
	}
})(window)
