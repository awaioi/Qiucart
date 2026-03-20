{if !$Cart.product_groups}
{php}
	$qiucartFirstGroups = \think\Db::name("product_first_groups")
		->field("id,name")
		->where("hidden", 0)
		->order("order", "asc")
		->order("id", "asc")
		->select()
		->toArray();

	$qiucartProductGroups = [];
	foreach ($qiucartFirstGroups as $qiucartFirst) {
		$qiucartSecondGroups = \think\Db::name("product_groups")
			->field("id,gid,name")
			->where("hidden", 0)
			->where("gid", intval($qiucartFirst["id"]))
			->where("order_frm_tpl", "<>", "uuid")
			->order("order", "asc")
			->order("id", "asc")
			->select()
			->toArray();

		if (!$qiucartSecondGroups) {
			continue;
		}

		$qiucartProductGroups[] = [
			"id" => intval($qiucartFirst["id"]),
			"name" => htmlspecialchars_decode($qiucartFirst["name"], ENT_QUOTES),
			"second" => $qiucartSecondGroups
		];
	}

	$Cart["product_groups"] = $qiucartProductGroups;
{/php}
{/if}

{assign name="currentFid" value="$Get.fid" /}
{assign name="currentGid" value="$Get.gid" /}
{if !$currentFid && isset($fid)}
	{assign name="currentFid" value="$fid" /}
{/if}
{if !$currentGid && isset($gid)}
	{assign name="currentGid" value="$gid" /}
{/if}

{assign name="activeFid" value="" /}
{assign name="activeGid" value="" /}

{foreach $Cart.product_groups as $firstIndex=>$groups}
	{if ($currentFid==$groups.id) || (!$currentFid && $firstIndex==0)}
		{assign name="activeFid" value="$groups.id" /}
		{if $currentGid}
			{assign name="activeGid" value="$currentGid" /}
		{else/}
			{assign name="activeGid" value="$groups.second.0.id" /}
		{/if}
	{/if}
{/foreach}

{if !$activeFid}
	{foreach $Cart.product_groups as $groups}
		{if !$activeFid}
			{assign name="activeFid" value="$groups.id" /}
			{assign name="activeGid" value="$groups.second.0.id" /}
		{/if}
	{/foreach}
{/if}

<aside class="qsv-sidebar" id="qsvSidebar">
	<div class="qsv-sidebar-inner">
		<div class="qsv-sidebar-title">
			<span>商品分类</span>
		</div>

		{if $Cart.product_groups}
		<div class="qsv-prolist" id="qsvProlist">
			{foreach $Cart.product_groups as $groups}
			<div class="qsv-category-item {if $groups.id==$activeFid}is-open{/if}">
				<div class="qsv-first-level {if $groups.id==$activeFid}is-active{/if}" data-fid="{$groups.id}">
					<span>{$groups.name}</span>
					<i class="qsv-arrow"></i>
				</div>
				<div class="qsv-submenu">
					{foreach $groups.second as $second}
					<a class="qsv-submenu-item {if $groups.id==$activeFid && $second.id==$activeGid}is-active{/if}" href="/cart?fid={$groups.id}&gid={$second.id}{if $Get.site}&site={$Get.site}{/if}">
						<span>{if $second._display_name}{$second._display_name}{else/}{$second.name}{/if}</span>
					</a>
					{/foreach}
				</div>
			</div>
			{/foreach}
		</div>
		{else}
		<div class="qsv-empty">{$Lang.no_data_available}</div>
		{/if}
	</div>
</aside>

<div class="qsv-sidebar-overlay" id="qsvSidebarOverlay"></div>
<button type="button" class="qsv-sidebar-toggle" id="qsvSidebarToggle"><span class="qsv-hamburger"><span></span><span></span><span></span></span></button>

<script>
	(function () {
		function getSidebar() {
			return document.getElementById("qsvSidebar")
		}

		function getOverlay() {
			return document.getElementById("qsvSidebarOverlay")
		}

		function setOpen(opened) {
			var sidebar = getSidebar()
			var overlay = getOverlay()
			var toggle = document.getElementById("qsvSidebarToggle")

			if (!sidebar || !overlay) {
				return
			}

			if (opened) {
				sidebar.classList.add("is-open")
				overlay.classList.add("is-open")
				if (toggle) toggle.classList.add("is-active")
				document.body.style.overflow = "hidden"
				return
			}

			sidebar.classList.remove("is-open")
			overlay.classList.remove("is-open")
			if (toggle) toggle.classList.remove("is-active")
			document.body.style.overflow = ""
		}

		function syncSubmenu(item) {
			if (!item) {
				return
			}

			var submenu = item.querySelector(".qsv-submenu")
			if (!submenu) {
				return
			}

			if (item.classList.contains("is-open")) {
				submenu.style.maxHeight = submenu.scrollHeight + "px"
				return
			}

			submenu.style.maxHeight = "0px"
		}

		function syncAllSubmenus() {
			var items = document.querySelectorAll("#qsvSidebar .qsv-category-item")
			for (var i = 0; i < items.length; i++) {
				syncSubmenu(items[i])
			}
		}

		function toggleCategory(head) {
			if (!head) {
				return
			}

			var current = head.parentNode
			if (!current) {
				return
			}

			var shouldOpen = !current.classList.contains("is-open")
			var items = document.querySelectorAll("#qsvSidebar .qsv-category-item")
			for (var i = 0; i < items.length; i++) {
				var item = items[i]
				var itemHead = item.querySelector(".qsv-first-level")
				if (item !== current) {
					item.classList.remove("is-open")
					if (itemHead) {
						itemHead.classList.remove("is-active")
					}
					syncSubmenu(item)
				}
			}

			if (shouldOpen) {
				current.classList.add("is-open")
				head.classList.add("is-active")
			} else {
				current.classList.remove("is-open")
				head.classList.remove("is-active")
			}

			syncSubmenu(current)
		}

		if (!window.__qsvSidebarBound) {
			document.addEventListener("click", function (e) {
				var target = e.target
				if (!target || !target.closest) {
					return
				}

				var toggle = target.closest("#qsvSidebarToggle")
				if (toggle) {
					var sidebar = getSidebar()
					if (sidebar) {
						setOpen(!sidebar.classList.contains("is-open"))
					}
					return
				}

				if (target.closest("#qsvSidebarOverlay")) {
					setOpen(false)
					return
				}

				var firstLevel = target.closest("#qsvSidebar .qsv-first-level")
				if (firstLevel) {
					toggleCategory(firstLevel)
				}
			})

			window.addEventListener("resize", function () {
				if (window.innerWidth > 991) {
					setOpen(false)
				}
				syncAllSubmenus()
			})

			window.__qsvSidebarBound = true
		}

		syncAllSubmenus()
		window.qsvSidebarSync = syncAllSubmenus
		setTimeout(syncAllSubmenus, 0)
		window.requestAnimationFrame(syncAllSubmenus)
	})()
</script>
