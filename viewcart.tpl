<script>
(function(){var s=document.createElement('style');s.textContent='#page-topbar,.vertical-menu,.page-title-box,.footer{display:none!important}.main-content{margin-left:0!important}.page-content{padding:0!important}';document.head.appendChild(s)})();
</script>
{include file="cart/Qiucart/element-plus-assets"}
{include file="cart/Qiucart/hide-powered"}

<script>
	var _url = '';
</script>
<script src="/themes/cart/Qiucart/assets/js/viewcart.js?v={$Ver}"></script>
<style>
.qsv-viewcart-nav {
	position: sticky;
	top: 0;
	z-index: 1030;
	background: #ffffff;
	border-bottom: 1px solid #dfe5f1;
}

.qsv-viewcart-nav-inner {
	max-width: 1200px;
	margin: 0 auto;
	display: flex;
	align-items: center;
	height: 56px;
	padding: 0 24px;
}

.qsv-viewcart-nav-back {
	display: inline-flex;
	align-items: center;
	gap: 4px;
	color: #263449;
	font-size: 14px;
	text-decoration: none;
	padding: 6px 12px;
	border: 1px solid transparent;
	white-space: nowrap;
	transition: all 0.15s;
}

.qsv-viewcart-nav-back:hover {
	background: #f6f8fc;
	border-color: #d9e2f2;
	color: #263449;
	text-decoration: none;
}

.qsv-viewcart-nav-title {
	flex: 1;
	text-align: center;
	font-size: 16px;
	font-weight: 600;
	color: #1f2d3d;
	margin: 0;
	padding-right: 60px;
}

.qiucart-checkout-page,
.qiucart-checkout-page *,
.qiucart-checkout-page *:before,
.qiucart-checkout-page *:after {
	border-radius: 0 !important;
}

.qiucart-checkout-page {
	max-width: 1200px;
	margin: 0 auto;
	padding: 20px 16px 28px;
	color: #1f2d3d;
}

.qiucart-vc-layout {
	margin-top: 0;
}

.qiucart-vc-main-col,
.qiucart-vc-side-col {
	margin-bottom: 16px;
}

.qiucart-vc-card {
	border: 1px solid #dfe5f1;
	background: #ffffff;
	box-shadow: 0 8px 20px rgba(24, 39, 75, 0.05);
}

.qiucart-vc-card > .card-body {
	padding: 18px 20px;
}

.qiucart-vc-head {
	margin: 0;
	font-size: 16px;
	font-weight: 600;
	color: #1f2d3d;
	line-height: 24px;
}

.qiucart-vc-divider {
	margin: 0;
	border-top: 1px solid #edf1f8;
}

.qiucart-vc-section {
	padding-top: 18px;
	margin-top: 18px;
	border-top: 1px solid #edf1f8;
}

.qiucart-vc-section:first-child {
	padding-top: 0;
	margin-top: 0;
	border-top: none;
}

.qiucart-vc-section-title {
	margin: 0 0 12px;
	font-size: 14px;
	font-weight: 600;
	color: #2a3f5f;
	line-height: 20px;
}

.qiucart-vc-user-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 10px;
}

.qiucart-vc-user-item {
	display: flex;
	align-items: center;
	min-height: 40px;
	padding: 0 12px;
	border: 1px solid #e8edf7;
	background: #f8fafe;
	font-size: 13px;
	color: #2c3f59;
}

.qiucart-vc-user-item span {
	margin-right: 6px;
	color: #74839b;
	white-space: nowrap;
}

.qiucart-vc-auth-hint {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	margin-bottom: 10px;
}

.qiucart-vc-auth-hint p {
	margin: 0;
	font-size: 13px;
	color: #5f6f88;
}

.qiucart-vc-auth-hint .btn {
	height: 30px;
	padding: 0 12px;
	line-height: 28px;
	font-size: 12px;
}

.qiucart-vc-auth-grid {
	margin-top: 12px !important;
}

.qiucart-vc-auth-grid > [class*="col-"] {
	margin-bottom: 10px;
}

.qiucart-vc-auth-grid .form-control,
.qiucart-vc-auth-grid .custom-select,
.qiucart-vc-auth-grid select.form-control {
	height: 40px;
	min-height: 40px;
	padding-top: 6px;
	padding-bottom: 6px;
	background: #ffffff;
}

.qiucart-vc-auth-grid textarea.form-control {
	min-height: 88px;
	height: auto;
}

.qiucart-vc-auth-grid .input-group-append .btn {
	min-width: 108px;
	white-space: nowrap;
}

.qiucart-vc-code-col {
	float: none;
	padding: 0;
	max-width: 132px;
	flex: 0 0 132px;
}

.qiucart-vc-phone-input {
	padding-left: 10px;
}

.qiucart-vc-init-hidden {
	display: none;
}

