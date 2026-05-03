<template>
	<div class="page_root" id="root_index">
		<div class="warp">
			<div class="container-fluid">
				<el-row>
					<el-col :span="8">
						<div id="topHitsChart" class="chart-card"></div>
					</el-col>

					<el-col :span="8">
						<div id="ageCategoryChart" class="chart-card"></div>
					</el-col>

					<el-col :span="8">
						<div id="categoryHitsChart" class="chart-card"></div>
					</el-col>

					<el-col :span="8">
						<div id="activeUserChart" class="chart-card"></div>
					</el-col>

					<el-col :span="8">
						<div id="ctrChart" class="chart-card"></div>
					</el-col>

					<el-col :span="8">
						<div id="repeatChart" class="chart-card"></div>
					</el-col>




				</el-row>
			</div>
		</div>
	</div>
</template>

<script>
	import mixin from "@/mixins/page.js";
	import * as echarts from "echarts";

	export default {
		mixins: [mixin],
		name: "Home",
		data() {
			return {
				topHitsData: [],
				agePreferenceData: []
			};
		},
		created() {
			this.drawTopHitsChart();
			this.drawAgeCategoryChart();
			this.drawCategoryHitsChart();
			this.drawActiveUserChart();
			this.drawCtrChart();
			this.drawRepeatChart();
		},
		methods: {
			safeInitChart(domId) {
				const dom = document.getElementById(domId);
				let chart = echarts.getInstanceByDom(dom);
				if (!chart) {
					chart = echarts.init(dom);
				}
				return chart;
			},
			drawRepeatChart() {
			this.$get("~/recommendation/repeat_rate", {}, res => {
				if (res.result) {
					const data = res.result;
					const dates = data.map(d => d.date);
					const rates = data.map(d => d.repeat_rate);
					const chart = this.safeInitChart("repeatChart");
					const option = {
						title: { text: "近 7 天重复推荐率", left: "center" },
						xAxis: {
							type: "category",
							data: dates,
							axisLabel: {
								formatter: v => v.substring(5)
							}
						},
						yAxis: {
							type: "value",
							axisLabel: { formatter: '{value}%' }
						},
						tooltip: {
							trigger: "axis",
							formatter: params => {
								const p = params[0];
								return `${p.name}<br/>重复率：${p.value}%`;
							}
						},
						series: [{
							data: rates,
							type: "line",
							smooth: true,
							lineStyle: { color: "#E6A23C" },
							itemStyle: { color: "#E6A23C" }
						}]
					};
					chart.setOption(option);
				}
			});
		},
			drawCtrChart() {
				this.$get("~/recommendation/click_through_rate", {}, res => {
					if (res.result) {
						const data = res.result;
						const dates = data.map(d => d.date);
						const ctrs = data.map(d => d.ctr);
						const chart = this.safeInitChart("ctrChart");
						const option = {
							title: { text: "近 7 天推荐点击率", left: "center" },
							tooltip: {
								trigger: "axis",
								formatter: params => {
									const p = params[0];
									return `${p.name}<br/>点击率：${p.value}%`;
								}
							},
							xAxis: {
								type: "category",
								data: dates,
								axisLabel: {
									formatter: v => v.substring(5)
								}
							},
							yAxis: {
								type: "value",
								axisLabel: { formatter: '{value}%' }
							},
							series: [{
								data: ctrs,
								type: "line",
								smooth: true,
								lineStyle: { color: "#FF7F50" },
								itemStyle: { color: "#FF7F50" }
							}]
						};
						chart.setOption(option);
					}
				});
			},

			drawActiveUserChart() {
				setTimeout(() => {
					this.$get("~/recommendation/active_user_trend", {}, res => {
						if (res.result) {
							const data = res.result;
							const dates = data.map(item => item.date);
							const counts = data.map(item => item.count);

							const chart = this.safeInitChart("activeUserChart");

							const option = {
								title: { text: "近 7 天活跃用户数", left: "center" },
								tooltip: { trigger: "axis" },
								xAxis: {
									type: "category",
									data: dates,
									axisLabel: {
										formatter: function (value) {
											return value.substring(5); // 显示为 MM-dd
										}
									}
								},

								yAxis: { type: "value" },
								series: [{
									data: counts,
									type: "line",
									smooth: true,
									lineStyle: { color: "#67C23A" },
									itemStyle: { color: "#67C23A" }
								}]
							};

							chart.setOption(option);
						}
					});
				}, 200);
			},

			drawTopHitsChart() {
				this.$get("~/music_library/top_hits", {}, res => {
					if (res.result) {
						this.topHitsData = res.result;
						const musicNames = this.topHitsData.map(item => item.name);
						const hitCounts = this.topHitsData.map(item => item.value);

						const chart = this.safeInitChart("topHitsChart");
						const option = {
							title: { text: "Top 5 热门歌曲", left: "center" },
							tooltip: {
								trigger: "axis",
								axisPointer: { type: "shadow" },
								formatter: function (params) {
									const item = params[0];
									return `${item.name}<br/>点击量：${item.value}`;
								}
							},
							xAxis: {
								type: "category",
								data: musicNames,
								axisLabel: {
									interval: 0,
									rotate: 30,
									formatter: value => value.length > 6 ? value.substring(0, 6) + "\n" + value.substring(6) : value
								}
							},
							yAxis: { type: "value" },
							series: [{
								name: "点击量",
								type: "bar",
								data: hitCounts,
								itemStyle: { color: "#409EFF" }
							}]
						};
						chart.setOption(option);
					}
				});
			},

			drawAgeCategoryChart() {
				this.$get("~/music_library/age_category_preference", {}, res => {
					if (res.result) {
						const data = res.result;
						const ageGroups = [...new Set(data.map(d => d.age_group))];
						const categories = [...new Set(data.map(d => d.category))];
						const series = categories.map(cat => ({
							name: cat,
							type: "bar",
							stack: "总量",
							emphasis: { focus: "series" },
							data: ageGroups.map(age => {
								const match = data.find(d => d.age_group === age && d.category === cat);
								return match ? match.count : 0;
							})
						}));

						const chart = this.safeInitChart("ageCategoryChart");
						const option = {
							title: { text: "不同年龄段用户喜好音乐类型", left: "center" },
							tooltip: { trigger: "axis", axisPointer: { type: "shadow" } },
							legend: { top: 30 },
							grid: { left: "3%", right: "4%", bottom: "3%", containLabel: true },
							xAxis: { type: "category", data: ageGroups },
							yAxis: { type: "value" },
							series
						};
						chart.setOption(option);
					}
				});
			},

			drawCategoryHitsChart() {
				this.$get("~/music_library/category_hits_summary", {}, res => {
					if (res.result) {
						const data = res.result;
						const chart = this.safeInitChart("categoryHitsChart");
						const option = {
							title: { text: "音乐类别点击量分布", left: "center" },
							tooltip: { trigger: "item", formatter: '{b} : {c} 次 ({d}%)' },
							legend: { orient: 'vertical', left: 'left' },
							series: [{
								name: '点击量',
								type: 'pie',
								radius: '50%',
								data,
								emphasis: {
									itemStyle: {
										shadowBlur: 10,
										shadowOffsetX: 0,
										shadowColor: 'rgba(0, 0, 0, 0.5)'
									}
								}
							}]
						};
						chart.setOption(option);
					}
				});
			}
		}
	};
</script>

<style scoped>
	.el-col {
		padding: 0.5rem;
	}

	.chart-card {
		width: 100%;
		min-height: 280px;
		background: #fff;
		padding: 16px;
		border-radius: 8px;
		box-shadow: 0 0 6px rgba(0, 0, 0, 0.08);
	}
</style>