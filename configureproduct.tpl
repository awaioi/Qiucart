<script>
(function(){var s=document.createElement('style');s.textContent='#page-topbar,.vertical-menu,.page-title-box,.footer{display:none!important}.main-content{margin-left:0!important}.page-content{padding:0!important}';document.head.appendChild(s)})();
</script>
{include file="cart/Qiucart/element-plus-assets"}
<link rel="stylesheet" href="/themes/cart/Qiucart/assets/css/qiucart-product-server.css?v={$Ver}">

<style>
	.was-validated .custom-control-input:valid~.custom-control-label::before {
		background-color: #fff;
	}

	.qiucart-native-select.is-valid,
	.was-validated .qiucart-native-select:valid {
		border-color: #ced4da !important;
	}

	.form-control.is-valid,
	.was-validated .form-control:valid {
		display: block;
		width: 100%;
		padding: 0.47rem 0.75rem;
		font-size: 0.8125rem;
		font-weight: 400;
		line-height: 1.5;
		color: #495057;
		background-color: #fff;
		background-clip: padding-box;
		border: 1px solid #ced4da;
		border-radius: 4px;
		background-image: url(data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0idXRmLTgiP…45NSwyLjI2LDYsMi4xMyw2LDJWMS41QzYsMS4yMiw1Ljc4LDEsNS41LDF6Ii8+Cjwvc3ZnPgo=);
		background-position-y: 50%;
		background-position-x: calc(100% - 11px);
		background-repeat: no-repeat;
		padding-right: 24px;
	}

	.cycle-select-discount {
		position: absolute;
		top: -10px;
		right: 0;
		display: inline-block;
		padding: 0px 5px;
		height: 15px;
		background: #F70302;
		border-radius: 4px;
		color: #ffffff;
		font-size: 12px;
		text-align: center;
		line-height: 15px;
	}

	.error-tip {
		color: #f46a6a;
		margin: 0;
		padding: 0;
		line-height: 36px;
		display: none;
	}

	input::-webkit-input-placeholder {
		color: #cacdd4 !important;
	}

	input:-moz-placeholder {
		color: #cacdd4 !important;
	}

	input::-moz-placeholder {
		color: #cacdd4 !important;
	}

	input:-ms-input-placeholder {
		color: #cacdd4 !important;
	}

	.btn-custom {
		min-width: 72px;
		height: 28px;
		border: #F0F0F0 1px solid;
		border-radius: 4px;
		line-height: 11px;
	}

	.btn-custom-group .active {
		background-color: #2948DF;
		color: #fff;
	}

	/* 重写进度条 */
	input[type='range'] {
		background: #F1F3F8;
		outline: none;
		-webkit-appearance: none;
		/*清除系统默认样式*/
		height: 4px;
		/*横条的高度*/
		border-radius: 4px;
		background: rgb(41, 72, 223) !important;
	}

	input[type="range"]::-webkit-slider-thumb {
		-webkit-appearance: none;
		width: 10px;
		height: 23px;
		background-color: #fff;
		/*box-shadow: 0 0 2px rgba(0, 0, 0, 0.3),
		0 3px 5px rgba(0, 0, 0, 0.2);*/
		cursor: pointer;
		border: 4px solid #2948DF;
		border-top-width: 5px;
		border-bottom-width: 5px;
		border-radius: 4px;
	}

	input[type="range"]::-moz-range-thumb {
		-webkit-appearance: none;
		width: 2px;
		height: 15px;
		background-color: #fff;
		/*box-shadow: 0 0 2px rgba(0, 0, 0, 0.3),
		 0 3px 5px rgba(0, 0, 0, 0.2);*/
		cursor: pointer;
		border: 4px solid #2948DF;
		border-top-width: 5px;
		border-bottom-width: 5px;
		border-radius: 4px;
	}

	.range_none {
		position: absolute;
		height: 3px;
		display: block;
		background: #DEDEDE;
		cursor: not-allowed
	}

	.form-check {
		margin-left: 20px;
	}

	.justify-content-start {
		flex-wrap: wrap;
	}

	@media (max-width: 992px) {
		.footer {
			z-index: 1;
			display: none !important;
		}
	}
