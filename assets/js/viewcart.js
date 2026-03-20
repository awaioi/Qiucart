var timer;

function qiuError(msg) {
	if (window.QiuCartElement && window.QiuCartElement.notifyError) {
		window.QiuCartElement.notifyError(msg);
		return;
	}

	if (window.toastr && window.toastr.error) {
		window.toastr.error(msg);
		return;
	}

	alert(msg);
}

function qiuSuccess(msg) {
	if (window.QiuCartElement && window.QiuCartElement.notifySuccess) {
		window.QiuCartElement.notifySuccess(msg);
		return;
	}

	if (window.toastr && window.toastr.success) {
		window.toastr.success(msg);
		return;
	}

	alert(msg);
}

function qiuConfirm(title, message, onConfirm) {
	if (window.QiuCartElement && window.QiuCartElement.confirm) {
		window.QiuCartElement.confirm({
			title: title,
			message: message,
			confirmText: "确定",
			cancelText: "取消",
			type: "warning"
		}).then(function() {
			onConfirm();
		})["catch"](function() {});
		return;
	}

	if (window.confirm(message)) {
		onConfirm();
	}
}

function qiuMount(target, options) {
	if (window.QiuCartElement && window.QiuCartElement.mount) {
		return window.QiuCartElement.mount(target, options);
	}

	if (!window.Vue || !window.ElementPlus) {
		return null;
	}

	var app = window.Vue.createApp(options || {});
	app.use(window.ElementPlus);
	app.mount(target);
	return app;
}

function getCheckedOrFirst(groupSelector) {
	var group = $(groupSelector);
	if (!group.length) {
		return "";
	}

	var active = group.find("input.input_active").first();
	if (active.length) {
		return active.val();
	}

	var checked = group.find("input:checked").first();
	if (checked.length) {
		checked.addClass("input_active");
		return checked.val();
	}

	var first = group.find("input").first();
	if (!first.length) {
		return "";
	}

	first.addClass("input_active").prop("checked", true);
	return first.val() || "";
}

function getMethodSourceValue(groupSelector) {
	return getCheckedOrFirst(groupSelector);
}

function setMethodSourceValue(groupSelector, value, type) {
	var group = $(groupSelector);
	if (!group.length) {
		return;
	}

	var target = group.find("input[value='" + value + "']").first();
	if (!target.length) {
		target = group.find("input").first();
	}
	if (!target.length) {
		return;
	}

	group.find("input").removeClass("input_active").prop("checked", false);
	target.addClass("input_active").prop("checked", true).trigger("change");

	if (type === "register") {
		register_secected();
	} else {
		login_secected();
	}
}

function getPaymentSourceValue() {
	var payChecked = $(".qiucart-vc-payment-source input.payment-checkbox:checked").first();
	if (payChecked.length) {
		return "paymt:" + payChecked.val();
	}

	var gatewayChecked = $(".qiucart-vc-payment-gateway-row input[type='radio'][name='payment']:checked").first();
	if (gatewayChecked.length) {
		return "gateway:" + gatewayChecked.val();
	}

	return "";
}

function setPaymentSourceValue(value) {
	if (!value) {
		return;
	}

	var key = value.split(":");
	if (key.length < 2) {
		return;
	}

	var type = key[0];
	var val = key.slice(1).join(":");

	if (type === "paymt") {
		var payTarget = $(".qiucart-vc-payment-source input.payment-checkbox[value='" + val + "']").first();
		if (payTarget.length) {
			$(".qiucart-vc-payment-source input.payment-checkbox").prop("checked", false);
			payTarget.prop("checked", true).trigger("change");
			$(".qiucart-vc-payment-gateway-row input[type='radio'][name='payment']").prop("checked", false).trigger("change");
		}
		return;
	}

	if (type === "gateway") {
		var gatewayTarget = $(".qiucart-vc-payment-gateway-row input[type='radio'][name='payment'][value='" + val + "']").first();
		if (!gatewayTarget.length) {
			return;
		}
		$(".qiucart-vc-payment-source input.payment-checkbox").prop("checked", false).trigger("change");
		$(".qiucart-vc-payment-gateway-row input[type='radio'][name='payment']").prop("checked", false);
		gatewayTarget.prop("checked", true).trigger("change");
	}
}

