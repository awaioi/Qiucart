{include file="cart/Qiucart/element-plus-assets"}

<div id="qiucartCompleteApp" class="qiucart-page qiucart-complete-page">
	<el-card class="qiucart-complete-card">
		<el-result
			icon="success"
			title="Order Completed"
			sub-title="Your order was submitted successfully. You can track progress in the client area."
		>
			<template v-slot:extra>
				<el-button type="primary" onclick="window.location.href='/clientarea'">Client Area</el-button>
				<el-button onclick="window.location.href='/cart'">Continue Shopping</el-button>
			</template>
		</el-result>
	</el-card>
</div>

<script>
	(function () {
		if (window.QiuCartElement) {
			window.QiuCartElement.mount("#qiucartCompleteApp")
		}
	})()
</script>
