<div class="bottom-total">
	<div class="price-display">
		<div class="price-title">费用合计：</div>
		<span class="actual-price">
			<span class="currency">{$ConfigureTotal.currency.prefix}</span>
			{if $ConfigureTotal.type}
			<span class="amount">{:bcadd($ConfigureTotal.sale_signal_price,$ConfigureTotal.sale_setupfee_total)}</span>
			{else}
			<span class="amount">{:bcadd($ConfigureTotal.signal_price,$ConfigureTotal.signal_setupfee)}</span>
			{/if}
		</span>
		{if $ConfigureTotal.type}
		<span class="discount-info">
			<span class="original-price">({$ConfigureTotal.currency.prefix}{$ConfigureTotal.total})</span>
			<span class="discount-tag">
				{if $ConfigureTotal.type.type == "1"}
				{$ConfigureTotal.type.bates / 10}折
				{/if}
			</span>
		</span>
		{/if}
		<div class="price-note" title="注：以上是参考价格，具体扣费请以实际下单结果为准，具体资源及是否可订购以实际库存情况为准。">注：以上是参考价格，具体扣费请以实际下单结果为准，具体资源及是否可订购以实际库存情况为准。</div>
	</div>
	<div class="price-actions">
		<div class="summary-toggle">
			<span>费用明细</span>
			<i class="fas fa-chevron-up"></i>
		</div>
		<button type="button" class="btn btn-primary" id="addToCartBtnTwo"><i class="fas fa-cart-plus mr-1"></i>{$Lang.add_cart}</button>
	</div>
</div>

<div class="order-summary-panel">
	<table class="table mb-0 ordersummary">
		<tbody>
			<tr>
				<td class="color-999">{$ConfigureTotal.product_name}:</td>
				<td class="text-right">{$ConfigureTotal.currency.prefix}{$ConfigureTotal.product_price}{if $ConfigureTotal.product_setup_fee>0}+{$ConfigureTotal.currency.prefix}{$ConfigureTotal.product_setup_fee}{$Lang.initial_installation_fee}{/if}</td>
			</tr>
			{foreach $ConfigureTotal.child as $configure}
			<tr>
				<td>
					<span class="color-999">{$configure.option_name}:</span>
					{if $configure.option_type == "12"}
					{if $configure.icon_flag}
					<img class="mr-1" src="/upload/common/country/{$configure.icon_flag}.png" height="15" alt="country">
					{/if}
					{elseif $configure.option_type == "5"}
					{if $configure.icon_os}
					<img class="mr-1" src="/upload/common/system/{$configure.icon_os}.svg" height="18" alt="os">
					{/if}
					{/if}
					<span style="word-break: break-all;white-space: normal;">{if $configure.qty}{$configure.qty}{else/}{$configure.sub_name}{/if}</span>
				</td>
				<td class="text-right">{$ConfigureTotal.currency.prefix}{$configure.suboption_price}{if $configure.suboption_setup_fee > 0} + {$ConfigureTotal.currency.prefix}{$configure.suboption_setup_fee}{$Lang.initial_installation_fee}{/if}</td>
			</tr>
			{/foreach}

			<tr>
				<td class="pr-0"><hr class="my-2"></td>
				<td class="pl-0"><hr class="my-2"></td>
			</tr>

			{if $ConfigureTotal.type}
			<tr>
				<td class="color-999">{$Lang.price}:</td>
				<td class="text-right">{$ConfigureTotal.currency.prefix}{$ConfigureTotal.total}</td>
			</tr>
			<tr>
				<td class="color-999">
					{if $ConfigureTotal.type.type == "1"}
					<span>{$Lang.customer_discount_price}:</span>
					{elseif $ConfigureTotal.type.type == "2"}
					<span>{$Lang.customer_discount_province}<span class="discount-num">{$ConfigureTotal.currency.prefix}{$ConfigureTotal.type.bates}</span>):</span>
					{/if}
				</td>
				<td class="text-right">-{$ConfigureTotal.currency.prefix}{:bcsub(bcsub($ConfigureTotal.total,$ConfigureTotal.sale_setupfee_total),$ConfigureTotal.sale_signal_price)}</td>
			</tr>
			{/if}

			<tr>
				<td class="color-999">{$Lang.total_price}:</td>
				<td class="font-weight-bold text-right">
					{if !$ConfigureTotal.type}
					{$ConfigureTotal.currency.prefix}{:bcadd($ConfigureTotal.signal_price,$ConfigureTotal.signal_setupfee)}
					{else}
					{$ConfigureTotal.currency.prefix}{:bcadd($ConfigureTotal.sale_signal_price,$ConfigureTotal.sale_setupfee_total)}
					{/if}
				</td>
			</tr>

			{if $ConfigureTotal.type}
			<tr>
				<td class="color-999">折扣:</td>
				<td class="text-right">
					{if $ConfigureTotal.type.type == "1"}
					{$ConfigureTotal.type.bates / 10}折
					{elseif $ConfigureTotal.type.type == "2"}
					{$ConfigureTotal.currency.prefix}{$ConfigureTotal.type.bates}
					{/if}
				</td>
			</tr>
			{/if}
		</tbody>
	</table>
	<div class="price-note">注：以上是参考价格，具体扣费请以实际下单结果为准，具体资源及是否可订购以实际库存情况为准。</div>
</div>

<script>
	(function ($) {
		if (!$) {
			return;
		}

		function getErrorTip() {
			return $(".is-invalid").parents(".form-group").find(".error-tip").html() || "请检查配置项填写";
		}

		$(document).off("click.qiucartAddToCart").on("click.qiucartAddToCart", "#addToCartBtn,#addToCartBtnTwo", function () {
			var result = { flag: true };
			if (typeof passwordRules !== "undefined" && passwordRules != null && showPassword == 1) {
				result = checkingPwd1($(".getPassword").val(), passwordRules.num, passwordRules.upper, passwordRules.lower, passwordRules.special);
			}

			if (result.flag) {
				$("#addCartForm").submit();
				return;
			}

			if (window.QiuCartElement && window.QiuCartElement.notifyError) {
				window.QiuCartElement.notifyError(getErrorTip());
				return;
			}

			if (window.toastr && window.toastr.error) {
				window.toastr.error(getErrorTip());
			}
		});

		$(document).off("click.qiucartSummaryToggle").on("click.qiucartSummaryToggle", ".summary-toggle", function (e) {
			e.stopPropagation();
			var $toggle = $(this);
			var $panel = $(".order-summary-panel");
			$toggle.toggleClass("active");
			$panel.toggleClass("show");
		});

		$(document).off("click.qiucartSummaryOutside").on("click.qiucartSummaryOutside", function (e) {
			if ($(e.target).closest(".order-summary-panel, .summary-toggle").length) {
				return;
			}

			$(".summary-toggle").removeClass("active");
			$(".order-summary-panel").removeClass("show");
		});
	})(window.jQuery);
</script>
