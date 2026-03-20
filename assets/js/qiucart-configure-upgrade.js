(function (win, $) {
	if (!win || !win.document || !$) {
		return
	}

	function getInt(value, fallback) {
		var n = parseInt(value, 10)
		if (isNaN(n)) {
			return fallback
		}
		return n
	}

	function cleanupDuplicateMountNodes(selector) {
		var nodes = document.querySelectorAll(selector)
		for (var i = 0; i < nodes.length; i++) {
			var current = nodes[i]
			var prev = current.previousElementSibling
			if (prev && prev.matches && prev.matches(selector)) {
				if (current.parentNode) {
					current.parentNode.removeChild(current)
				}
			}
		}
	}

	function getSelectOptions(selectEl) {
		var list = []
		for (var i = 0; i < selectEl.options.length; i++) {
			var item = selectEl.options[i]
			var labelText = item.text || ""
			var icon = ""
			var content = item.getAttribute("data-content") || ""
			if (content) {
				if (!labelText) {
					labelText = content.replace(/<[^>]+>/g, "")
				}

				var match = content.match(/src=['"]([^'"]+)['"]/i)
				if (match && match[1]) {
					icon = match[1]
				}
			}

			list.push({
				value: item.value,
				label: $.trim(labelText),
				disabled: !!item.disabled,
				icon: icon
			})
		}
		return list
	}

	function triggerChange(el) {
		var event = null
		if (typeof Event === "function") {
			event = new Event("change", { bubbles: true })
		} else {
			event = document.createEvent("HTMLEvents")
			event.initEvent("change", true, false)
		}

		el.dispatchEvent(event)
	}

	function mountByHelper(target, options) {
		if (win.QiuCartElement && win.QiuCartElement.mount) {
			return win.QiuCartElement.mount(target, options)
		}

		if (!win.Vue || !win.ElementPlus) {
			return null
		}

		var app = win.Vue.createApp(options || {})
		app.use(win.ElementPlus)
		app.mount(target)
		return app
	}

	function enhanceSelect(selectEl) {
		if (!selectEl || selectEl.__qiuEnhanced || selectEl.__qiuHandledByOsCard) {
			return
		}

		selectEl.__qiuEnhanced = true
		$(selectEl).addClass("qiucart-source-control")

		var mountNode = document.createElement("div")
		mountNode.className = "qiucart-el-select-wrap"
		selectEl.parentNode.insertBefore(mountNode, selectEl.nextSibling)

		mountByHelper(mountNode, {
			data: function () {
				return {
					value: selectEl.value,
					options: getSelectOptions(selectEl),
					disabled: !!selectEl.disabled,
					isSyncing: false
				}
			},
			methods: {
				onChange: function (val) {
					if (this.isSyncing) {
						return
					}
					selectEl.value = val
					triggerChange(selectEl)
				},
				syncFromSource: function () {
					this.options = getSelectOptions(selectEl)
					this.disabled = !!selectEl.disabled
					if (this.value !== selectEl.value) {
						var self = this
						this.isSyncing = true
						this.value = selectEl.value
						this.$nextTick(function () {
							self.isSyncing = false
						})
					}
				}
			},
			mounted: function () {
				var self = this
				this.__timer = setInterval(function () {
					if (!document.body.contains(selectEl)) {
						clearInterval(self.__timer)
						return
					}
					self.syncFromSource()
				}, 320)
			},
			beforeUnmount: function () {
				if (this.__timer) {
					clearInterval(this.__timer)
				}
			},
			template:
				'<el-select v-model="value" class="qiucart-el-select" :disabled="disabled" @change="onChange"><el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value" :disabled="item.disabled"></el-option></el-select>'
		})
	}

	function getSelectedLabel(selectEl) {
		if (!selectEl) {
			return ""
		}

		if (selectEl.selectedIndex < 0 || !selectEl.options[selectEl.selectedIndex]) {
			return ""
		}

		return $.trim(selectEl.options[selectEl.selectedIndex].text || "")
	}

	function enhanceOsCardGroup(groupSelect, versionSelect) {
		if (!groupSelect || !versionSelect || groupSelect.__qiuEnhanced) {
			return
		}

		groupSelect.__qiuEnhanced = true
		groupSelect.__qiuHandledByOsCard = true
		versionSelect.__qiuHandledByOsCard = true

		$(groupSelect).addClass("qiucart-source-control")
		$(versionSelect).addClass("qiucart-source-control")

		var groupWrap = $(groupSelect).closest(".col-md-4,.col-sm-4,.col-12,.col-md-3")[0]
		var versionWrap = $(versionSelect).closest(".col-md-8,.col-sm-8,.col-12,.col-md-9")[0]
		if (groupWrap) {
			$(groupWrap).addClass("qiucart-source-control")
		}
		if (versionWrap) {
			$(versionWrap).addClass("qiucart-source-control")
		}

		var mountNode = document.createElement("div")
		mountNode.className = "qiucart-el-os-card-wrap"
		var mountHost = $(groupSelect).closest(".qiucart-os-card-body")[0]
		if (mountHost) {
			mountHost.appendChild(mountNode)
		} else {
			versionSelect.parentNode.insertBefore(mountNode, versionSelect.nextSibling)
		}

		mountByHelper(mountNode, {
			data: function () {
				return {
					groupValue: groupSelect.value,
					groupOptions: getSelectOptions(groupSelect),
					versionValue: versionSelect.value,
					versionOptions: getSelectOptions(versionSelect),
					isSyncing: false
				}
			},
			methods: {
				onGroupChange: function (val) {
					if (this.isSyncing || this.groupValue === val) {
						return
					}

					this.groupValue = val
					groupSelect.value = val
					triggerChange(groupSelect)

					var self = this
					setTimeout(function () {
						self.syncFromSource()
					}, 80)
				},
				onVersionChange: function (val) {
					if (this.isSyncing || this.versionValue === val) {
						return
					}

					this.versionValue = val
					versionSelect.value = val
					triggerChange(versionSelect)
				},
				syncFromSource: function () {
					this.groupOptions = getSelectOptions(groupSelect)
					this.versionOptions = getSelectOptions(versionSelect)

					var sourceGroup = groupSelect.value
					var sourceVersion = versionSelect.value
					if (this.groupValue !== sourceGroup || this.versionValue !== sourceVersion) {
						var self = this
						this.isSyncing = true
						this.groupValue = sourceGroup
						this.versionValue = sourceVersion
						this.$nextTick(function () {
							self.isSyncing = false
						})
					}
				},
				getVersionText: function (item) {
					if (this.groupValue != item.value) {
						return "选择版本"
					}

					var text = getSelectedLabel(versionSelect)
					if (!text) {
						return "选择版本"
					}

					return text
				}
			},
			mounted: function () {
				var self = this
				this.__timer = setInterval(function () {
					if (!document.body.contains(groupSelect) || !document.body.contains(versionSelect)) {
						clearInterval(self.__timer)
						return
					}
					self.syncFromSource()
				}, 320)
			},
			beforeUnmount: function () {
				if (this.__timer) {
					clearInterval(this.__timer)
				}
			},
			template:
				'<div class="qiucart-os-grid"><div v-for="item in groupOptions" :key="item.value" class="qiucart-os-tile" :class="{\'is-active\':groupValue==item.value}" @click="onGroupChange(item.value)"><div class="qiucart-os-tile-head"><img v-if="item.icon" :src="item.icon" alt="os"><span>{{item.label}}</span></div><div class="qiucart-os-tile-body" @click.stop=""><el-select v-if="groupValue==item.value" v-model="versionValue" class="qiucart-os-version-select" placeholder="选择版本" @change="onVersionChange"><el-option v-for="version in versionOptions" :key="version.value" :label="version.label" :value="version.value" :disabled="version.disabled"></el-option></el-select><span v-else class="qiucart-os-version-placeholder">{{getVersionText(item)}}</span></div></div></div>'
		})
	}

	function enhanceOsCardGroups() {
		var osGroups = document.querySelectorAll(".configoption_form select.qiucart-os-group-source")
		for (var i = 0; i < osGroups.length; i++) {
			var block = $(osGroups[i]).closest(".qiucart-os-card")
			var versionSelect = block.find("select.qiucart-os-version-source")[0]
			enhanceOsCardGroup(osGroups[i], versionSelect)
		}
	}

	function syncRangeToLegacy(rangeInput, numberInput, nextValue) {
		var value = getInt(nextValue, getInt(numberInput.value, getInt(rangeInput.value, 0)))
		rangeInput.value = value
		numberInput.value = value

		if (typeof win.numberKeyup2 === "function") {
			win.numberKeyup2($(numberInput))
			value = getInt(numberInput.value, value)
			rangeInput.value = value
			numberInput.value = value
			return value
		}

		if (typeof win.rangeChange === "function") {
			win.rangeChange(rangeInput)
		}

		if (typeof win.configoption_ajax === "function") {
			win.configoption_ajax()
		}

		return value
	}

	function enhanceRange(rangeInput) {
		if (!rangeInput || rangeInput.__qiuEnhanced) {
			return
		}

		var numberInput = $(rangeInput).siblings(".configoption_range_val")[0]
		if (!numberInput) {
			return
		}

		rangeInput.__qiuEnhanced = true
		$(rangeInput).addClass("qiucart-source-control")
		$(numberInput).addClass("qiucart-source-control")
		$(rangeInput).siblings(".range_none").addClass("qiucart-source-control")

		var unitNode = $(numberInput).siblings("span").first()
		var unitText = ""
		if (unitNode && unitNode.length) {
			unitText = $.trim(unitNode.text())
			unitNode.addClass("qiucart-source-control")
		}

		var mountNode = document.createElement("div")
		mountNode.className = "qiucart-el-range-wrap"
		numberInput.parentNode.insertBefore(mountNode, numberInput.nextSibling)

		mountByHelper(mountNode, {
			data: function () {
				return {
					value: getInt(numberInput.value, getInt(rangeInput.value, 0)),
					min: getInt(rangeInput.getAttribute("min"), 0),
					max: getInt(rangeInput.getAttribute("max"), 100),
					step: getInt(rangeInput.getAttribute("qty_stage"), 1),
					unit: unitText,
					isSyncing: false
				}
			},
			methods: {
				applyValue: function (val) {
					this.value = syncRangeToLegacy(rangeInput, numberInput, val)
				},
				onSliderChange: function (val) {
					if (this.isSyncing) {
						return
					}
					this.applyValue(val)
				},
				onInputChange: function (val) {
					if (this.isSyncing) {
						return
					}
					if (val === null || val === "") {
						return
					}
					this.applyValue(val)
				},
				syncFromSource: function () {
					var sourceVal = getInt(numberInput.value, this.value)
					if (sourceVal !== this.value) {
						var self = this
						this.isSyncing = true
						this.value = sourceVal
						this.$nextTick(function () {
							self.isSyncing = false
						})
					}
				}
			},
			mounted: function () {
				var self = this
				this.__timer = setInterval(function () {
					if (!document.body.contains(rangeInput)) {
						clearInterval(self.__timer)
						return
					}
					self.syncFromSource()
				}, 340)
			},
			beforeUnmount: function () {
				if (this.__timer) {
					clearInterval(this.__timer)
				}
			},
			template:
				'<div class="qiucart-el-range-wrap-inner"><el-slider v-model="value" :min="min" :max="max" :step="step" @change="onSliderChange"></el-slider><el-input-number v-model="value" :min="min" :max="max" :step="step" @change="onInputChange"></el-input-number><span v-if="unit" class="qiucart-el-range-unit">{{unit}}</span></div>'
		})
	}

	function getChoiceLabel(inputEl, index) {
		var label = ""
		var id = inputEl.getAttribute("id")

		if (id) {
			var forLabel = document.querySelector('label[for="' + id + '"]')
			if (forLabel) {
				label = $.trim($(forLabel).text())
			}
		}

		if (!label) {
			var closestLabel = $(inputEl).closest("label")
			if (closestLabel.length) {
				label = $.trim(closestLabel.text())
			}
		}

		if (!label) {
			label = $.trim($(inputEl).parent().text())
		}

		if (!label) {
			label = inputEl.value || ("option-" + index)
		}

		return label.replace(/\s+/g, " ")
	}

	function readChoiceValue(type, inputs) {
		if (type === "radio") {
			for (var i = 0; i < inputs.length; i++) {
				if (inputs[i].checked) {
					return inputs[i].value
				}
			}
			return ""
		}

		var checked = []
		for (var j = 0; j < inputs.length; j++) {
			if (inputs[j].checked) {
				checked.push(inputs[j].value)
			}
		}

		return checked
	}

	function getChoiceOptions(inputs) {
		var options = []
		for (var i = 0; i < inputs.length; i++) {
			options.push({
				value: inputs[i].value,
				label: getChoiceLabel(inputs[i], i),
				disabled: !!inputs[i].disabled
			})
		}
		return options
	}

	function isSameArray(a, b) {
		if (!$.isArray(a) || !$.isArray(b)) {
			return false
		}

		if (a.length !== b.length) {
			return false
		}

		var map = {}
		for (var i = 0; i < a.length; i++) {
			map[a[i]] = (map[a[i]] || 0) + 1
		}

		for (var j = 0; j < b.length; j++) {
			if (!map[b[j]]) {
				return false
			}
			map[b[j]]--
		}

		return true
	}

	function containsAll(root, inputs) {
		if (!root) {
			return false
		}

		for (var i = 0; i < inputs.length; i++) {
			if (!root.contains(inputs[i])) {
				return false
			}
		}

		return true
	}

	function getChoiceSourceWrap(inputs) {
		if (!inputs.length) {
			return null
		}

		var first = inputs[0]
		var wrap = $(first).closest(".btn-group-toggle")[0]
		if (containsAll(wrap, inputs)) {
			return wrap
		}

		wrap = $(first).closest(".d-flex.justify-content-start")[0]
		if (containsAll(wrap, inputs)) {
			return wrap
		}

		wrap = $(first).closest(".col-md-10,.col-md-9,.col-md-8,.col-md-6,.col-md-4,.col-md-3")[0]
		if (containsAll(wrap, inputs)) {
			return wrap
		}

		return first.parentNode
	}

	function syncChoiceToLegacy(type, inputs, value) {
		var changedInput = null

		if (type === "radio") {
			for (var i = 0; i < inputs.length; i++) {
				var shouldChecked = inputs[i].value == value
				if (inputs[i].checked !== shouldChecked) {
					inputs[i].checked = shouldChecked
					if (shouldChecked) {
						changedInput = inputs[i]
					}
				}
			}
		} else {
			var map = {}
			if ($.isArray(value)) {
				for (var m = 0; m < value.length; m++) {
					map[value[m]] = true
				}
			}

			for (var j = 0; j < inputs.length; j++) {
				var should = !!map[inputs[j].value]
				if (inputs[j].checked !== should) {
					inputs[j].checked = should
					changedInput = inputs[j]
				}
			}
		}

		if (changedInput) {
			triggerChange(changedInput)
		}
	}

	function enhanceChoiceGroup(type, inputs) {
		if (!inputs || !inputs.length) {
			return
		}

		var sourceWrap = getChoiceSourceWrap(inputs)
		if (!sourceWrap) {
			return
		}

		for (var i = 0; i < inputs.length; i++) {
			inputs[i].__qiuChoiceEnhanced = true
		}

		$(sourceWrap).addClass("qiucart-source-control")

		var mountNode = document.createElement("div")
		mountNode.className = "qiucart-el-choice-wrap"
		sourceWrap.parentNode.insertBefore(mountNode, sourceWrap.nextSibling)

		mountByHelper(mountNode, {
			data: function () {
				return {
					value: readChoiceValue(type, inputs),
					options: getChoiceOptions(inputs),
					type: type,
					isSyncing: false
				}
			},
			methods: {
				onRadioChange: function (val) {
					if (this.isSyncing) {
						return
					}
					this.value = val
					syncChoiceToLegacy("radio", inputs, val)
				},
				onCheckboxChange: function (val) {
					if (this.isSyncing) {
						return
					}
					this.value = val
					syncChoiceToLegacy("checkbox", inputs, val)
				},
				syncFromSource: function () {
					this.options = getChoiceOptions(inputs)
					var sourceValue = readChoiceValue(type, inputs)
					if (type === "radio") {
						if (this.value !== sourceValue) {
							var self = this
							this.isSyncing = true
							this.value = sourceValue
							this.$nextTick(function () {
								self.isSyncing = false
							})
						}
						return
					}

					if (!isSameArray(this.value, sourceValue)) {
						var self2 = this
						this.isSyncing = true
						this.value = sourceValue.slice(0)
						this.$nextTick(function () {
							self2.isSyncing = false
						})
					}
				}
			},
			mounted: function () {
				var self = this
				this.__timer = setInterval(function () {
					if (!document.body.contains(sourceWrap)) {
						clearInterval(self.__timer)
						return
					}
					self.syncFromSource()
				}, 360)
			},
			beforeUnmount: function () {
				if (this.__timer) {
					clearInterval(this.__timer)
				}
			},
			template:
				type === "radio"
					? '<el-radio-group v-model="value" class="qiucart-el-choice-group" @change="onRadioChange"><el-radio-button v-for="item in options" :key="item.value" :label="item.value" :disabled="item.disabled">{{item.label}}</el-radio-button></el-radio-group>'
					: '<el-checkbox-group v-model="value" class="qiucart-el-choice-group" @change="onCheckboxChange"><el-checkbox-button v-for="item in options" :key="item.value" :label="item.value" :disabled="item.disabled">{{item.label}}</el-checkbox-button></el-checkbox-group>'
		})
	}

	function enhanceChoiceGroups() {
		var inputs = document.querySelectorAll(".configoption_form input[type='radio'], .configoption_form input[type='checkbox']")
		var map = {}

		for (var i = 0; i < inputs.length; i++) {
			var input = inputs[i]
			if (!input.name) {
				continue
			}

			if ($(input).hasClass("el-radio__original") || $(input).hasClass("el-checkbox__original")) {
				continue
			}

			if ($(input).closest(".el-radio,.el-checkbox,.el-radio-button,.el-checkbox-button,.qiucart-el-choice-wrap").length) {
				continue
			}

			if (!(input.name === "billingcycle" || /^configoption\[/.test(input.name))) {
				continue
			}

			var key = input.type + "::" + input.name
			if (!map[key]) {
				map[key] = []
			}
			map[key].push(input)
		}

		for (var groupKey in map) {
			if (!map.hasOwnProperty(groupKey)) {
				continue
			}

			var groupInputs = map[groupKey]
			if (!groupInputs || groupInputs.length < 2) {
				continue
			}

			var allEnhanced = true
			for (var j = 0; j < groupInputs.length; j++) {
				if (!groupInputs[j].__qiuChoiceEnhanced) {
					allEnhanced = false
					break
				}
			}

			if (allEnhanced) {
				continue
			}

			enhanceChoiceGroup(groupInputs[0].type, groupInputs)
		}
	}

	function runUpgrade() {
		if (!document.getElementById("qiucartConfigApp")) {
			return
		}

		cleanupDuplicateMountNodes(".qiucart-el-select-wrap")
		cleanupDuplicateMountNodes(".qiucart-el-range-wrap")
		cleanupDuplicateMountNodes(".qiucart-el-choice-wrap")
		cleanupDuplicateMountNodes(".qiucart-el-os-card-wrap")

		enhanceOsCardGroups()

		var selects = document.querySelectorAll(".configoption_form select.selectpicker")
		for (var i = 0; i < selects.length; i++) {
			enhanceSelect(selects[i])
		}

		var ranges = document.querySelectorAll(".configoption_form input.configoption_range")
		for (var j = 0; j < ranges.length; j++) {
			enhanceRange(ranges[j])
		}

		enhanceChoiceGroups()
	}

	$(function () {
		runUpgrade()

		win.QiuCartConfigureUpgrade = {
			refresh: runUpgrade
		}
	})
})(window, window.jQuery)