.qiucart-vc-method-source {
	display: none;
}

.qiucart-vc-sale-title {
	color: #7a8798;
	font-size: 13px;
	font-weight: 600;
}

.qiucart-vc-card .form-control,
.qiucart-vc-card .custom-select,
.qiucart-vc-card select.form-control,
.qiucart-vc-card .input-group-text,
.qiucart-vc-card .btn {
	border-radius: 0 !important;
}

.qiucart-vc-card .form-control,
.qiucart-vc-card .custom-select,
.qiucart-vc-card select.form-control {
	border-color: #d8e1ef;
	min-height: 36px;
	font-size: 13px;
}

.qiucart-vc-card .form-control:focus,
.qiucart-vc-card .custom-select:focus,
.qiucart-vc-card select.form-control:focus {
	border-color: #8fb2ff;
	box-shadow: 0 0 0 2px rgba(31, 99, 240, 0.12);
}

.qiucart-vc-card .input-group {
	align-items: stretch;
}

.qiucart-vc-card .input-group-append .btn,
.qiucart-vc-card .btn-primary {
	background: #1f63f0;
	border-color: #1f63f0;
}

.qiucart-vc-card .input-group-append .btn:hover,
.qiucart-vc-card .btn-primary:hover {
	background: #1a4fc0;
	border-color: #1a4fc0;
}

.qiucart-vc-tip {
	padding: 10px 12px;
	border: 1px solid #dce8ff;
	background: #f4f8ff;
	font-size: 13px;
	line-height: 20px;
	color: #36517c;
}

.qiucart-vc-sales,
.qiucart-vc-remark,
.qiucart-vc-payment,
.qiucart-vc-promo {
	margin-top: 16px;
}

.qiucart-vc-sales-label,
.qiucart-vc-remark-label,
.qiucart-vc-payment-label,
.qiucart-vc-promo-label {
	margin-bottom: 8px;
	font-size: 13px;
	font-weight: 600;
	color: #5a6a85;
}

.qiucart-vc-remark .remarksInput::-webkit-input-placeholder {
	color: #aeb7c6;
}

.qiucart-vc-summary-card .invoice-title h4 {
	margin: 0;
	font-size: 16px;
	font-weight: 600;
	color: #1f2d3d;
}

.qiucart-vc-items {
	max-height: 58vh;
	overflow: auto;
	padding: 0;
}

.qiucart-vc-item {
	padding: 14px 0;
	border-bottom: 1px solid #edf1f8;
}

.qiucart-vc-item:last-child {
	border-bottom: none;
	padding-bottom: 4px;
}

.qiucart-vc-item-head {
	display: flex;
	align-items: flex-start;
	justify-content: space-between;
	gap: 8px;
}

.qiucart-vc-item-head strong {
	font-size: 14px;
	font-weight: 600;
	color: #24364f;
	line-height: 20px;
}

.qiucart-vc-item-actions {
	display: inline-flex;
	align-items: center;
	white-space: nowrap;
}

.qiucart-vc-icon-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 30px;
	height: 30px;
	margin-left: 8px;
	border: 1px solid #d8e1ef;
	background: #f8fbff;
	color: #5e7190;
	text-decoration: none;
}

.qiucart-vc-icon-btn:hover {
	border-color: #1f63f0;
	background: #edf4ff;
	color: #1f63f0;
	text-decoration: none;
}

.qiucart-vc-icon-btn.is-danger:hover {
	border-color: #d94a4a;
	background: #fff2f2;
	color: #d94a4a;
}

.qiucart-vc-icon-btn .fas {
	margin: 0;
	font-size: 13px;
	line-height: 1;
}

.cart_qty {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	margin-right: 8px;
}

.number {
	width: 72px;
	border: 1px solid #d8e1ef;
	height: 30px;
	padding: 0 8px;
	font-size: 13px;
}

.cart_qty .btn {
	padding: 0 10px;
	height: 30px;
	font-size: 12px;
	line-height: 28px;
	border: 1px solid #d8e1ef;
	background: #f6f8fc;
	color: #354862;
}

.cart_qty .qiucart-vc-qty-btn {
	min-width: 54px;
}

.cart_qty .btn:hover {
	border-color: #1f63f0;
	color: #1f63f0;
	background: #edf4ff;
}

.goods_info {
	width: 100%;
	padding: 8px 0 6px;
}

.goods_info span {
	display: block;
}

.goods_info .title {
	padding-left: 0;
	color: #1f63f0;
	font-size: 13px;
	cursor: pointer;
	line-height: 20px;
	word-break: break-all;
}

.goods_info .title font {
	float: left;
	color: #516887;
	font-family: cursive;
	font-size: 12px;
	margin-top: 1px;
	margin-right: 4px;
}