function normalizePaymentSourceState() {
	var payInputs = $(".qiucart-vc-payment-source input.payment-checkbox");
	var gatewayInputs = $(".qiucart-vc-payment-gateway-row input[type='radio'][name='payment']");
	var payChecked = payInputs.filter(":checked");

	if (payChecked.length) {
		payInputs.prop("checked", false);
		payChecked.first().prop("checked", true);
		gatewayInputs.prop("checked", false);
		return;
	}

	if (!gatewayInputs.filter(":checked").length && gatewayInputs.length) {
		gatewayInputs.first().prop("checked", true);
	}
}

function mountAuthModeControl() {
	var mountNode = document.getElementById("qiucartAuthModeApp");
	var hiddenInput = document.querySelector("input[name='register_or_login']");
	if (!mountNode || !hiddenInput) {
		return;
	}

	var app = qiuMount(mountNode, {
		data: function() {
			return {
				value: hiddenInput.value === "login" ? "login" : "register"
			};
		},
		methods: {
			onChange: function(val) {
				if (val === "login") {
					changeType("old");
				} else {
					changeType("new");
				}
			},
			syncFromSource: function() {
				var mode = hiddenInput.value === "login" ? "login" : "register";
				if (this.value !== mode) {
					this.value = mode;
				}
			}
		},
		mounted: function() {
			var self = this;
			this.__sourceHandler = function() {
				self.syncFromSource();
			};
			hiddenInput.addEventListener("change", this.__sourceHandler);
			self.syncFromSource();
		},
		beforeUnmount: function() {
			if (this.__sourceHandler) {
				hiddenInput.removeEventListener("change", this.__sourceHandler);
			}
		}
	});

	if (!app) {
		return;
	}

	getLoginSwitchBtn().addClass("qiucart-source-control");
	getRegisterSwitchBtn().addClass("qiucart-source-control");
}

function mountAuthMethodControl(targetId, groupSelector, type) {
	var mountNode = document.getElementById(targetId);
	var group = $(groupSelector);
	if (!mountNode || !group.length) {
		return;
	}

	if (!mountNode.querySelector("el-radio-button")) {
		return;
	}

	var namespace = ".qiuNativeMethod" + type;
	var app = qiuMount(mountNode, {
		data: function() {
			return {
				value: getMethodSourceValue(groupSelector)
			};
		},
		methods: {
			onChange: function(val) {
				this.value = val;
				setMethodSourceValue(groupSelector, val, type);
			},
			syncFromSource: function() {
				var sourceVal = getMethodSourceValue(groupSelector);
				if (sourceVal && this.value !== sourceVal) {
					this.value = sourceVal;
				}
			}
		},
		mounted: function() {
			var self = this;
			this.__sourceHandler = function() {
				self.syncFromSource();
			};
			group.on("change" + namespace, "input[type='radio']", this.__sourceHandler);
			self.syncFromSource();
		},
		beforeUnmount: function() {
			group.off(namespace);
		}
	});

	if (!app) {
		return;
	}

	group.addClass("qiucart-source-control");
}

function mountPaymentControl() {
	var mountNode = document.getElementById("qiucartPaymentModeApp");
	var checkDiv = $(".qiucart-vc-payment-source");
	var gatewayRow = $(".qiucart-vc-payment-gateway-row");
	if (!mountNode || !checkDiv.length || !gatewayRow.length) {
		return;
	}

	if (!mountNode.querySelector("el-radio-button")) {
		return;
	}

	var app = qiuMount(mountNode, {
		data: function() {
			return {
				value: getPaymentSourceValue()
			};
		},
		methods: {
			onChange: function(val) {
				this.value = val;
				setPaymentSourceValue(val);
			},
			syncFromSource: function() {
				var sourceVal = getPaymentSourceValue();
				if (sourceVal && this.value !== sourceVal) {
					this.value = sourceVal;
				}
			}
		},
		mounted: function() {
			var self = this;
			this.__sourceHandler = function() {
				setTimeout(function() {
					self.syncFromSource();
				}, 0);
			};
			checkDiv.on("change.qiuNativePay", "input.payment-checkbox", this.__sourceHandler);
			gatewayRow.on("change.qiuNativePay", "input[type='radio'][name='payment']", this.__sourceHandler);
			self.syncFromSource();
		},
		beforeUnmount: function() {
			checkDiv.off(".qiuNativePay");
			gatewayRow.off(".qiuNativePay");
		}
	});

	if (!app) {
		return;
	}

	checkDiv.addClass("qiucart-source-control");
	gatewayRow.addClass("qiucart-source-control");
}

