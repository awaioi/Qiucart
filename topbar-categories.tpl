{assign name="cart_first_id" value="" /}
{assign name="cart_second" value="" /}

<div class="qiucart-filter-wrap">
	<div class="qiucart-filter-card">
		<div class="qiucart-filter-label">{$Lang.select_province}</div>
		<div class="qiucart-filter-items">
			{foreach $Cart.product_groups as $index=>$first}
			{if $first.id==$Think.get.fid || (!$Think.get.fid && $index==0)}
			<a class="qiucart-chip is-active" href="/cart?fid={$first.id}{if $Get.site}&site={$Get.site}{/if}">{$first.name}</a>
			{assign name="cart_first_id" value="$first.id" /}
			{assign name="cart_second" value="$first.second" /}
			{else/}
			<a class="qiucart-chip" href="/cart?fid={$first.id}{if $Get.site}&site={$Get.site}{/if}">{$first.name}</a>
			{/if}
			{/foreach}
			{if !$Cart.product_groups}
			<span class="qiucart-filter-empty">{$Lang.no_data_available}</span>
			{/if}
		</div>
	</div>

	{if !$cart_first_id}
	{foreach $Cart.product_groups as $first}
	{if !$cart_first_id}
	{assign name="cart_first_id" value="$first.id" /}
	{assign name="cart_second" value="$first.second" /}
	{/if}
	{/foreach}
	{/if}

	<div class="qiucart-filter-card">
		<div class="qiucart-filter-label">{$Lang.select_area}</div>
		<div class="qiucart-filter-items">
			{foreach $cart_second as $index=>$secondItem}
			{if $secondItem.id == $Think.get.gid || (!$Think.get.gid && $index==0)}
			<a class="qiucart-chip is-active" href="/cart?fid={$cart_first_id}&gid={$secondItem.id}{if $Get.site}&site={$Get.site}{/if}">{$secondItem.name}</a>
			{assign name="cart_gid" value="$secondItem.id" /}
			{else/}
			<a class="qiucart-chip" href="/cart?fid={$cart_first_id}&gid={$secondItem.id}{if $Get.site}&site={$Get.site}{/if}">{$secondItem.name}</a>
			{/if}
			{/foreach}
			{if !$cart_second}
			<span class="qiucart-filter-empty">{$Lang.no_data_available}</span>
			{/if}
		</div>
	</div>
</div>