.goods_info .title .zk {
	transform: rotate(90deg);
	margin-top: -4px;
}

.goods_info .info {
	width: 100%;
	color: #4f637f;
	padding-left: 16px;
	line-height: 22px;
	font-size: 12px;
	word-break: break-all;
}

.qiucart-vc-price-line {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	margin-top: 8px;
	font-size: 12px;
	color: #5c6f8b;
}

.qiucart-vc-price-line strong {
	font-size: 18px;
	font-weight: 700;
	color: #1f63f0;
}

.qiucart-vc-total {
	padding: 0;
}

.qiucart-vc-total-line {
	color: #7a8798;
	font-size: 12px;
}

.qiucart-vc-total-amount {
	margin-left: 10px;
}

.qiucart-vc-mobile-total {
	padding: 0 20px;
}

.qiucart-vc-promo-remove {
	margin-left: 20px;
}

.qiucart-vc-total .text-primary {
	color: #1f63f0 !important;
}

.qiucart-vc-submit {
	margin-top: 12px;
	padding-top: 12px;
	border-top: 1px solid #edf1f8;
}

.qiucart-vc-submit .custom-control-label {
	font-size: 13px;
	color: #4d607d;
}

.qiucart-vc-submit .btn {
	height: 40px;
	font-size: 14px;
	font-weight: 600;
}

.qiucart-auth-login-panel {
	display: none;
}

.mobile-bottom-total {
	display: none;
	position: fixed;
	left: 0;
	bottom: 0;
	width: 100%;
	padding-right: 1.25rem;
	padding-bottom: env(safe-area-inset-bottom);
	background: #ffffff;
	box-shadow: 0 -3px 12px rgba(24, 39, 75, 0.12);
	z-index: 99999;
}

.mobile-flex {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding-left: 1rem;
}

/* 强制隐藏被 EP 替代的原始切换按钮，避免重复显示 */
#qiucartViewcartApp #register.qiucart-source-control,
#qiucartViewcartApp #login.qiucart-source-control,
#qiucartViewcartApp .qiucart-auth-switch-login.qiucart-source-control,
#qiucartViewcartApp .qiucart-auth-switch-register.qiucart-source-control {
	display: none !important;
}

@media (max-width: 992px) {
	.qiucart-vc-user-grid {
		grid-template-columns: 1fr;
	}

	.qiucart-vc-items {
		max-height: 46vh;
	}

	.qiucart-vc-code-col {
		max-width: 110px;
		flex: 0 0 110px;
	}
}

@media (max-width: 768px) {
	body.qiucart-is-mobile .qiucart-checkout-page {
		padding-bottom: 150px;
	}

	.qsv-viewcart-nav-inner {
		padding: 0 12px;
	}

	.qsv-viewcart-nav-title {
		font-size: 15px;
		padding-right: 40px;
	}

	.qiucart-checkout-page {
		padding: 12px 8px;
	}

	.qiucart-vc-card > .card-body {
		padding: 14px 12px;
	}

	.qiucart-vc-auth-grid .input-group {
		flex-wrap: nowrap;
	}

	.qiucart-vc-auth-grid .input-group-append {
		margin-left: 6px;
	}

	.qiucart-vc-auth-grid .input-group-append.ml-2 {
		margin-left: 6px !important;
	}

	.qiucart-vc-auth-grid .input-group-append .btn {
		min-width: 88px;
	}

	.remarksInput,
	.qiucart-vc-sales .form-control {
		width: 100%;
	}

	.qiucart-vc-item-head {
		flex-wrap: wrap;
	}

	.qiucart-vc-item-actions {
		width: 100%;
		text-align: right;
	}

	.qiucart-vc-item-actions .fas {
		margin-left: 0;
	}

	.qiucart-vc-icon-btn {
		margin-left: 10px;
	}

	.qiucart-vc-mobile-total {
		padding: 0 14px;
	}
}

</style>

<nav class="qsv-viewcart-nav">
	<div class="qsv-viewcart-nav-inner">
		<a class="qsv-viewcart-nav-back" href="/cart">
			<svg width="16" height="16" viewBox="0 0 16 16" fill="none"><path d="M10 12L6 8l4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
			<span>返回</span>
		</a>
		<h1 class="qsv-viewcart-nav-title">确认订单</h1>
	</div>
</nav>