function mountViewcartNativeControls() {
	mountAuthModeControl();
	mountAuthMethodControl("qiucartRegisterMethodApp", "#register", "register");
	mountAuthMethodControl("qiucartLoginMethodApp", "#login", "login");
	mountPaymentControl();
}

function cartQtyBtn(_this) {
	var cart_qty = $(_this).parent();
	var i = cart_qty.find("input[name='i']").val();
	var qty = cart_qty.find("input[name='qty']").val();
	$.ajax({
		url: _url + "/cart?action=viewcart&statuscart=change&ajax=true",
		data: { i: i, qty: qty },
		dataType: "json",
		type: "post",
		success: function() {
			location.reload();
		}
	});
}

function reloadcode(obj, action) {
	obj.setAttribute("src", "/verify?name=" + action + "&request_time=" + Math.random());
}

function setCutdown(type) {
	clearInterval(timer);
	var seconds = 60;
	timer = setInterval(function() {
		if (seconds === 0) {
			$("#register_" + type + "_get_code").removeAttr("disabled");
			$("#register_" + type + "_get_code").text("获取验证码");
			clearInterval(timer);
			return;
		}

		seconds--;
		$("#register_" + type + "_get_code").text(seconds + "s后重试");
		$("#register_" + type + "_get_code").attr("disabled", "disabled");
	}, 1000);
}

function getCode(type, _this) {
	setCutdown(type);
	var url = "register_" + type + "_send";
	var data = {
		mk: "{$Setting.msfntk}",
		captcha: $(".register" + type + " input[name='captcha']").val()
	};
	var text = type === "phone" ? "手机" : "邮箱";

	data[type] = $("#register_" + type).val();
	if (type === "phone") {
		data.phone_code = $("#phoneCodeSel").val();
	}

	$.ajax({
		type: "POST",
		url: url,
		data: data,
		dataType: "json",
		success: function(res) {
			var codeCol = $(_this).closest(".col-sm-6, .col-sm-12");
			var captchaImg = codeCol.prevAll(".col-sm-6, .col-sm-12").find("img[onclick*='reloadcode']").first();
			if (captchaImg.length) {
				captchaImg.trigger("click");
			}

			if (res.status !== 200) {
				$("#register_" + type + "_get_code").text("获取" + text + "验证码");
				clearInterval(timer);
				qiuError(res.msg);
				return;
			}

			setCutdown(type);
			qiuSuccess(res.msg);
		},
		error: function() {
			qiuError("验证码发送失败，请稍后重试");
		}
	});
}

function removeItem(url, title, text, data) {
	var dialogTitle = title || "提示";
	var dialogText = text || "确认执行该操作吗？";
	var payload = data || {};

	qiuConfirm(dialogTitle, dialogText, function() {
		$.ajax({
			url: _url + "/" + url,
			type: "POST",
			data: payload,
			dataType: "json",
			success: function(resp) {
				if (resp.status == "200") {
					qiuSuccess(resp.msg || "操作成功");
				} else {
					qiuError(resp.msg || "操作失败");
				}
				location.reload();
			},
			error: function() {
				qiuError("请求失败，请稍后重试");
			}
		});
	});
}

