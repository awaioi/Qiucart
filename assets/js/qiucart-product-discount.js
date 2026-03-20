(function (win, $) {
	if (!$) {
		return;
	}

	function toNumber(value) {
		if (value === null || typeof value === "undefined" || value === "") {
			return null;
		}

		var numberValue = parseFloat(value);
		if (isNaN(numberValue)) {
			return null;
		}

		return numberValue;
	}

	function toPriceText(value) {
		if (value === null || typeof value === "undefined" || value === "") {
			return "0.00";
		}

		return String(value);
	}

	function buildDailyText(cycle, amount, prefix, suffix, dayLabel) {
		var price = toNumber(amount);
		if (price === null) {
			return "";
		}

		var dailyPrice = null;
		switch (String(cycle)) {
			case "hourly":
			dailyPrice = price * 24;
				break;
			case "daily":
			dailyPrice = price;
				break;
			case "weekly":
			dailyPrice = price / 7;
				break;
			case "monthly":
			dailyPrice = price / 30;
				break;
			case "quarterly":
			dailyPrice = price / 90;
				break;
			case "semiannually":
			dailyPrice = price / 180;
				break;
			case "annually":
			dailyPrice = price / 365;
				break;
			case "biennially":
			dailyPrice = price / 730;
				break;
			case "triennially":
			dailyPrice = price / 1095;
				break;
			default:
				break;
		}

		if (dailyPrice === null) {
			return "";
		}

		return "[约" + prefix + dailyPrice.toFixed(2) + suffix + "/" + dayLabel + "]";
	}

	function getProductsMap(response) {
		var map = {};
		if (!response || parseInt(response.status, 10) !== 200 || !response.data || !response.data.fgs) {
			return map;
		}

		var firstGroups = response.data.fgs;
		for (var i = 0; i < firstGroups.length; i++) {
			var secondGroups = firstGroups[i].group || [];
			for (var j = 0; j < secondGroups.length; j++) {
				var products = secondGroups[j].products || [];
				for (var k = 0; k < products.length; k++) {
					var product = products[k];
					if (!product || typeof product.id === "undefined") {
						continue;
					}
					map[String(product.id)] = product;
				}
			}
		}

		return map;
	}

	function calcDiscountText(originNum, saleNum) {
		if (originNum <= 0 || saleNum >= originNum) {
			return "";
		}

		var text = ((saleNum / originNum) * 10).toFixed(1);
		return text.replace(/\.0$/, "") + "折";
	}

	function updateCard($card, product) {
		if (!$card || !$card.length || !product) {
			return;
		}

		var originRaw = typeof product.product_price !== "undefined" ? product.product_price : $card.attr("data-product-price");
		var saleRaw = typeof product.sale_price !== "undefined" ? product.sale_price : $card.attr("data-sale-price");
		var originNum = toNumber(originRaw);
		var saleNum = toNumber(saleRaw);
		var hasDiscount = originNum !== null && saleNum !== null && saleNum < originNum;
		var displayRaw = hasDiscount ? saleRaw : originRaw;

		if (displayRaw === null || typeof displayRaw === "undefined" || displayRaw === "") {
			displayRaw = $card.attr("data-product-price");
		}

		$card.attr("data-product-price", toPriceText(originRaw));
		$card.attr("data-sale-price", toPriceText(saleRaw));

		$card.find(".qsv-price-amount").text(toPriceText(displayRaw));

		var cycle = product.billingcycle || $card.attr("data-billingcycle") || "";
		var cycleZh = product.billingcycle_zh || $card.attr("data-billingcycle-zh") || "";
		$card.attr("data-billingcycle", cycle);
		$card.attr("data-billingcycle-zh", cycleZh);

		if (cycleZh) {
			$card.find(".qsv-price-period").text("/ " + cycleZh);
		}

		var prefix = $card.attr("data-currency-prefix") || "";
		var suffix = $card.attr("data-currency-suffix") || "";
		var dayLabel = $card.attr("data-day-label") || "天";
		var dailyText = buildDailyText(cycle, displayRaw, prefix, suffix, dayLabel);
		var $daily = $card.find(".qsv-price-daily");
		if (dailyText) {
			if (!$daily.length) {
				$card.find(".qsv-price-main").append('<span class="daily qsv-price-daily"></span>');
				$daily = $card.find(".qsv-price-daily");
			}
			$daily.text(dailyText);
		} else if ($daily.length) {
			$daily.remove();
		}

		var $originLine = $card.find(".qsv-price-origin");
		if (!$originLine.length) {
			return;
		}

		if (hasDiscount) {
			$originLine.removeClass("is-hidden");
			$originLine.find(".qsv-origin-strike").text(prefix + toPriceText(originRaw) + suffix + " / " + cycleZh);
			$originLine.find(".qsv-discount-tag").text(calcDiscountText(originNum, saleNum));
			return;
		}

		$originLine.addClass("is-hidden");
		$originLine.find(".qsv-discount-tag").text("");
	}

	function applyDiscountFromGroup() {
		var $cards = $(".qsv-card[data-pid]");
		if (!$cards.length) {
			return;
		}

		$.ajax({
			url: "/cart/prolist?date=" + new Date().getTime(),
			type: "get",
			dataType: "json",
			success: function (response) {
				var productsMap = getProductsMap(response);
				$cards.each(function () {
					var $card = $(this);
					var pid = $card.attr("data-pid");
					if (!pid || !productsMap[String(pid)]) {
						return;
					}
					updateCard($card, productsMap[String(pid)]);
				});
			}
		});
	}

	$(function () {
		setTimeout(applyDiscountFromGroup, 120);
	});
})(window, window.jQuery);