<div id="qiucartViewcartApp" class="qiucart-checkout-page">
<form id="submit-form" method="post" action="cart?action=viewcart&statuscart=checkout">
	<input type="hidden" name="register_or_login" value="register">
	<div class="row qiucart-vc-layout">
		<div class="col-md-8 qiucart-vc-main-col">
			{if $ErrorMsg}
			<div class="alert alert-danger">
				<a href="#" class="close" data-dismiss="alert">
					&times;
				</a>
				<strong>{$ErrorMsg}</strong>
			</div>
			{/if}
			<div class="card qiucart-vc-card">
				<div class="card-body">
					<h5 class="qiucart-vc-head">{$Lang.payment_order}</h5>
				</div>
				<hr class="qiucart-vc-divider" />
				<div class="card-body qiucart-vc-content">
					{if $Userinfo}
					<div class="qiucart-vc-section">
						<h6 class="qiucart-vc-section-title">账户信息</h6>
						<div class="qiucart-vc-user-grid">
							<div class="qiucart-vc-user-item">
								<span>{$Lang.dear_customers}：</span>
								{if $Userinfo.user.username}
									{$Userinfo.user.username}
								{else}
									{$Userinfo.user.email}
								{/if}
								,{$Lang.hello}!
							</div>
							<div class="qiucart-vc-user-item">
								<span>手机：</span>
								{if $Userinfo.user.phonenumber}{$Userinfo.user.phonenumber}{else}-{/if}
							</div>
							<div class="qiucart-vc-user-item">
								<span>邮箱：</span>
								{if $Userinfo.user.email}{$Userinfo.user.email}{else}-{/if}
							</div>
							<div class="qiucart-vc-user-item">
								<span>地址：</span>
								{if $Userinfo.user.address1}{$Userinfo.user.address1}{else}-{/if}
							</div>
							<div class="qiucart-vc-user-item">
								<span>销售：</span>
								{if $Userinfo.sale_name}{$Userinfo.sale_name}{else}-{/if}
							</div>
						</div>
					</div>
					{else/}
					<div class="qiucart-vc-section">
						<div class="qiucart-vc-auth-hint">
							<p>{$Lang.registration_login}</p>
						<span class="btn btn-sm btn-primary qiucart-auth-switch-login" onClick="changeType('old')">{$Lang.please_click_here}</span>
						<span class="btn btn-sm btn-warning qiucart-auth-switch-register" onClick="changeType('new')">{$Lang.new_account}</span>
						</div>
						<div id="qiucartAuthModeApp" class="qiucart-el-auth-mode-wrap">
							<el-radio-group v-model="value" class="qiucart-el-auth-mode-group" @change="onChange">
								<el-radio-button label="register">{$Lang.new_account}</el-radio-button>
								<el-radio-button label="login">{$Lang.please_click_here}</el-radio-button>
							</el-radio-group>
						</div>
					</div>
					<div class="qiucart-auth-register-panel qiucart-vc-section">
						<div class="row qiucart-vc-auth-grid">
							{if $Register.allow_register_phone==1 && $Register.allow_register_email==1}
							<div class="col-sm-12 mb-3">
								<div id="register" class="qiucart-vc-method-source" aria-hidden="true">
									<input type="radio" class="input_active" checked="" value="phone">
									<input type="radio" value="email">
								</div>
								<div id="qiucartRegisterMethodApp" class="qiucart-el-register-wrap">
									<el-radio-group v-model="value" class="qiucart-el-auth-method-group" @change="onChange">
										<el-radio-button label="phone">{$Lang.mobile_registration}</el-radio-button>
										<el-radio-button label="email">{$Lang.email_registration}</el-radio-button>
									</el-radio-group>
								</div>
							</div>
							{/if}
							{if $Register.allow_register_phone==1}
							<div class="col-sm-6 mb-3 registerphone">
								<div class="col-sm-3 qiucart-vc-code-col" id="register_phone_code">
									<select class="form-control" name="phone_code" id="phoneCodeSel">
										{foreach $SmsCountry as $list}
										<option value="{$list.phone_code}" {if $list.phone_code=="+86" } selected{/if}>
											{$list.link}
										</option>
										{/foreach}
									</select>
								</div>
								<input class="form-control col-sm-9 qiucart-vc-phone-input" name="phone" id="register_phone" placeholder="{$Lang.phone_number}" />
							</div>
							{if $Register.is_captcha==1 && $Register.allow_register_phone_captcha==1}
							<div class="col-sm-6 mb-3 registerphone">
								<div class="input-group">
									<input class="form-control" name="captcha" placeholder="{$Lang.graphic_verification_code}" />
									<div class="input-group-append ml-2">
										<img onclick="reloadcode(this,'allow_register_phone_captcha')"
											src="/verify?name=allow_register_phone_captcha" alt="" height="36px">

									</div>
								</div>
							</div>
							{/if}
							<div class="col-sm-6 mb-3 registerphone">
								<div class="input-group">
									<input class="form-control" id="phone_code" name="code" placeholder="{$Lang.phone_verification_code}" />
									<div class="input-group-append">
										<button id="register_phone_get_code" class="btn btn-primary" type="button"
											onclick="getCode('phone',this)">{$Lang.get_mobile_phone_verification_code}</button>
									</div>
								</div>
							</div>
							{/if}
							{if $Register.allow_register_email==1}
							<div class="col-sm-6 mb-3 registeremail {if $Register.allow_register_phone==1 && $Register.allow_register_email==1}qiucart-vc-init-hidden{/if}">
								<input class="form-control" name="email" id="register_email" placeholder="{$Lang.email_address}" />
							</div>
							{if $Register.is_captcha==1 && $Register.allow_register_email_captcha==1}
							<div class="col-sm-6 mb-3 registeremail {if $Register.allow_register_phone==1 && $Register.allow_register_email==1}qiucart-vc-init-hidden{/if}">
								<div class="input-group">
									<input class="form-control" name="captcha" placeholder="{$Lang.graphic_verification_code}" />
									<div class="input-group-append ml-2">
										<img onclick="reloadcode(this,'allow_register_email_captcha')"
											src="/verify?name=allow_register_email_captcha" alt="" height="36px">

									</div>
								</div>
							</div>
							{/if}
							{if $Register.allow_email_register_code==1}
							<div class="col-sm-6 mb-3 registeremail {if $Register.allow_register_phone==1 && $Register.allow_register_email==1}qiucart-vc-init-hidden{/if}">
								<div class="input-group">
									<input class="form-control" id="email_code" name="code" placeholder="邮箱验证码" />
									<div class="input-group-append">
										<button id="register_email_get_code" class="btn btn-primary" type="button"
											onclick="getCode('email',this)">{$Lang.get_email_verification_code}</button>
									</div>
								</div>
							</div>
							{/if}
							{/if}
							<div class="col-sm-6 mb-3">
								<input name="password" type="password" class="form-control" placeholder="{$Lang.password}" />
							</div>
							<div class="col-sm-6 mb-3">
								<input name="repassword" type="password" class="form-control" placeholder="{$Lang.confirm_password}" />
							</div>
							{foreach $Register.login_register_custom_require as $list}
							<div class="col-sm-6 mb-3">
								<input name="{$list.name}" class="form-control"
									placeholder="{$Register.login_register_custom_require_list[$list.name]}" />
							</div>
							{/foreach}

							{foreach $Register.fields as $k => $list}
							<div class="col-sm-6 mb-3">
								{if $list.fieldtype == 'dropdown'}
								<!-- 下拉 -->
								<select name="fields[{$list.id}]" class="form-control ">
									{foreach $list.dropdown_option as $key => $val}
									<option value="{$key}">{$val}</option>
									{/foreach}
								</select>
								{elseif $list.fieldtype == 'password'}
								<!-- 密码 -->
								<input name="fields[{$list.id}]" type="password" class="form-control" placeholder="{$list.fieldname}" />
								{elseif $list.fieldtype == 'text'}
								<!-- 文本框 -->
								<input name="fields[{$list.id}]" type="text" class="form-control" placeholder="{$list.fieldname}" />
								{elseif $list.fieldtype == 'link'}
								<!-- 链接输入框 -->
								<input name="fields[{$list.id}]" type="text" class="form-control" placeholder="{$list.fieldname}" />
								{elseif $list.fieldtype == 'tickbox'}
								<!-- 选项框 -->
								<input type="checkbox" name="fields[{$list.id}]">{$list.fieldname}
								{elseif $list.fieldtype == 'textarea'}
								<!-- 文本域 -->
								<textarea name="fields[{$list.id}]" cols="30" rows="10" class="form-control"></textarea>
								{/if}
							</div>
							{/foreach}


							<!--销售-->
							{if $setsaler == '2'}
							<div class="col-sm-12 mb-3 qiucart-vc-sale-title">{$Lang.sales_representative}</div>
							<div class="col-sm-6">
								<select name="sale_id" class="form-control ">
									<option value="0">{$Lang.nothing}</option>
									{foreach $saler as $saler}
									<option value="{$saler.id}" {if($sale && $sale == $saler.id)} selected {/if}>{$saler.user_nickname}</option>
									{/foreach}
								</select>
							</div>
							{/if}
						</div>
					</div>

					<div class="qiucart-auth-login-panel qiucart-vc-section">
						<div class="row qiucart-vc-auth-grid">
							{if $Login.allow_login_phone==1 && $Login.allow_login_email==1}
							<div class="col-sm-12 mb-3">
								<div id="login" class="qiucart-vc-method-source" aria-hidden="true">
									<input type="radio" class="input_active" checked="" value="phone">
									<input type="radio" value="email">
								</div>
								<div id="qiucartLoginMethodApp" class="qiucart-el-login-wrap">
									<el-radio-group v-model="value" class="qiucart-el-auth-method-group" @change="onChange">
										<el-radio-button label="phone">{$Lang.mobile_login}</el-radio-button>
										<el-radio-button label="email">{$Lang.email_login}</el-radio-button>
									</el-radio-group>
								</div>
							</div>
							{/if}
							{if $Login.allow_login_phone==1}
							<div class="col-sm-6 mb-3 loginphone">
								<div class="col-sm-3 qiucart-vc-code-col" id="login_phone_code_wrap">
									<select class="form-control" name="phone_code" id="loginPhoneCodeSel">
										{foreach $SmsCountry as $list}
										<option value="{$list.phone_code}" {if $list.phone_code=="+86" } selected{/if}>
											{$list.link}
										</option>
										{/foreach}
									</select>
								</div>
								<input class="form-control col-sm-9 qiucart-vc-phone-input" name="phone" id="login_phone" placeholder="{$Lang.phone_number}" />
							</div>
							{if $Login.is_captcha==1 && $Login.allow_login_phone_captcha==1}
							<div class="col-sm-6 mb-3 loginphone">
								<div class="input-group">
									<input class="form-control" name="captcha" placeholder="{$Lang.graphic_verification_code}" />
									<div class="input-group-append ml-2">
										<img onclick="reloadcode(this,'allow_login_phone_captcha')"
											src="/verify?name=allow_login_phone_captcha" alt="" height="36px">

									</div>
								</div>
							</div>
							{/if}
							{/if}
							{if $Login.allow_login_email==1 || $Login.allow_id}
							<div class="col-sm-6 mb-3 loginemail {if $Login.allow_login_phone==1 && $Login.allow_login_email==1}qiucart-vc-init-hidden{/if}">
								<input class="form-control" name="email"
									placeholder="{if $Login.allow_login_email && $Login.allow_id}{$Lang.input_email_id}{elseif $Login.allow_login_email && !$Login.allow_id}{$Lang.input_email}{elseif !$Login.allow_login_email && $Login.allow_id}{$Lang.input_id}{/if}" />
							</div>
							{if $Login.is_captcha==1 && $Login.allow_login_email_captcha==1}
							<div class="col-sm-6 mb-3 loginemail {if $Login.allow_login_phone==1 && $Login.allow_login_email==1}qiucart-vc-init-hidden{/if}">
								<div class="input-group">
									<input class="form-control" name="captcha" placeholder="{$Lang.graphic_verification_code}" />
									<div class="input-group-append ml-2">
										<img onclick="reloadcode(this,'allow_login_email_captcha')"
											src="/verify?name=allow_login_email_captcha" alt="" height="36px">

									</div>
								</div>
							</div>
							{/if}
							{/if}


							{if $Login.allow_login_email || $Login.allow_login_phone || $Login.allow_id}
							<div class="col-sm-6 mb-3">
								<input class="form-control" name="password" type="password" placeholder="{$Lang.password}" />
							</div>
							{else /}
							{$Lang.login_not_open}
							{/if}
						</div>

					</div>
					{/if}
					{if $Setting.cart_product_description}
					<div class="qiucart-vc-tip qiucart-vc-section">{$Setting.cart_product_description}</div>
					{/if}
					<!--销售-->
					{if $Userinfo && $Userinfo.user.sale_id == '0' && $sale_setting == '2'}
					<div class="qiucart-vc-sales qiucart-vc-section">
						<div class="qiucart-vc-sales-label">{$Lang.sales_representative}</div>
						<div class="col-sm-6 px-0">
							<select name="sale_id" class="form-control ">
								<option value="0">{$Lang.nothing_two}</option>
								{foreach $saler as $saler}
								<option value="{$saler.id}" {if($sale && $sale == $saler.id)} selected {/if}>{$saler.user_nickname}</option>
								{/foreach}
							</select>
						</div>
					</div>
					{/if}

					<div class="qiucart-vc-remark qiucart-vc-section">
						<div class="qiucart-vc-remark-label">客户备注</div>
						<div class="col-sm-6 px-0">
							<input type="text" class="form-control remarksInput" placeholder="选填，请先和商家协商一致" value="" maxLength="200" name="notes">
						</div>
					</div>

					<div class="qiucart-vc-payment qiucart-vc-section">
						<div class="qiucart-vc-payment-label">{$Lang.payment_method}</div>
						<div class="qiucart-vc-payment-source qiucart-vc-method-source" aria-hidden="true">
						{if $Userinfo.user.credit > 0}
							<input class="payment-checkbox" type="checkbox" name="paymt" data-name="switch" value="credit" id="paymt_credit"
								{if (isset($ShopData.total_price) && $ShopData.total_price <= $Userinfo.user.credit)} checked {/if}>
						{/if}

						{if !empty($client.is_open_credit_limit) && $client.credit_limit_balance >= $ShopData.total_price && $is_open_shd_credit_limit}
							<input class="payment-checkbox" type="checkbox" name="paymt" data-name="switch" value="credit_limit" id="paymt_credit_limit">
						{/if}
						</div>

						<div class="qiucart-vc-payment-gateway-row qiucart-vc-method-source" aria-hidden="true">
						{foreach $ShopData.gateway_list as $list}
						<input type="radio" name="payment" value="{$list.name}" {if $list.name==$ShopData.default_gateway}checked="checked" {/if}>
						{/foreach}
						</div>
						<div id="qiucartPaymentModeApp" class="qiucart-el-payment-wrap">
							<el-radio-group v-model="value" class="qiucart-el-payment-group" @change="onChange">
								{if $Userinfo.user.credit > 0}
								<el-radio-button label="paymt:credit">使用余额支付 {$ShopData.currency.prefix}{$Userinfo.user.credit}</el-radio-button>
								{/if}
								{if !empty($client.is_open_credit_limit) && $client.credit_limit_balance >= $ShopData.total_price && $is_open_shd_credit_limit}
								<el-radio-button label="paymt:credit_limit">使用信用额支付 {$ShopData.currency.prefix}{$client.credit_limit_balance}</el-radio-button>
								{/if}
								{foreach $ShopData.gateway_list as $list}
								<el-radio-button label="gateway:{$list.name}">{$list.title}</el-radio-button>
								{/foreach}
							</el-radio-group>
						</div>
					</div>

					<div class="qiucart-vc-promo qiucart-vc-section">
						<div class="qiucart-vc-promo-label">{$Lang.discount_code}</div>

					{if $ShopData.promo}
					<div class="input-group">
						{$ShopData.promo.promo_desc_str}
						<a href="javascript:;" class="qiucart-vc-promo-remove" id="removepromo">{$Lang.remove}</a>
					</div>
					{else/}
					<div class="input-group" id="promo">
						<input type="text" class="form-control" name="promo" value="{$promocode}" placeholder="{$Lang.discount_code}">
						<div class="input-group-append">
							<button class="btn btn-primary" type="button">{$Lang.application}</button>
						</div>

					</div>
					{/if}
					</div>

				</div>
			</div>
		</div>


		<div class="col-md-4 qiucart-vc-side-col">
			<div class="card qiucart-vc-card qiucart-vc-summary-card">
				<div class="card-body">
					<div class="d-flex align-items-center justify-content-between">
						<div class="invoice-title d-flex">
							<h4 class=" font-size-16">{$Lang.products_purchased}</h4>
						</div>
					</div>
					<hr class="qiucart-vc-divider">
					<div class="qiucart-vc-items">
						{foreach $ShopData.cart_products as $cart_val=>$cart}
						<div class="qiucart-vc-item">
							<div class="qiucart-vc-item-head">
								<div>
									<strong>{$cart.productsname}</strong>
								</div>
								<div class="qiucart-vc-item-actions">
								{if $cart.allow_qty==1}
								<div class="cart_qty">
									<input type="hidden" name="i" value="{$cart_val}">
									<input type="number" name="qty" class="number" value="{$cart.qty}">
									<button type="button" class="btn btn-sm qiucart-vc-qty-btn" onclick="cartQtyBtn(this)">{$Lang.to_update}</button>
								</div>
								{/if}
									<a class="qiucart-vc-icon-btn" href="cart?action=configureproduct&pid={$cart.productid}&i={$cart_val}"><i class="fas fa-pen"></i></a>
									<a class="qiucart-vc-icon-btn is-danger" href="javascript:;" onclick="removeItem('cart?action=viewcart&statuscart=remove', '{$Lang.delete_item}', '{$Lang.sure_delete}', {i: {$cart_val}})">
										<i class="fas fa-times-circle"></i>
									</a>
								</div>
							</div>
							<div class="goods_info">
								<span class="title"><font class="zk"> &gt; </font>{$cart.conf.host}</span>
								{foreach $cart.conf_child as $son_v}
									<div class="info">{$son_v.name}：<font>{$son_v.sub_name}</font></div>
								{/foreach}

							</div>
							{foreach $cart.configoptions as $configoptions_key=>$configoptions_val}
							<p class="mb-0">{$configoptions_key} : <span class="font-weight-medium">{$configoptions_val.value}</span>
							</p>
							{/foreach}

							{if $cart.type}
								<div class="qiucart-vc-price-line"><span>{$Lang.price}:</span>
									{if $ShopData.cart_products}
										<span>{$ShopData.currency.prefix}{$cart.product_pricing}</span>
									{else/}
										0.00
									{/if}
								</div>


								<div class="qiucart-vc-price-line">
									{if $cart.type.type  == '1'}
										<span>{$Lang.customer_discount_price}
											(<span class="discount-num">{$cart.type.bates}</span>{$Lang.fracture}):
										</span>
									{elseif $cart.type.type  == '2'}
										<span>{$Lang.customer_discount_province}
											<span class="discount-num">{$ShopData.currency.prefix}{$cart.type.bates}):</span>
										</span>
									{/if}

									<span>-{$ShopData.currency.prefix}{$cart.saleproducts}</span>
								</div>
							{/if}
							<div class="qiucart-vc-price-line"><span>{$Lang.subtotal}:</span>
								{if $ShopData.cart_products}
									{if $cart.type}
										<span>{$ShopData.currency.prefix}<strong>{:bcmul($cart._sale_price,$cart.qty,2)}</strong></span>
									{else}
										<span>{$ShopData.currency.prefix}<strong>{:bcmul($cart.product_pricing,$cart.qty,2)}</strong></span>
									{/if}
								{else/}
									0.00
								{/if}
							</div>
						</div>
						{/foreach}

					</div>
					<hr class="qiucart-vc-divider" />
					<div class="font-size-16 mt-2 d-flex justify-content-between mobile-hide qiucart-vc-total">
						<span>{$Lang.total}:</span>
						{if $ShopData.cart_products}
						<span class="qiucart-vc-total-line">共<span class="len-num">{:count($ShopData.cart_products)}</span>件<strong
								class="font-size-18 text-primary qiucart-vc-total-amount">{$ShopData.currency.prefix}<span class="price-num">{$ShopData.total_price}</span></strong></span>
						{else/}
						0.00
						{/if}
					</div>
					<div class="d-print-none mobile-hide">
						<div class="payDiv qiucart-vc-submit">
							<div class="custom-control custom-checkbox  align-items-end mr-2">
								<input type="checkbox" class="custom-control-input"  id="terms_desktop" name="terms" value="1" required>
								<label class="custom-control-label" for="terms_desktop">	{$Lang.agree}<a href="{$Setting.web_tos_url}" target="blank">{$Lang.terms_service}</a></label>
								<!-- <div class="invalid-feedback">你在提交之前必须同意。</div> -->

								<!-- <input type="checkbox" class="custom-control-input" id="terms" name="terms" value="1">
								<label class="custom-control-label" for="terms">
									{$Lang.agree}<a href="{$Setting.web_tos_url}" target="blank">{$Lang.terms_service}</a>
								</label>  -->
							</div>
							<div class="text-sm-right mt-2">
								<button class="btn btn-primary w-100 submit-btn" type="submit" {if !$ShopData.cart_products}disabled{/if}><i
										class="fas fa-cart-shopping mr-1"></i>{$Lang.check_out_now}</button>
							</div>
						</div>

					</div>

				</div>

			</div>
		</div>
		<!-- 移动端底部价格展示 -->
		<div class="mobile-bottom-total">
			<div class="font-size-16 mt-2 d-flex justify-content-between qiucart-vc-total qiucart-vc-mobile-total">
				<span>{$Lang.total}:</span>
				{if $ShopData.cart_products}
				<span class="qiucart-vc-total-line">共<span class="len-num">{:count($ShopData.cart_products)}</span>件<strong
						class="font-size-18 text-primary qiucart-vc-total-amount">{$ShopData.currency.prefix}<span class="price-num">{$ShopData.total_price}</span></strong></span>
				{else/}
				0.00
				{/if}
			</div>
			<div class="d-print-none">
				<div class="payDiv mobile-flex">
					<div class="custom-control custom-checkbox  align-items-end mr-2">
						<input type="checkbox" class="custom-control-input"  id="terms_mobile" name="terms" value="1" required>
						<label class="custom-control-label" for="terms_mobile">	{$Lang.agree}<a href="{$Setting.web_tos_url}" target="blank">{$Lang.terms_service}</a></label>
						<!-- <div class="invalid-feedback">你在提交之前必须同意。</div> -->

						<!-- <input type="checkbox" class="custom-control-input" id="terms" name="terms" value="1">
						<label class="custom-control-label" for="terms">
							{$Lang.agree}<a href="{$Setting.web_tos_url}" target="blank">{$Lang.terms_service}</a>
						</label>  -->
					</div>
					<div class="text-sm-right mt-2">
					<button class="btn btn-primary w-100" type="submit" {if !$ShopData.cart_products}disabled{/if}><i
							class="fas fa-cart-shopping mr-1"></i>{$Lang.check_out_now}</button>
					</div>
				</div>
			</div>
		</div>
	</div>
</form>
</div>

<script>
	$(function() {
		if(navigator.userAgent.match(/mobile/i)) {
			$("body").addClass("qiucart-is-mobile")
			$('.mobile-bottom-total').show()
			$('.mobile-hide').remove()
		}else{
			$("body").removeClass("qiucart-is-mobile")
			$('.mobile-bottom-total').remove()
		}
	})
</script>
<style>
	.list-inline-item .icon {
		width: 2rem;
		height: 2rem;
	}

	.social-list-item {
		border: none;
	}
</style>
