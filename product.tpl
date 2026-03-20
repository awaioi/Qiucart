<script>
(function(){var s=document.createElement('style');s.textContent='#page-topbar,.vertical-menu,.page-title-box,.footer{display:none!important}.main-content{margin-left:0!important}.page-content{padding:0!important}';document.head.appendChild(s)})();
</script>
<link rel="stylesheet" href="/themes/cart/Qiucart/assets/vendor/element-plus/index.css?v={$Ver}">
<link rel="stylesheet" href="/themes/cart/Qiucart/assets/css/qiucart-product-server.css?v={$Ver}">

{include file="cart/Qiucart/hide-powered"}

<nav class="qsv-config-nav">
	<div class="qsv-config-nav-inner">
		<a class="qsv-config-nav-back" href="/clientarea">
			<svg width="16" height="16" viewBox="0 0 16 16" fill="none"><path d="M10 12L6 8l4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
			<span>控制台</span>
		</a>
		<h1 class="qsv-config-nav-title">
			{if $Cart.product_groups_checked.name}{$Cart.product_groups_checked.name}{else/}产品选购{/if}
		</h1>
	</div>
</nav>

<div id="qiucartProductApp" class="qsv-page">
	{include file="cart/Qiucart/sidebar-categories"}
	{assign name="buyFid" value="$Get.fid" /}
	{assign name="buyGid" value="$Get.gid" /}
	{if !$buyFid && $Cart.product_groups_checked.gid}
		{assign name="buyFid" value="$Cart.product_groups_checked.gid" /}
	{/if}
	{if !$buyGid && $Cart.product_groups_checked.id}
		{assign name="buyGid" value="$Cart.product_groups_checked.id" /}
	{/if}

	<div class="qsv-main">
		<div class="qsv-hero">
			<div class="qsv-hero-main">
				<div class="qsv-hero-title">
					{if $Cart.product_groups_checked.name}
					{$Cart.product_groups_checked.name}
					{else/}
					{$Lang.select_province}
					{/if}
				</div>
				<div class="qsv-hero-subtitle">
					{if $Cart.product_groups_checked.headline}
					{$Cart.product_groups_checked.headline}
					{else/}
					{$Cart.product_groups_checked.tagline}
					{/if}
				</div>
			</div>
			<div class="qsv-hero-actions">
			</div>
		</div>

		{if !$Userinfo}
		<div class="qsv-notice qsv-notice-blue">
			您可点此，<a href="/login" target="_blank" rel="noopener">登录</a>，登录后结合账号展示实际可享优惠价格。
		</div>
		{/if}

		{if $Cart.products}
		<div class="qsv-grid">
			{foreach $Cart.products as $list}
			<el-card shadow="hover" class="qsv-card">
				<div class="qsv-card-head">
					<h5>{$list.name}</h5>
					{if $list.stock_control==1}
					<p class="qsv-stock {if $list.qty < 5 && $list.qty > 0}warn{elseif $list.qty < 1}danger{/if}">{$Lang.stock}{$list.qty}</p>
					{/if}
				</div>

				<div class="qsv-card-body">
					<div class="qsv-card-desc">{$list.description}</div>
				</div>

				<div class="qsv-card-foot">
					<div class="qsv-price-section">
						{if $list.has_bates}
						<div class="qsv-price-main">
							<span class="currency">{$Cart.currency.prefix}</span>
							<span class="amount">{$list.sale_price}</span>
							<span class="period">/ {$list.billingcycle_zh}</span>
							{php}
							$cycle = $list['billingcycle_zh'];
							$price = $list['sale_price'];
							$dailyPrice = 0;
							switch($cycle) {
								case '月': $dailyPrice = $price / 30; break;
								case '年': $dailyPrice = $price / 365; break;
								case '天': $dailyPrice = $price; break;
								case '季度': $dailyPrice = $price / 90; break;
								case '半年': $dailyPrice = $price / 180; break;
								default: break;
							}
							if ($dailyPrice > 0) {
								echo '<span class="daily">[约'.$Cart['currency']['prefix'].number_format($dailyPrice, 2).'/天]</span>';
							}
							{/php}
						</div>
						{if $list.ontrial==1}
						<div class="qsv-price-trial">[试用：{$Cart.currency.prefix}{$list.ontrial_setup_fee+$list.ontrial_price}/{$list.ontrial_cycle}{$list.ontrial_cycle_type == "day" ? $Lang.day : $Lang.hour}]</div>
						{/if}
						<div class="qsv-price-origin">
							{$Lang.original_price}：<span class="qsv-origin-strike">{$Cart.currency.prefix}{$list.product_price} / {$list.billingcycle_zh}</span>
							{php}
							$discount = round($list['sale_price']/$list['product_price']*10, 1);
							echo '<el-tag size="small" type="danger" effect="dark">'.$discount.'折</el-tag>';
							{/php}
						</div>
						{else}
						<div class="qsv-price-main">
							<span class="currency">{$Cart.currency.prefix}</span>
							<span class="amount">{$list.product_price}</span>
							<span class="period">/ {$list.billingcycle_zh}</span>
							{php}
							$cycle = $list['billingcycle_zh'];
							$price = $list['product_price'];
							$dailyPrice = 0;
							switch($cycle) {
								case '月': $dailyPrice = $price / 30; break;
								case '年': $dailyPrice = $price / 365; break;
								case '天': $dailyPrice = $price; break;
								case '季度': $dailyPrice = $price / 90; break;
								case '半年': $dailyPrice = $price / 180; break;
								default: break;
							}
							if ($dailyPrice > 0) {
								echo '<span class="daily">[约'.$Cart['currency']['prefix'].number_format($dailyPrice, 2).'/天]</span>';
							}
							{/php}
						</div>
						{if $list.ontrial==1}
						<div class="qsv-price-trial">[试用：{$Cart.currency.prefix}{$list.ontrial_setup_fee+$list.ontrial_price}/{$list.ontrial_cycle}{$list.ontrial_cycle_type == "day" ? $Lang.day : $Lang.hour}]</div>
						{/if}
						{/if}
					</div>

					{if $list.stock_control==1 && $list.qty<1}
					<div class="qsv-soldout">已售罄</div>
					{else}
					<a href="/cart?action=configureproduct&pid={$list.id}{if $buyFid}&fid={$buyFid}{/if}{if $buyGid}&gid={$buyGid}{/if}{if $Get.site}&site={$Get.site}{/if}" class="qsv-btn-buy">{$Lang.buy_now}</a>
					{/if}
				</div>
			</el-card>
			{/foreach}
		</div>

		<div class="qsv-pagination-wrap">
			<ul class="pagination pagination-sm">{$Pages}</ul>
		</div>
		{else}
		<div class="qsv-empty">{$Lang.no_data_available}</div>
		{/if}
	</div>
</div>

<script src="/themes/cart/Qiucart/assets/vendor/vue/vue.global.prod.js?v={$Ver}"></script>
<script src="/themes/cart/Qiucart/assets/vendor/element-plus/index.full.min.js?v={$Ver}"></script>
<script src="/themes/cart/Qiucart/assets/vendor/element-plus/locale/zh-cn.min.js?v={$Ver}"></script>
<script>
	(function () {
		if (!window.Vue || !window.ElementPlus) {
			return
		}

		var app = window.Vue.createApp({})
		var locale = window.ElementPlusLocaleZhCn || window.ElementPlusLocaleZhCN
		if (locale) {
			app.use(window.ElementPlus, { locale: locale })
		} else {
			app.use(window.ElementPlus)
		}

		app.mount("#qiucartProductApp")

		if (window.qsvSidebarSync) {
			window.requestAnimationFrame(window.qsvSidebarSync)
			setTimeout(window.qsvSidebarSync, 60)
		}
	})()
</script>