function login_secected() {
	var checked = getMethodSourceValue("#login");
	if (!checked) {
		if ($(".loginemail").length && !$(".loginphone").length) {
			checked = "email";
		} else {
			checked = "phone";
		}
	}

	if (checked === "email") {
		$(".loginemail").show();
		$(".loginphone").hide();
		$(".loginphone input,.loginphone select,.loginphone button").attr("disabled", "disabled");
		$(".loginemail input,.loginemail button").removeAttr("disabled");
		return;
	}

	$(".loginemail").hide();
	$(".loginphone").show();
	$(".loginemail input,.loginemail button").attr("disabled", "disabled");
	$(".loginphone input,.loginphone select,.loginphone button").removeAttr("disabled");
}

function register_secected() {
	var checked = getMethodSourceValue("#register");
	if (!checked) {
		if ($(".registeremail").length && !$(".registerphone").length) {
			checked = "email";
		} else {
			checked = "phone";
		}
	}

	if (checked === "email") {
		$(".registeremail").show();
		$(".registerphone").hide();
		$(".registerphone input,.registerphone select,.registerphone button").attr("disabled", "disabled");
		$(".registeremail input,.registeremail button").removeAttr("disabled");
		return;
	}

	$(".registeremail").hide();
	$(".registerphone").show();
	$(".registeremail input,.registeremail button").attr("disabled", "disabled");
	$(".registerphone input,.registerphone select,.registerphone button").removeAttr("disabled");
}

function getRegisterPanel() {
	return $(".qiucart-auth-register-panel");
}

function getLoginPanel() {
	return $(".qiucart-auth-login-panel");
}

function getLoginSwitchBtn() {
	return $(".qiucart-auth-switch-login");
}

function getRegisterSwitchBtn() {
	return $(".qiucart-auth-switch-register");
}

function changeType(type) {
	var registerPanel = getRegisterPanel();
	var loginPanel = getLoginPanel();
	var loginSwitchBtn = getLoginSwitchBtn();
	var registerSwitchBtn = getRegisterSwitchBtn();

	if (type == "old") {
		$("input[name='register_or_login']").val("login").trigger("change");
		loginPanel.css("display", "block");
		registerPanel.css("display", "none");
		loginSwitchBtn.css("display", "none");
		registerSwitchBtn.css("display", "inline-block");
		registerPanel.find("input,select,textarea").attr("disabled", "disabled");
		loginPanel.find("input,select,textarea").removeAttr("disabled");
		login_secected();
		return;
	}

	$("input[name='register_or_login']").val("register").trigger("change");
	loginPanel.css("display", "none");
	registerPanel.css("display", "block");
	loginSwitchBtn.css("display", "inline-block");
	registerSwitchBtn.css("display", "none");
	registerPanel.find("input,select,textarea").removeAttr("disabled");
	loginPanel.find("input,select,textarea").attr("disabled", "disabled");
	register_secected();
}

function init() {
	normalizePaymentSourceState();
	login_secected();
	register_secected();
	changeType("new");
	mountViewcartNativeControls();
}

$(function() {
	init();

	$(document).on("click", ".goods_info .title", function() {
		$(this).find("font").toggleClass("zk");
		$(this).siblings(".info").slideToggle();
	});

	$(document).on("change", "#login input", function() {
		var group = $("#login");
		group.find("input").removeClass("input_active");
		$(this).addClass("input_active");
		login_secected();
	});

	$(document).on("change", "#register input", function() {
		var group = $("#register");
		group.find("input").removeClass("input_active");
		$(this).addClass("input_active");
		register_secected();
	});

	$("#promo button").click(function() {
		var promo = $("#promo input[name='promo']").val();
		if (!promo) {
			qiuError("优惠码不能为空");
			return false;
		}

		$.ajax({
			url: _url + "/cart?action=viewcart&statuscart=promo&ajax=true",
			type: "POST",
			data: { promo: promo },
			dataType: "json",
			success: function(res) {
				if (res.SuccessMsg) {
					location.reload();
				} else {
					qiuError(res.ErrorMsg);
				}
			}
		});
	});

	$("#removepromo").click(function() {
		$.ajax({
			url: _url + "/cart?action=viewcart&statuscart=removepromo&ajax=true",
			type: "POST",
			data: [],
			dataType: "json",
			success: function() {
				location.reload();
			}
		});
	});
});
