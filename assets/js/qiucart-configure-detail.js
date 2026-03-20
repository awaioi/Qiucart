(function (win, $) {
	if (!win || !win.document || !$) {
		return;
	}

	var configDebounceTimer = null;

	function triggerConfigAjax() {
		if (configDebounceTimer) {
			clearTimeout(configDebounceTimer);
		}

		configDebounceTimer = setTimeout(function () {
			if (typeof win.configoption_ajax === "function") {
				win.configoption_ajax();
			}
		}, 220);
	}

	function updateAdjustButtons($input) {
		if (!$input || !$input.length) {
			return;
		}

		var value = parseInt($input.val(), 10);
		var min = parseInt($input.attr("min"), 10);
		var max = parseInt($input.attr("max"), 10);
		var $buttons = $input.closest(".adjust-buttons");
		var $decrease = $buttons.find(".decrease");
		var $increase = $buttons.find(".increase");

		if (isNaN(value)) {
			value = min;
		}

		if (value <= min) {
			$decrease.addClass("disabled");
		} else {
			$decrease.removeClass("disabled");
		}

		if (value >= max) {
			$increase.addClass("disabled");
		} else {
			$increase.removeClass("disabled");
		}
	}

	function syncAllAdjustButtons() {
		$(".configoption_range_val").each(function () {
			updateAdjustButtons($(this));
		});
	}

	function initOsCardDefaults() {
		$(".os-container").each(function () {
			var $container = $(this);
			var $selected = $container.find(".version-list li.active").first();
			if (!$selected.length) {
				$selected = $container.find(".version-list li").first();
			}

			if (!$selected.length) {
				return;
			}

			var inputId = $selected.data("id");
			var osId = $selected.data("osid");
			var $card = $selected.closest(".os-card");

			if (inputId && typeof osId !== "undefined") {
				$("#" + inputId).val(osId);
			}

			if ($card.length) {
				$container.find(".os-card").removeClass("active highlight");
				$card.addClass("active");
				$card.find(".dropdown-btn").text($.trim($selected.text()));
			}
		});
	}

	$(function () {
		initOsCardDefaults();
		syncAllAdjustButtons();
	});

	$(document)
		.off("click.qiuAdjust", ".adjust-btn")
		.on("click.qiuAdjust", ".adjust-btn", function () {
			var $btn = $(this);
			if ($btn.hasClass("disabled")) {
				return;
			}

			var $input = $btn.closest(".adjust-buttons").find(".configoption_range_val").first();
			var $range = $btn.closest(".col-md-10").find(".configoption_range").first();
			var min = parseInt($input.attr("min"), 10);
			var max = parseInt($input.attr("max"), 10);
			var step = parseInt($input.attr("qty_stage"), 10) || 1;
			var current = parseInt($input.val(), 10);

			if (isNaN(current)) {
				current = min;
			}

			var next = $btn.hasClass("increase") ? current + step : current - step;
			if (next < min) {
				next = min;
			}
			if (next > max) {
				next = max;
			}

			$input.val(next);
			if ($range.length) {
				$range.val(next);
				if (typeof win.rangeChange === "function") {
					win.rangeChange($range[0]);
				}
			}

			updateAdjustButtons($input);
			triggerConfigAjax();
		});

	$(document)
		.off("input.qiuSlider change.qiuSlider", ".configoption_range")
		.on("input.qiuSlider change.qiuSlider", ".configoption_range", function (e) {
			var $range = $(this);
			var $input = $range.closest(".col-md-10").find(".configoption_range_val").first();

			if ($input.length) {
				$input.val($range.val());
				updateAdjustButtons($input);
			}

			if (typeof win.rangeChange === "function") {
				win.rangeChange(this);
			}

			if (e.type === "change") {
				triggerConfigAjax();
			}
		});

	$(document)
		.off("input.qiuRangeVal blur.qiuRangeVal", ".configoption_range_val")
		.on("input.qiuRangeVal blur.qiuRangeVal", ".configoption_range_val", function () {
			updateAdjustButtons($(this));
		});

	$(document)
		.off("click.qiuOsCard", ".os-card")
		.on("click.qiuOsCard", ".os-card", function (e) {
			if ($(e.target).closest(".version-list li").length) {
				return;
			}

			var $card = $(this);
			var $list = $card.find(".version-list").first();
			var $button = $card.find(".dropdown-btn").first();

			$(".os-card").not($card).removeClass("highlight");
			$card.addClass("highlight");

			$(".version-list").not($list).removeClass("show");
			$(".dropdown-btn").not($button).removeClass("active");

			$list.toggleClass("show");
			$button.toggleClass("active");
		});

	$(document)
		.off("click.qiuOsVersion", ".version-list li")
		.on("click.qiuOsVersion", ".version-list li", function (e) {
			e.stopPropagation();

			var $item = $(this);
			var $card = $item.closest(".os-card");
			var $container = $item.closest(".os-container");
			var $list = $item.closest(".version-list");
			var inputId = $item.data("id");
			var osId = $item.data("osid");

			$container.find(".os-card").removeClass("active highlight");
			$card.addClass("active");

			$container.find(".version-list li").removeClass("active");
			$item.addClass("active");

			$card.find(".dropdown-btn").text($.trim($item.text())).removeClass("active");
			$container.find(".os-card").not($card).find(".dropdown-btn").text("选择版本");

			if (inputId && typeof osId !== "undefined") {
				$("#" + inputId).val(osId);
			}

			$list.removeClass("show");
			triggerConfigAjax();
		});

	$(document)
		.off("click.qiuOsOutside")
		.on("click.qiuOsOutside", function (e) {
			if ($(e.target).closest(".os-card").length) {
				return;
			}

			$(".version-list").removeClass("show");
			$(".dropdown-btn").removeClass("active");
			$(".os-card").not(".active").removeClass("highlight");
		});

	win.QiuCartConfigureDetail = {
		updateAdjustButtons: updateAdjustButtons,
		syncAllAdjustButtons: syncAllAdjustButtons,
		initOsCardDefaults: initOsCardDefaults
	};
})(window, window.jQuery);