</style>

<link rel="stylesheet" href="/themes/cart/Qiucart/assets/css/qiucart-configure-detail.css?v={$Ver}">

<div id="qiucartConfigApp" class="qiucart-config-page qsv-page qsv-config-page">

<nav class="qsv-config-nav">
	<div class="qsv-config-nav-inner">
		<a class="qsv-config-nav-back" href="javascript:history.go(-1);">
			<svg width="16" height="16" viewBox="0 0 16 16" fill="none"><path d="M10 12L6 8l4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
			<span>返回</span>
		</a>
		<h1 class="qsv-config-nav-title">
			产品配置
			<span class="qsv-config-nav-product">{$CartConfig.product.name}</span>
		</h1>
	</div>
</nav>

{include file="cart/Qiucart/sidebar-categories"}

<div class="qsv-main qsv-main-config">
{if isset($Get.i)}
	<form id="addCartForm" method="post" class="needs-validation configoption_form" novalidate action="?action=configureproduct&pid={$CartConfig.product.id}&pos[]={$Think.get.i}">
	<input type="hidden" name="i" value="{$Think.get.i}" />
{else/}
	<form id="addCartForm" method="post" class="needs-validation configoption_form" novalidate action="?action=configureproduct&pid={$CartConfig.product.id}{if $Get.site}&site={$Get.site}{/if}">
{/if}

		<div class="row qiucart-config-main">
			<div class="col-xl-12">
				{if $ErrorMsg}
				<div class="alert alert-danger" style="margin: 12px 0;">
					<a href="#" class="close" data-dismiss="alert">&times;</a>
					<strong>{$ErrorMsg}</strong>
				</div>
				{/if}

				<div class="card">
					<div class="card-body">



						<input type="hidden" name="pid" value="{$CartConfig.product.id}" />
						<input type="hidden" name="currencyid" value="{$CartConfig.dafault_currencyid}" />
						<input name="qty" type="hidden" value="1" />
						{if(isset($addParam.promocode))}
						<input type="hidden" name="promocode" value="{$addParam.promocode}" />
						{/if}
						{if(isset($addParam.aff))}
						<input type="hidden" name="aff" value="{$addParam.aff}" />
						{/if}
						{if(isset($addParam.sale))}
						<input type="hidden" name="sale" value="{$addParam.sale}" />
						{/if}
						<!--产品配置项-->
						{foreach $CartConfig.option as $option}
						{if $option.option_type==1}
						<div class="form-group row configureproduct">
							<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
								{if $option.notes}
								<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
									<i class="bx bxs-help-circle pointer text-primary"></i>
								</span>
								{/if}
							</label>
							<div class="col-md-3">
								<select id="config{$option.id}" name="configoption[{$option.id}]" class="form-control selectpicker"
									data-style="btn-default">
									{foreach $option.sub as $sub}
									<option id="sub{$sub.id}" {if $CartConfig.config_options[$option.id]==$sub.id} selected="" {elseif
										$getUrlConfig.config_options[$option.id]==$sub.id && !$CartConfig.config_options} selected="" {/if}
										value="{$sub.id}">{$sub.option_name}</option>
									{/foreach}
								</select>
							</div>
						</div>

						{elseif $option.option_type==20 /}

						<div class="form-group row configureproduct lingAge-{$option.id}">
							<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
								{if $option.notes}
								<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
									<i class="bx bxs-help-circle pointer text-primary"></i>
								</span>
								{/if}
							</label>
							<div class="col-md-10">
								<div class="btn-group btn-group-toggle mt-2 mt-xl-0" data-toggle="buttons">
									{foreach $option.sub as $sub_key=>$sub_val}
									<label class="btn btn-primary btn-sm {if $CartConfig.config_options[$option.id]==$sub_val.id}active {elseif
									(($option.checkSubId==$sub_val.id) && !$CartConfig.config_options) /} active {elseif
									$getUrlConfig.config_options[$option.id]==$sub_val.id && !$CartConfig.config_options} active
									{/if}">
											<input id="config{$option.id}_{$sub_val.id}" type="radio" data-optionid="{$option.id}"
												data-subid="{$sub_val.id}" name="configoption[{$option.id}]" value="{$sub_val.id}"
												class="form-check-input" {if $CartConfig.config_options[$option.id]==$sub_val.id}checked="" {elseif
												(($option.checkSubId==$sub_val.id) && !$CartConfig.config_options) /} checked="" {elseif
												$getUrlConfig.config_options[$option.id]==$sub_val.id && !$CartConfig.config_options} checked=""
												{/if}> {$sub_val.option_name}
										</label>
									{/foreach}
								</div>
							</div>
						</div>
						<div class="lingAge-{$option.id}-son">
							{if (isset($option.son) && $option.son)}
							{foreach $option.son as $son_k1 => $son_v1}
							<div class="form-group row configureproduct">
								<label for="example-search-input" class="col-md-2 col-form-label">{$son_v1.option_name}
									{if $son_v1.notes}
									<span data-toggle="tooltip" data-placement="right" title="{$son_v1.notes}">
										<i class="bx bxs-help-circle pointer text-primary"></i>
									</span>
									{/if}
								</label>
								<div class="col-md-10">
									<div class="btn-group btn-group-toggle mt-2 mt-xl-0" data-toggle="buttons">
										{foreach $son_v1.sub as $sub_key=>$sub_val}
											<label class="btn btn-primary btn-sm {if $CartConfig.config_options[$son_v1.id]==$sub_val.id}active
										{elseif (($son_v1.checkSubId==$sub_val.id) && !$CartConfig.config_options) /} active {elseif
										$getUrlConfig.config_options[$son_v1.id]==$sub_val.id && !$CartConfig.config_options} active
										{/if}">
												<input id="config{$son_v1.id}_{$sub_val.id}" type="radio" data-optionid="{$option.id}"
													data-subid="{$sub_val.id}" name="configoption[{$son_v1.id}]" value="{$sub_val.id}"
													class="form-check-input" {if $CartConfig.config_options[$son_v1.id]==$sub_val.id}checked=""
													{elseif (($son_v1.checkSubId==$sub_val.id) && !$CartConfig.config_options) /} checked="" {elseif
													$getUrlConfig.config_options[$son_v1.id]==$sub_val.id && !$CartConfig.config_options} checked=""
													{/if}> {$sub_val.option_name}
											</label>
										{/foreach}
									</div>
								</div>
							</div>
							{/foreach}
							{/if}
						</div>

						{elseif $option.option_type==2 /}
						<div class="form-group row configureproduct">
							<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
								{if $option.notes}
								<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
									<i class="bx bxs-help-circle pointer text-primary"></i>
								</span>
								{/if}
							</label>
							<div class="col-md-10 d-flex justify-content-start" style="padding-top: calc(0.47rem + 1px);">
								{foreach $option.sub as $sub_key=>$sub_val}
								<div class="form-check mr-4">
									<input id="config{$option.id}_{$sub_val.id}" type="radio" name="configoption[{$option.id}]"
										value="{$sub_val.id}" class="form-check-input" {if
										$CartConfig.config_options[$option.id]==$sub_val.id}checked="" {elseif $sub_key==0 &&
										!$CartConfig.config_options /} checked="" {elseif
										$getUrlConfig.config_options[$option.id]==$sub_val.id && !$CartConfig.config_options} checked=""
										{/if}> <label class="form-check-label"
										for="config{$option.id}_{$sub_val.id}">{$sub_val.option_name}</label>
								</div>
								{/foreach}
							</div>
						</div>
						{elseif $option.option_type==3 /}
						<div class="form-group row configureproduct">
							<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
								{if $option.notes}
								<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
									<i class="bx bxs-help-circle pointer text-primary"></i>
								</span>
								{/if}
							</label>
							<div class="col-md-10">
								{foreach $option.sub as $sub_key=>$sub_val}
								<div class="custom-control custom-checkbox mb-3">
									<input id="config{$option.id}_{$sub_val.id}" type="checkbox" name="configoption[{$option.id}]"
										class="custom-control-input" {if $CartConfig.config_options[$option.id]==$sub_val.id} checked=""
										{elseif $getUrlConfig.config_options[$option.id]==$sub_val.id && !$CartConfig.config_options}
										checked="" {/if} value="{$sub_val.id}">
									<label class="custom-control-label"
										for="config{$option.id}_{$sub_val.id}">{$sub_val.option_name}</label>
								</div>
								{/foreach}
							</div>
						</div>
						{elseif $option.option_type==4 || $option.option_type==7 || $option.option_type==9 ||
						$option.option_type==11 || $option.option_type==14 || $option.option_type==15 || $option.option_type==16 ||
						$option.option_type==17 || $option.option_type==18 || $option.option_type==19 /}
						<div class="form-group row configureproduct">
							<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
								{if $option.notes}
								<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
									<i class="bx bxs-help-circle pointer text-primary"></i>
								</span>
								{/if}
							</label>
							<div class="col-md-10 d-flex align-items-center" style="padding:0px;display: flex;position: relative;">
								<div class="progress-container">
									<input type="range" min="{$option.qty_minimum}" max="{$option.qty_maximum}"
										qty_stage="{$option.qty_stage == 0 ? 1 : $option.qty_stage}" {if
										$CartConfig.config_options[$option.id]}value="{$CartConfig.config_options[$option.id]}" {elseif
										$getUrlConfig.config_options[$option.id] && !$CartConfig.config_options}
										value="{$getUrlConfig.config_options[$option.id]}" {else /}value="{$option.qty_minimum}" {/if}
										data-sub='{:json_encode($option.sub)}' class="form-control-range configoption_range">
									<div class="slider-info">
										<span class="min-value">{$option.qty_minimum}{$option.unit}</span>
										<span class="max-value">{$option.qty_maximum}{$option.unit}</span>
									</div>
								</div>
								<div class="adjust-buttons">
									<button type="button" class="adjust-btn decrease"><i class="fas fa-minus"></i></button>
									<input id="config{$option.id}" data-type="number" class="form-control form-control-sm configoption_range_val"
										name="configoption[{$option.id}]" onblur="numberKeyup(this)" type="text" min="{$option.qty_minimum}"
										max="{$option.qty_maximum}" qty_stage="{$option.qty_stage == 0 ? 1 : $option.qty_stage}" {if
										$CartConfig.config_options[$option.id]}value="{$CartConfig.config_options[$option.id]}" {elseif
										$getUrlConfig.config_options[$option.id] && !$CartConfig.config_options}
										value="{$getUrlConfig.config_options[$option.id]}" {else /}value="{$option.qty_minimum}" {/if}>
									<button type="button" class="adjust-btn increase"><i class="fas fa-plus"></i></button>
								</div>
							</div>
							</div>
							{elseif $option.option_type==6 || $option.option_type==8 || $option.option_type==10 ||
							$option.option_type==13 /}
							<div class="form-group row configureproduct">
								<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
									{if $option.notes}
									<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
										<i class="bx bxs-help-circle pointer text-primary"></i>
									</span>
									{/if}
								</label>
								<div class="col-md-10">
									<div class="btn-group btn-group-toggle mt-2 mt-xl-0" data-toggle="buttons">
										{foreach $option.sub as $sub_key=>$sub_val}
										<label class="btn btn-primary btn-sm ">
											<input id="config{$option.id}_{$sub_val.id}" type="radio" {if
												$CartConfig.config_options[$option.id]==$sub_val.id}checked="" {elseif $sub_key==0 &&
												!$CartConfig.config_options /} checked="" {elseif
												$getUrlConfig.config_options[$option.id]==$sub_val.id && !$CartConfig.config_options} checked=""
												{/if} name="configoption[{$option.id}]" value="{$sub_val.id}"> {$sub_val.option_name}
										</label>
										{/foreach}
									</div>
								</div>
							</div>
							<!--操作系统-->
							{elseif $option.option_type==5 /}
							<div class="form-group row configureproduct qiucart-os-card">
								<label class="col-md-2 col-form-label qiucart-os-main-label">{$option.option_name}
									{if $option.notes}
									<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
										<i class="bx bxs-help-circle pointer text-primary"></i>
									</span>
									{/if}
								</label>
								<div class="col-md-10">
								<div class="row qiucart-os-card-body">
									{if $option.sub.os }
									<div class="col-md-12">
										<div class="qiucart-os-field-label">操作系统版本</div>
										<select id="config{$option.id}" name="configoption[{$option.id}]"
											class="form-control selectpicker configoption_os qiucart-os-version-source selectpicker_refresh" data-style="btn-default">
											{foreach $option.sub.os.child as $sub}
											<option id="sub{$sub.id}" value="{$sub.id}" {if
												$CartConfig.config_options[$option.id]==$sub.id}selected="" {elseif
												$getUrlConfig.config_options[$option.id]==$sub.id && !$CartConfig.config_options} selected=""
												{/if}>{$sub.version}</option>
											{/foreach}
										</select>
									</div>
									{else/}
									<div class="os-container" id="ewyos{$option.id}">
										<input id="config{$option.id}" name="configoption[{$option.id}]" value="{if $CartConfig.config_options[$option.id]}{$CartConfig.config_options[$option.id]}{elseif $getUrlConfig.config_options[$option.id] && !$CartConfig.config_options}{$getUrlConfig.config_options[$option.id]}{/if}" data-type="ewyos" hidden>
										{assign name="first_outer" value="true" /}
										{foreach $option.sub as $sub_key=>$sub_val}
										{if strtolower($sub_key)=="windows"}
										{assign name="os_svg" value="1" /}
										{elseif strtolower($sub_key)=="centos"/}
										{assign name="os_svg" value="2" /}
										{elseif strtolower($sub_key)=="ubuntu"/}
										{assign name="os_svg" value="3" /}
										{elseif strtolower($sub_key)=="debian"/}
										{assign name="os_svg" value="4" /}
										{elseif strtolower($sub_key)=="esxi"/}
										{assign name="os_svg" value="5" /}
										{elseif strtolower($sub_key)=="xenserver"/}
										{assign name="os_svg" value="6" /}
										{elseif strtolower($sub_key)=="freebsd"/}
										{assign name="os_svg" value="7" /}
										{elseif strtolower($sub_key)=="fedora"/}
										{assign name="os_svg" value="8" /}
										{else/}
										{assign name="os_svg" value="9" /}
										{/if}
										<div class="os-card {if $first_outer}active{/if}" data-os="{$sub_key}">
											<div class="os-header">
												<img class="img_os" src="/upload/common/system/{$os_svg}.svg" height="20">
												<div class="os-name unselectable">{$sub_key}</div>
											</div>
											<div class="version-dropdown">
												<div class="dropdown-btn maximumRows1 unselectable">
													{if $first_outer}
														{foreach $sub_val.child as $child_key=>$child_val}
															{if ($CartConfig.config_options[$option.id]==$child_val.id) || ($first_outer && $child_key==0)}
																{$child_val.version}
															{/if}
														{/foreach}
													{else/}
														选择版本
													{/if}
												</div>
												<ul class="version-list" selected="">
													{assign name="first_inner" value="true" /}
													{foreach $sub_val.child as $child_val}
													<li data-id="config{$option.id}" data-osid="{$child_val.id}" class="maximumRows1 {if ($CartConfig.config_options[$option.id]==$child_val.id) || ($first_outer && $first_inner)}active{/if}">
														{$child_val.version}
													</li>
													{assign name="first_inner" value=0 /}
													{/foreach}
												</ul>
											</div>
										</div>
										{assign name="first_outer" value=0 /}
										{/foreach}
									</div>
									{/if}
								</div>
								</div>
							</div>

							<!--数据中心-->
							{elseif $option.option_type==12 /}
							<div class="form-group row configureproduct">
								<label for="example-search-input" class="col-md-2 col-form-label">{$option.option_name}
									{if $option.notes}
									<span data-toggle="tooltip" data-placement="right" title="{$option.notes}">
										<i class="bx bxs-help-circle pointer text-primary"></i>
									</span>
									{/if}

								</label>
								<div class="col-md-10">

									{if $option.sub.0.area.0.area_zh}

									<select id="config{$option.id}" name="configoption[{$option.id}]"
										class="form-control col-md-3 selectpicker" data-style="btn-default">
										{foreach $option.sub as $sub_key=>$sub_val}
										{foreach $sub_val.area as $area}
										<option id="sub{$area.id}"
											data-content="<img class='mr-1' src='/upload/common/country/{$sub_val.country_code}.png' height='20'/>{$sub_val.option_name}{$area.area_zh}"
											value="{$area.id}" {if $CartConfig.config_options[$option.id]==$area.id}selected="" {elseif
											$getUrlConfig.config_options[$option.id]==$area.id && !$CartConfig.config_options} selected=""
											{/if}> {$sub_val.option_name}{$area.area_zh}</option> {/foreach} {/foreach} </select> {else/} <div
											class=" btn-group-toggle mt-2 mt-xl-0" data-toggle="buttons">
											{foreach $option.sub as $sub_key=>$sub_val}
											<label class="btn btn-primary   mr-2">
												<input id="config{$option.id}_{$sub_val.area.0.id}" type="radio" {if
													$CartConfig.config_options[$option.id]==$sub_val.area.0.id}checked="" {elseif $sub_key==0 &&
													!$CartConfig.config_options /} checked="" {elseif
													$getUrlConfig.config_options[$option.id]==$sub_val.area.0.id && !$CartConfig.config_options}
													checked="" {/if} name="configoption[{$option.id}]" value="{$sub_val.area.0.id}">
												{if $sub_val.country_code}
												<img class='mr-1' src='/upload/common/country/{$sub_val.country_code}.png' height='20' />
												{/if}
												{$sub_val.option_name?:$Lang.defaults}
											</label>
											{/foreach}
								</div>
								{/if}

							</div>
						</div>
						{/if}



						{/foreach}
						<!--自定义字段-->
						{foreach $CartConfig.custom_fields as $custom_fields}
						{if $custom_fields.fieldtype=="dropdown"}
						<div class="form-group row">
							<label for="example-search-input" class="col-md-2 col-form-label">{$custom_fields.fieldname}</label>
							<div class="col-md-3">
								<select id="customfield[{$custom_fields.id}]" name="customfield[{$custom_fields.id}]"
									class="form-control selectpicker" data-style="btn-default" {if $custom_fields.required}required{/if}>
									{foreach $custom_fields.dropdown_option as $dropdown_option} <option value="{$dropdown_option}" {if
									$CartConfig.custom_fields_value[$custom_fields.id]==$dropdown_option}selected="" {/if}>
									{$dropdown_option}</option> {/foreach} </select> </div> </div> {elseif
									$custom_fields.fieldtype=="tickbox" /} <div class="form-group row">
									<label for="example-search-input" class="col-md-2 col-form-label">{$custom_fields.fieldname}</label>
									<div class="col-md-10">
										<div class="custom-control custom-checkbox mb-3">
											<input name="customfield[{$custom_fields.id}]" {if
												$CartConfig.custom_fields_value[$custom_fields.id]==1}checked="" {/if} type="checkbox"
												class="custom-control-input" id="customfields{$custom_fields.id}">
											<label class="custom-control-label"
												for="customfields{$custom_fields.id}">{$custom_fields.description}</label>
										</div>
									</div>
							</div>
							{elseif $custom_fields.fieldtype=="textarea" /}
							<div class="form-group row">
								<label for="example-search-input" class="col-md-2 col-form-label">{$custom_fields.fieldname}</label>
								<div class="col-md-3">
									<textarea id="customfield[{$custom_fields.id}]" name="customfield[{$custom_fields.id}]"
										class="form-control getTextareaVal"
										data-object="{$custom_fields.required}||{$custom_fields.regexpr}" rows="2"
										placeholder="{$custom_fields.description}" {if
										$custom_fields.required}required{/if}>{$CartConfig.custom_fields_value[$custom_fields.id]}
										</textarea> </div> </div> {else/} <div class="form-group row">
							<label for="example-search-input" class="col-md-2 col-form-label">{$custom_fields.fieldname}</label>
							<div class="col-md-3">
								<input class="form-control getVal" data-object="{$custom_fields.required}||{$custom_fields.regexpr}" id="customfield[{$custom_fields.id}]" name="customfield[{$custom_fields.id}]"
									value="{$CartConfig.custom_fields_value[$custom_fields.id]}" type="{$custom_fields.fieldtype}"
									placeholder="{$custom_fields.description}" {if $custom_fields.required}required{/if} />
							</div>
						</div>
						{/if}
						{/foreach}
						<div class="form-group row qiucart-cycle-row">
							<label for="example-search-input" class="col-md-2 col-form-label">{$Lang.cycles}</label>
							<div class="col-md-10">
								<div class="btn-group btn-group-toggle cycle mt-2 mt-xl-0 btn-custom-group" data-toggle="buttons">
									{foreach $CartConfig.product.cycle as $cycle_key=>$cycle}
									<label class="btn btn-custom ">
										<input type="radio" name="billingcycle" value="{$cycle.billingcycle}" {if
											$CartConfig.billingcyle==$cycle.billingcycle}checked="" {elseif $cycle.is_checked==1 &&
											!$CartConfig.billingcyle && !$addParam.billingcycle /} checked="" {elseif $addParam.billingcycle==$cycle.billingcycle &&
										!$CartConfig.billingcyle /} checked="" {/if}>{$cycle.billingcycle_zh}
										{if $cycle.cycle_discount}
										<span class="cycle-select-discount">{$cycle.cycle_discount}{$Lang.fracture}</span>
										{/if}
									</label>
									{/foreach}
								</div>
							</div>
						</div>

						<div class="form-group row" {if $CartConfig.product.host.show==0} style="display:none" {/if}>
							<label for="example-search-input" class="col-md-2 col-form-label">{$Lang.host_name}</label>
							<div class="col-md-3">
								<input class="form-control" type="text" disabled="disabled" {if
									$CartConfig.host}value="{$CartConfig.host}" {else /}value="{$CartConfig.product.host.host}"
									{/if} />
								<input class="form-control" name="host" type="hidden" {if
									$CartConfig.host}value="{$CartConfig.host}" {else /}value="{$CartConfig.product.host.host}"
									{/if} />
							</div>
						</div>
						<div class="form-group row" {if $CartConfig.product.password.show==0} style="display:none" {/if}>
							<label for="example-search-input" class="col-md-2 col-form-label">{$Lang.host_password}</label>
							<div class="col-8 col-md-3">
								<input 
								class="form-control getPassword"
								id="password" 
								name="password"
								{if $CartConfig.password}
									value="{$CartConfig.password}"
								{else/}
									 value="{$CartConfig.product.password.password}" 
								{/if} 
								/>
							</div>
							<div class="d-inline-flex align-items-center">
								<span class="bx bx-show-alt pointer fs-20 text-primary" onclick="showPwd()"></span>
							</div>
							<div class="col-1 col-md-1 fs-18 d-flex align-items-center">
				
								<i class="fas fa-dice create_random_pass pointer" onclick="randomPwd()"></i>
							</div>
							<label id="password-error-tip" class="control-label error-tip" for="password"></label>
						</div>



					</div>
				</div>
			</div>
			<div class="col-xl-12">
				<div class="configoption_total fs-14"></div>
			</div>
		</div>
	</form>
	<script>
		// 密码重置
		var pwdRule = {
			len_num: '{$CartConfig.product.password.rule.len_num}',
			num: '{$CartConfig.product.password.rule.num}',
			upper: '{$CartConfig.product.password.rule.upper}',
			lower: '{$CartConfig.product.password.rule.lower}',
			special: '{$CartConfig.product.password.rule.special}'
		}
		var links = {:json_encode($CartConfig.links)};
		var order_frm_tpl = '{$order_frm_tpl}';
		var tpl_type = '{$tpl_type}';

		$(function(){
			$("#addCartForm").on('blur',".getVal",function(e){
				let arr=e.target.dataset.object.split('||')
				let reg=''
				if(arr[1]!='') reg=new RegExp(arr[1])
				if(arr[0]==1){
					if(e.target.value==''){
						e.target.classList.add("is-invalid");
					}else if(reg!='' && reg.test(e.target.value)==false){
						e.target.classList.add("is-invalid");
					}else{
						e.target.classList.remove("is-invalid");
					}
				}
			})
		})

		$(function(){
			$("#addCartForm").on('blur',".getTextareaVal",function(e){
			
				let arr=e.target.dataset.object.split('||')
				let reg=''
				if(arr[1]!='') reg=new RegExp(arr[1])
				if(arr[0]==1){
					if(e.target.value==''){
						e.target.classList.add("is-invalid");
					}else if(reg!='' && reg.test(e.target.value)==false){
						e.target.classList.add("is-invalid");
					}else{
						e.target.classList.remove("is-invalid");
					}
				}
			})
		})

		function randomPwd () {
			verConfigGPsd()
		}

	// 获取主机密码校验规则
	var passwordRules =  {:json_encode($CartConfig.product.password.rule)};
	var showPassword = {:json_encode($CartConfig.product.password.show)};
	
	$(document).on('blur', '.getPassword', function(){
		verConfigGPsd()
	})

	function verConfigGPsd() {
		setTimeout(function(){
			let result = checkingPwd1($(".getPassword").val(), passwordRules.num, passwordRules.upper, passwordRules.lower, passwordRules.special)
			if(result.flag) {
				$('#password-error-tip').css('display','none');
				$('.getPassword').removeClass("is-invalid");
			}else{
				$("#password-error-tip").html(result.msg);
				$(".getPassword").addClass("is-invalid");
				$('#password-error-tip').css('display','block');
			}
		},10)
	}
	</script>
	<script src="/themes/cart/Qiucart/assets/js/configureproduct.js?v={$Ver}"></script>
	<script src="/themes/cart/Qiucart/assets/js/qiucart-configure-detail.js?v={$Ver}"></script>
	<!-- 滑块禁用区域 -->
	<script>
		$('.configoption_range').each(function(){
			let sub = $(this).data('sub');
			let max = parseFloat($(this).attr('max'));
			let min = parseFloat($(this).attr('min'));
			let inputWidth = parseFloat($(this).width());
			let oneWidth = inputWidth / (max - min)
			let keyArr = [];
			sub.map(item => {
				let itemMin = parseFloat(item.qty_minimum)
				let itemMax = parseFloat(item.qty_maximum)
				keyArr.push(itemMin)
				for(var i = itemMin; i<itemMax; i++) {
					keyArr.push(i)
				}
				keyArr.push(itemMax)
			})
			keyArr = Array.from(new Set(keyArr));
			for(var t = min; t<max; t++) {
				if(keyArr.indexOf(t) == -1) {
					$(this).after('<span class="range_none" title="'+t+'" style="width: '+oneWidth+'px; left: '+oneWidth*(t-min)+'px "></span>')
				}
			}
		})					
	</script>

</div>

</div>
